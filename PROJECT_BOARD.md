# Project Board

This is a living working-memory document for this repository.
It is intentionally lightweight. Humans and coding agents should update it when useful discoveries, ideas, plans, optimizations, problems, or follow-up work arise during normal development.
Do not turn this into a duplicate issue tracker or a dump of temporary thoughts.

## Inbox

Quick captures that still need classification.

## Ideas & Opportunities

Potential improvements, features, optimizations, or architectural ideas.

## Discoveries & Tips

Useful technical discoveries, undocumented behavior, shortcuts, implementation tricks, platform behavior, or reusable knowledge discovered while working.

## Experiments / Investigations

Things worth testing or researching before deciding whether to implement them.

## Open Questions

Important unresolved questions or uncertainties.

## Planned / Todo

Concrete work that is worth doing but is not part of the current task.

Use Markdown checkboxes where useful:

- [ ] Example item

## Done

Completed items that are still useful to retain because they document an important decision, discovery, or implementation.

Example:

- [x] Example improvement
  - Implemented: YYYY-MM-DD
  - Commit/PR: ...
  - Notes: ...

- [x] Resolve GitHub Skill URLs against actual branch/tag refs and keep SKILL.md plus sibling downloads on one immutable commit (2026-12-09).
  - Slash-named refs no longer become a shorter ref plus a wrong directory. Full/short commit URLs and annotated tags are resolved explicitly; ambiguous branch/tag names request a commit permalink.
  - Preflight resolution is retained through overwrite confirmation and background sibling download. Existing anonymous API access and bounded retry behavior remain in use.
  - Mixed literal Unicode and existing percent escapes need explicit URL normalization on Foundation; automatic repair can turn an authored %20 into %2520. Literal percent data must still decode exactly once.
  - Git ref names must use exact UTF-8 boundaries and offsets: Swift String equality and prefix matching treat canonically equivalent NFC/NFD spellings as equal, while Git can store them as different refs. The causal failure and its byte-exact correction are preserved.
  - Scoped validation: actual Swift 6.4 compiler, 19 Foundation fixtures and preflight actor-boundary typecheck passed; original slash-ref failures and both Unicode failures are preserved in the handoff. Installed app import and full app build remain separate acceptance work.

## Archive

Older completed/superseded items that still have historical value.
