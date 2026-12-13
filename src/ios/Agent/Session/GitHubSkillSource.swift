import Foundation

/// Resolve a GitHub skill URL using actual Git refs, then keep every downloaded
/// file on the same immutable commit as the preflight SKILL.md.
enum GitHubSkillSource {
    struct Resolved: Sendable, Equatable {
        let user: String
        let repo: String
        let commit: String
        let filePath: String

        var dirPath: String {
            filePath.split(separator: "/").dropLast().joined(separator: "/")
        }

        var rawURL: URL {
            Self.url(host: "raw.githubusercontent.com",
                     path: "/\(user)/\(repo)/\(commit)/\(filePath)")
        }

        func contentsURL(path: String) -> URL {
            var components = URLComponents()
            components.scheme = "https"
            components.host = "api.github.com"
            components.path = "/repos/\(user)/\(repo)/contents/\(path)"
            components.queryItems = [URLQueryItem(name: "ref", value: commit)]
            return components.url!
        }

        fileprivate static func url(host: String, path: String) -> URL {
            var components = URLComponents()
            components.scheme = "https"
            components.host = host
            components.path = path
            return components.url!
        }
    }

    enum ResolutionError: LocalizedError {
        case invalidURL
        case unknownRevision
        case ambiguousRevision
        case invalidResponse

        var errorDescription: String? {
            switch self {
            case .invalidURL:
                return "Use a GitHub SKILL.md or skill-directory URL."
            case .unknownRevision:
                return "The skill URL does not match an existing GitHub branch, tag or commit."
            case .ambiguousRevision:
                return "The skill URL matches both a branch and a tag. Use its full commit URL."
            case .invalidResponse:
                return "GitHub returned an invalid revision response. No skill files were imported."
            }
        }
    }

    private struct Location {
        let user: String
        let repo: String
        let tail: String
        let namespace: String?

        init(_ input: String) throws {
            let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
            let normalized = trimmed.contains("://") ? trimmed : "https://" + trimmed
            // Foundation's automatic repair can double-encode an existing %20
            // when the same URL also contains literal Unicode. Encode only
            // non-URL characters first, retaining authored percent triplets.
            let allowed = CharacterSet.urlFragmentAllowed.union(CharacterSet(charactersIn: "%#"))
            guard let encoded = normalized.addingPercentEncoding(withAllowedCharacters: allowed),
                  let url = URL(string: encoded, encodingInvalidCharacters: false),
                  ["http", "https"].contains(url.scheme ?? ""),
                  url.user == nil, url.password == nil else {
                throw ResolutionError.invalidURL
            }
            var parts = url.pathComponents.filter { $0 != "/" }
            guard parts.count >= 3 else { throw ResolutionError.invalidURL }
            user = parts.removeFirst()
            repo = parts.removeFirst()
            if url.host?.lowercased() == "github.com" {
                guard let kind = parts.first, kind == "blob" || kind == "tree" else {
                    throw ResolutionError.invalidURL
                }
                parts.removeFirst()
            } else if url.host?.lowercased() != "raw.githubusercontent.com" {
                throw ResolutionError.invalidURL
            }
            // Decoding an escaped slash must not create an assumed ref boundary.
            parts = parts.joined(separator: "/").split(separator: "/").map(String.init)
            guard !parts.isEmpty else { throw ResolutionError.invalidURL }
            if parts.count >= 3, parts[0] == "refs",
               parts[1] == "heads" || parts[1] == "tags" {
                namespace = parts[1]
                parts.removeFirst(2)
            } else {
                namespace = nil
            }
            guard !parts.isEmpty else { throw ResolutionError.invalidURL }
            tail = parts.joined(separator: "/")
        }

        func api(_ path: String) -> URL {
            Resolved.url(host: "api.github.com", path: "/repos/\(user)/\(repo)/\(path)")
        }

        func resolved(refName: String, commit: String) throws -> Resolved {
            guard GitHubSkillSource.validSHA(commit),
                  var path = GitHubSkillSource.pathFollowing(refName: refName, in: tail) else {
                throw ResolutionError.invalidResponse
            }
            if path != "SKILL.md", !path.hasSuffix("/SKILL.md") {
                path = path.isEmpty ? "SKILL.md" : path + "/SKILL.md"
            }
            return Resolved(user: user, repo: repo, commit: commit.lowercased(), filePath: path)
        }
    }

