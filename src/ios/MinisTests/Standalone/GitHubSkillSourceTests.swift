import Foundation

private let commitA = String(repeating: "a", count: 40)
private let commitB = String(repeating: "b", count: 40)
private let tagA = String(repeating: "c", count: 40)

private actor FixtureAPI {
    enum Failure: Error { case unexpectedRequest(String), unavailable }
    let responses: [String: String]
    var requests: [String] = []
    init(_ responses: [String: String]) { self.responses = responses }
    func fetch(_ url: URL) throws -> Data {
        requests.append(url.path)
        guard let body = responses[url.path] else { throw Failure.unexpectedRequest(url.path) }
        if body == "UNAVAILABLE" { throw Failure.unavailable }
        return Data(body.utf8)
    }
}

private func reference(_ name: String, _ sha: String = commitA, type: String = "commit") -> String {
    #"{"ref":"\#(name)","object":{"type":"\#(type)","sha":"\#(sha)"}}"#
}
private func list(_ refs: String...) -> String { "[" + refs.joined(separator: ",") + "]" }
private let apiBase = "/repos/example/skills/"

private func resolve(_ url: String, _ api: FixtureAPI) async throws -> GitHubSkillSource.Resolved {
    try await GitHubSkillSource.resolve(url) { url in try await api.fetch(url) }
}

@main
struct GitHubSkillSourceTests {
    enum Assertion: Error { case failed(String) }
    static func require(_ value: Bool, _ message: String) throws {
        if !value { throw Assertion.failed(message) }
    }

