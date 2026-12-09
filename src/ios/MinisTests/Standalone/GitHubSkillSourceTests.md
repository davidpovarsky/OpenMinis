# GitHub Skill source regression checks

These tests compile the actual Foundation-only production resolver together with
independent GitHub response fixtures. They do not copy its implementation.
Run from the repository root with a Swift6 toolchain:

```sh
swiftc -swift-version 6 \
  src/ios/Agent/Session/GitHubSkillSource.swift \
  src/ios/MinisTests/Standalone/GitHubSkillSourceTests.swift \
  -o /tmp/openminis-github-skill-source-tests
/tmp/openminis-github-skill-source-tests
```

The18 cases cover slash branches/tags, annotated tags, commit permalinks,
raw URLs and explicit ref namespaces, immutable sibling revision, unknown
and ambiguous refs, malformed/error responses, bounded tag resolution,
and literal/escaped Unicode, spaces, percent signs and fragment characters.
There are no network requests, simulator actions, signing or app dependencies.

Actual qualification on2026-12-09 used Apple Swift6.4 in Swift6 language mode.
The original positional parser passed2 cases and failed2 slash-ref cases.
The first candidate passed15/16; its mixed Unicode/percent URL failure was
preserved and corrected without changing the original16 assertions.
The final18 cases passed, and the actual preflight/actor source boundary
typechecked. The changed app files also parsed and the Xcode project passed
plutil validation. These component checks do not claim an app link, installed
OpenMinis Skill import or device execution.