    private struct GitObject: Decodable {
        let type: String
        let sha: String
    }

    private struct GitReference: Decodable {
        let ref: String
        let object: GitObject
    }

    private struct GitTag: Decodable {
        let object: GitObject
    }

    private struct GitCommit: Decodable {
        let sha: String
    }

    /// Git ref names are byte-exact. Swift String equality and prefix checks
    /// consider NFC/NFD spellings equal, which can select a different Git ref.
    /// Drop UTF-8 bytes only after an exact ref plus slash boundary is verified.
    private static func pathFollowing(refName: String, in tail: String) -> String? {
        let bytes = tail.utf8
        let refBytes = refName.utf8
        guard bytes.starts(with: refBytes) else { return nil }
        let remainder = bytes.dropFirst(refBytes.count)
        if remainder.isEmpty { return "" }
        guard remainder.first == 0x2f else { return nil }
        return String(decoding: remainder.dropFirst(), as: UTF8.self)
    }

    private static func validSHA(_ value: String) -> Bool {
        value.count == 40 && value.utf8.allSatisfy {
            (48...57).contains($0) || (65...70).contains($0) || (97...102).contains($0)
        }
    }

    private static func decode<T: Decodable>(_ type: T.Type, _ data: Data) throws -> T {
        do { return try JSONDecoder().decode(type, from: data) }
        catch { throw ResolutionError.invalidResponse }
    }

    /// The fetch closure is the store's existing API retry/access path. Tests
    /// inject real-shaped GitHub responses into this production implementation.
    static func resolve(_ input: String,
                        fetchJSON: @Sendable (URL) async throws -> Data) async throws -> Resolved {
        let location = try Location(input)
        let first = String(location.tail.split(separator: "/")[0])
        if location.namespace == nil, validSHA(first) {
            let commit = try decode(GitCommit.self,
                await fetchJSON(location.api("git/commits/\(first)")))
            guard commit.sha.lowercased() == first.lowercased() else {
                throw ResolutionError.invalidResponse
            }
            return try location.resolved(refName: first, commit: commit.sha)
        }

        var matches: [(name: String, object: GitObject)] = []
        for namespace in location.namespace.map({ [$0] }) ?? ["heads", "tags"] {
            let refs = try decode([GitReference].self,
                await fetchJSON(location.api("git/matching-refs/\(namespace)/\(first)")))
            let prefix = "refs/\(namespace)/"
            for reference in refs {
                let refBytes = reference.ref.utf8
                guard refBytes.starts(with: prefix.utf8), validSHA(reference.object.sha) else {
                    throw ResolutionError.invalidResponse
                }
                let name = String(decoding: refBytes.dropFirst(prefix.utf8.count), as: UTF8.self)
                guard !name.isEmpty else { throw ResolutionError.invalidResponse }
                if pathFollowing(refName: name, in: location.tail) != nil {
                    matches.append((name, reference.object))
                }
            }
        }
        guard let longest = matches.map({ $0.name.utf8.count }).max() else {
            // GitHub permalink abbreviations still require an actual commit
            // lookup; an unknown branch is never guessed from path components.
            if location.namespace == nil, (7..<40).contains(first.count),
               first.utf8.allSatisfy({ (48...57).contains($0) || (65...70).contains($0) || (97...102).contains($0) }) {
                let commit = try decode(GitCommit.self,
                    await fetchJSON(location.api("commits/\(first)")))
                guard commit.sha.lowercased().hasPrefix(first.lowercased()) else {
                    throw ResolutionError.invalidResponse
                }
                return try location.resolved(refName: first, commit: commit.sha)
            }
            throw ResolutionError.unknownRevision
        }
        let selected = matches.filter { $0.name.utf8.count == longest }
        let identities = Set(selected.map { $0.object.type + ":" + $0.object.sha.lowercased() })
        guard identities.count == 1, let match = selected.first else {
            throw ResolutionError.ambiguousRevision
        }

        var object = match.object
        var visited = Set<String>()
        while object.type == "tag" {
            guard validSHA(object.sha), visited.insert(object.sha.lowercased()).inserted,
                  visited.count <= 16 else { throw ResolutionError.invalidResponse }
            object = try decode(GitTag.self,
                await fetchJSON(location.api("git/tags/\(object.sha)"))).object
        }
        guard object.type == "commit" else { throw ResolutionError.invalidResponse }
        return try location.resolved(refName: match.name, commit: object.sha)
    }
}