    static func main() async {
        let selected = CommandLine.arguments.dropFirst().first
        var passed = 0
        var failed = 0
        func test(_ name: String, _ body: () async throws -> Void) async {
            if let selected, selected != name { return }
            do { try await body(); passed += 1; print("PASS \(name)") }
            catch { failed += 1; print("FAIL \(name): \(error)") }
        }

        await test("ordinary branch and immutable content URLs") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/main": list(reference("refs/heads/main")),
                apiBase + "git/matching-refs/tags/main": "[]"
            ])
            let source = try await resolve("https://github.com/example/skills/blob/main/cherri/SKILL.md", api)
            try require(source.commit == commitA && source.dirPath == "cherri", "wrong source")
            try require(source.rawURL.absoluteString == "https://raw.githubusercontent.com/example/skills/\(commitA)/cherri/SKILL.md", "raw URL is not pinned")
            let query = URLComponents(url: source.contentsURL(path: "cherri/scripts"), resolvingAgainstBaseURL: false)?.queryItems
            try require(query == [URLQueryItem(name: "ref", value: commitA)], "siblings are not on the preflight commit")
        }

        await test("slash branch from real matching ref names") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/release": list(reference("refs/heads/release-other", commitB), reference("refs/heads/release/cherri-native-recovery")),
                apiBase + "git/matching-refs/tags/release": "[]"
            ])
            let source = try await resolve("https://github.com/example/skills/blob/release/cherri-native-recovery/skills/cherri/SKILL.md", api)
            try require(source.commit == commitA && source.filePath == "skills/cherri/SKILL.md", "branch path was split by position")
        }

        await test("slash tag and annotated tag pin") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/releases": "[]",
                apiBase + "git/matching-refs/tags/releases": list(reference("refs/tags/releases/v2.1", tagA, type: "tag")),
                apiBase + "git/tags/" + tagA: #"{"object":{"type":"commit","sha":"\#(commitB)"}}"#
            ])
            let source = try await resolve("https://github.com/example/skills/tree/releases/v2.1/cherri", api)
            try require(source.commit == commitB && source.filePath == "cherri/SKILL.md", "annotated tag not peeled")
            let requests = await api.requests
            try require(requests.last == apiBase + "git/tags/" + tagA, "tag was reread by mutable name")
        }

        await test("full commit URL validates actual commit") {
            let api = FixtureAPI([apiBase + "git/commits/" + commitA: #"{"sha":"\#(commitA)"}"#])
            let source = try await resolve("https://github.com/example/skills/blob/\(commitA)/cherri/SKILL.md", api)
            try require(source.commit == commitA, "commit changed")
            let requests = await api.requests
            try require(requests.count == 1, "full commit should not enumerate refs")
        }

        await test("short commit is expanded by GitHub") {
            let short = String(commitB.prefix(8))
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/" + short: "[]",
                apiBase + "git/matching-refs/tags/" + short: "[]",
                apiBase + "commits/" + short: #"{"sha":"\#(commitB)"}"#
            ])
            let source = try await resolve("https://github.com/example/skills/blob/\(short)/cherri/SKILL.md", api)
            try require(source.commit == commitB, "short commit was not expanded")
        }

        await test("raw URL with explicit slash branch namespace") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/feature": list(reference("refs/heads/feature/one"))
            ])
            let source = try await resolve("https://raw.githubusercontent.com/example/skills/refs/heads/feature/one/cherri/SKILL.md", api)
            try require(source.filePath == "cherri/SKILL.md", "namespace entered file path")
            let requests = await api.requests
            try require(requests.count == 1, "explicit branch should not query tags")
        }

        await test("raw URL and escaped slash preserve source identity") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/feature": list(reference("refs/heads/feature/one")),
                apiBase + "git/matching-refs/tags/feature": "[]"
            ])
            let source = try await resolve("https://raw.githubusercontent.com/example/skills/feature%2Fone/cherri/SKILL.md", api)
            try require(source.filePath == "cherri/SKILL.md", "escaped branch differs from plain slash")
        }

        await test("root skill directory URL") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/main": list(reference("refs/heads/main")),
                apiBase + "git/matching-refs/tags/main": "[]"
            ])
            let source = try await resolve("github.com/example/skills/tree/main", api)
            try require(source.filePath == "SKILL.md" && source.dirPath.isEmpty, "root directory changed")
        }

        await test("same-named branch and tag do not silently choose") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/v1": list(reference("refs/heads/v1")),
                apiBase + "git/matching-refs/tags/v1": list(reference("refs/tags/v1", commitB))
            ])
            do {
                _ = try await resolve("https://github.com/example/skills/blob/v1/cherri/SKILL.md", api)
                throw Assertion.failed("ambiguous source accepted")
            } catch GitHubSkillSource.ResolutionError.ambiguousRevision {}
        }

        await test("explicit tag resolves branch/tag ambiguity") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/tags/v1": list(reference("refs/tags/v1", commitB))
            ])
            let source = try await resolve("https://raw.githubusercontent.com/example/skills/refs/tags/v1/cherri/SKILL.md", api)
            try require(source.commit == commitB, "explicit tag was ignored")
        }

        await test("unknown ref and similar prefix fail closed") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/release": list(reference("refs/heads/release-other")),
                apiBase + "git/matching-refs/tags/release": "[]"
            ])
            do {
                _ = try await resolve("https://github.com/example/skills/blob/release/cherri/SKILL.md", api)
                throw Assertion.failed("similar-prefix ref accepted")
            } catch GitHubSkillSource.ResolutionError.unknownRevision {}
        }

        await test("malformed GitHub metadata fails closed") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/main": list(reference("refs/heads/main", "bad-sha"))
            ])
            do {
                _ = try await resolve("https://github.com/example/skills/blob/main/cherri/SKILL.md", api)
                throw Assertion.failed("malformed sha accepted")
            } catch GitHubSkillSource.ResolutionError.invalidResponse {}
        }

        await test("API error is preserved without guessed fallback") {
            let api = FixtureAPI([apiBase + "git/matching-refs/heads/main": "UNAVAILABLE"])
            do {
                _ = try await resolve("https://github.com/example/skills/blob/main/cherri/SKILL.md", api)
                throw Assertion.failed("network error converted to success")
            } catch FixtureAPI.Failure.unavailable {}
            let requests = await api.requests
            try require(requests.count == 1, "resolver attempted a guessed fallback")
        }

        await test("annotated tag cycles cannot loop") {
            let api = FixtureAPI([
                apiBase + "git/matching-refs/heads/v1": "[]",
                apiBase + "git/matching-refs/tags/v1": list(reference("refs/tags/v1", tagA, type: "tag")),
                apiBase + "git/tags/" + tagA: #"{"object":{"type":"tag","sha":"\#(tagA)"}}"#
            ])
            do {
                _ = try await resolve("https://github.com/example/skills/blob/v1/cherri/SKILL.md", api)
                throw Assertion.failed("cyclic tag accepted")
            } catch GitHubSkillSource.ResolutionError.invalidResponse {}
            let requests = await api.requests
            try require(requests.count == 3, "cycle made repeated requests")
        }

        await test("spaces and Unicode remain literal path data") {
            let api = FixtureAPI([apiBase + "git/commits/" + commitA: #"{"sha":"\#(commitA)"}"#])
            let source = try await resolve("https://github.com/example/skills/blob/\(commitA)/כלים%20שלי/SKILL.md", api)
            try require(source.filePath == "כלים שלי/SKILL.md", "decoded path changed")
            try require(source.contentsURL(path: source.dirPath).path.hasSuffix("/כלים שלי"), "API path encoding changed")
            try require(source.rawURL.query == nil && source.rawURL.fragment == nil, "path became query or fragment")
        }

        await test("encoded and literal Unicode URLs resolve identically") {
            let api = FixtureAPI([apiBase + "git/commits/" + commitA: #"{"sha":"\#(commitA)"}"#])
            for path in ["%D7%9B%D7%9C%D7%99%D7%9D%20%D7%A9%D7%9C%D7%99", "כלים שלי"] {
                let source = try await resolve("https://github.com/example/skills/blob/\(commitA)/\(path)/SKILL.md", api)
                try require(source.filePath == "כלים שלי/SKILL.md", "URL spelling changed file identity")
            }
        }

        await test("literal percent and fragment characters decode once") {
            let api = FixtureAPI([apiBase + "git/commits/" + commitA: #"{"sha":"\#(commitA)"}"#])
            let source = try await resolve("https://github.com/example/skills/blob/\(commitA)/literal%2520value%23tag/SKILL.md", api)
            try require(source.filePath == "literal%20value#tag/SKILL.md", "authored percent was decoded twice")
            try require(source.rawURL.fragment == nil && source.rawURL.absoluteString.contains("literal%2520value%23tag"), "literal data changed URL structure")
        }

        await test("Git refs preserve NFC versus NFD byte identity") {
            let nfc = "release/caf\u{00e9}"
            let nfd = "release/cafe\u{0301}"
            let refs = list(reference("refs/heads/" + nfc, commitA),
                            reference("refs/heads/" + nfd, commitB))
            for (name, expectedCommit) in [(nfc, commitA), (nfd, commitB)] {
                let api = FixtureAPI([
                    apiBase + "git/matching-refs/heads/release": refs,
                    apiBase + "git/matching-refs/tags/release": "[]"
                ])
                let source = try await resolve("https://github.com/example/skills/blob/\(name)/cherri/SKILL.md", api)
                try require(source.commit == expectedCommit, "Git ref normalization changed commit identity")
                try require(source.filePath == "cherri/SKILL.md", "UTF-8 ref boundary changed the file path")
            }
        }

        await test("unrelated page is rejected before network") {
            let api = FixtureAPI([:])
            do {
                _ = try await resolve("https://github.com/example/skills/issues/17", api)
                throw Assertion.failed("issue page accepted")
            } catch GitHubSkillSource.ResolutionError.invalidURL {}
            let requests = await api.requests
            try require(requests.isEmpty, "invalid URL made a network request")
        }

        print("RESULT \(passed) PASS \(failed) FAIL")
        if failed != 0 { exit(1) }
    }
}
