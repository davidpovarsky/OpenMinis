# GitHub Skill source regression checks

These tests compile the actual Foundation-only production resolver together with
independent GitHub response fixtures. They do not copy its implementation.
Run from the repository root with a Swift 6 toolchain:

```sh
swiftc -swift-version 6 \
  src/ios/Agent/Session/GitHubSkillSource.swift \
  src/ios/MinisTests/Standalone/GitHubSkillSourceTests.swift \
  -o /tmp/openminis-github-skill-source-tests
/tmp/openminis-github-skill-source-tests
```

The 19 cases cover slash branches and tags, annotated tags, commit permalinks,
raw URLs and explicit ref namespaces, immutable sibling revisions, unknown
and ambiguous refs, malformed and error responses, bounded tag resolution,
literal and escaped Unicode, spaces, percent signs, fragment characters,
and byte-distinct Git refs with canonically equivalent NFC/NFD spellings.
There are no network requests, simulator actions, signing or app dependencies.
An optional exact test name selects one case for causal diagnosis.

Actual qualification on 2026-12-09 used Apple Swift 6.4 in Swift 6 language mode.
The original positional parser passed 2 cases and failed 2 slash-ref cases.
The first candidate passed 15/16; its mixed Unicode/percent URL failure was
preserved and corrected without changing the original 16 assertions.
The next 18 cases passed, and the actual preflight/actor source boundary
typechecked. The changed app files also parsed and the Xcode project passed
plutil validation.

A subsequent independent review identified Swift String's canonical Unicode
equivalence as incompatible with byte-exact Git ref names. The new NFC/NFD case
failed against that 18-case candidate with an ambiguous revision. After changing
ref prefix matching, boundary offsets and longest-match selection to UTF-8 bytes,
all 19 cases passed; the previous 18 assertions remain unchanged. The URL parsing
and preflight interface are unchanged by that correction.

These component checks do not claim an app link, installed OpenMinis Skill import
or device execution.
