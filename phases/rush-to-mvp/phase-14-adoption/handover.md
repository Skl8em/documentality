---
title: "Phase 14 adoption — handover"
force: instruct
intention: state
view: synchronic
provenance: { type: project, id: phase-14-adoption }
constitutive: no
distance: initiated
audience: [contributor]
reader: H+M
status: draft
---

Where Phase 14 stands and what a new thread does first.
It holds state, not history: what changed is in the commits, what was decided is in [Rulings](rulings.md) and [Open points](open-points.md).
Rewrite it, never append, when the next thing to do changes.

Last updated: 2026-12-02, the tools template at v0.4.0 waits on a branch, ws2's `switch` track waits to be combined with the adoption.

## Two things this phase must not forget

1. **Merge `adopt-tools-0.4` into `ph14-adoption` when the plan is finished.**
   The branch is pushed and its CI is green (run 46750397924, commit d2a14a5).
   It moves this repository to version 0.4.0 of the tools template: the template's Semantic Line Breaks rule replaces the strict sentence rule, 29 lines in 15 files were split, four sealed records are excluded from markdownlint.
   It is deliberately not merged: tools work and adoption work go on there, and the project owner merges it when they resume work on these repositories.
   Do not merge it unasked.
2. **Settle ADR-021** ([open point 7](open-points.md)).
   [ADR-021](../../refoundation/phase-06-refoundation/ADR-021-line-breaks.md) says one sentence per line; the gate on `adopt-tools-0.4` enforces less (a break after each sentence, none inside a hyphenated word).
   The owner decides, by one of two acts: a new ADR that supersedes ADR-021 (its `superseded-by` and reseal are deliberate, with `docsys seal --reseal`), or the engine's strict rule loaded again through `markdown_custom_rules` in `.copier-answers.yml`.
   Until then the ADR states a convention the gate does not check.
   The four excluded sealed records stay excluded until the owner re-seals them or decides they stay as written.

## Where the work stands

- `ph14-adoption` (178b670, pushed, green) carries the tools template at v0.3.0: `just check` is the gate, in the devShell.
- ws2 (the engine as a package) is in progress.
  Tracks `ci`, `documents`, `link-allowance`, `author-tools` and `sentence-per-line` are merged into `ph14-adoption`.
  Track `switch` (`ph14-ws2-tr5-switch`, tasks `ts1` to `ts7`, 23 commits, pushed in both repositories) is **not** merged.
  It was cut from 4c1db65, before the tools adoption, so it rewrites the same ground: `docsys.yaml`, the pre-commit hook, CI, the gate's account `codifying/gate.md`, `pyproject.toml`, the flake.
  Whether it merges cleanly is untested.
- The engine (`docsys/`, submodule) is at df61634 on `ph14-adoption`, and itself still on template v0.3.0; its `copier update` to v0.4.0 is the one left from item 4 of the tools repository's `PLAN.md`.

## Next action

Close ws2, following [Closing ws2](ws2-closing.md), "Close ws2", with these changes since it was written:

1. Combine `ph14-ws2-tr5-switch` with `ph14-adoption`, the engine first, then this repository (the pointer must name a commit already on the engine's remote).
   [`CONTRIBUTING.md`](../../../steering/CONTRIBUTING.md) rebases only branches never pushed; this one is pushed, so a merge is the likely route, but that is the owner's ruling to confirm.
   Resolve the gate files so that the gate stays `just check` from the template and runs `docsys check` as the switch's step; check that `project.just` still holds this repository's own checks.
2. Present each task to the owner before merging it, as the closing plan says.
3. Bring ws2 to *done* in [the plan](plan.md) and [Workstreams](workstreams.md), add the changelog entry, push with the owner's word, and check CI on both repositories.

Then ws1's remaining defects, then ws3, per [the plan](plan.md).

## Waits on the user

- The merge of `adopt-tools-0.4` (item 1 above), whenever they choose.
- The ADR-021 decision (item 2 above), and the sealed records' fate.
- The route for combining the `switch` track with the adoption (merge or rebase).
- The word to push, at the close of ws2.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
