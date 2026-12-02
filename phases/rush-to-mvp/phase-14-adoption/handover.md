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

Last updated: 2026-12-02, the tools template at v0.5.0 (rumdl) waits on `adopt-tools-0.5` in both repositories, ws2's `switch` track waits to be combined with the adoption.

## Three things this phase must not forget

1. **Merge `adopt-tools-0.5` into `ph14-adoption` when the plan is finished, in the engine first, then here.**
   It supersedes `adopt-tools-0.4` (it is stacked on it), so merge only `adopt-tools-0.5`.
   It moves both repositories to version 0.5.0 of the tools template: rumdl replaces markdownlint-cli2 as the Markdown gate, and the convention is strict again (one sentence per line, no break inside a sentence), which is what [ADR-021](../../refoundation/phase-06-refoundation/ADR-021-line-breaks.md) says.
   The engine's branch is pushed and green.
   This repository's branch is red on 40 rumdl findings, left unfixed because `rumdl --fix` mangles text and rewrites sealed records: 20 line-anchor links (`#L27`) in `steering/external-review/external-review.md`, 8 placeholder `…` links in two `template.md` files, 12 line-break findings.
   Settling them is the owner's call (exclude, disable a rule, or edit by hand with a reseal for the sealed ones).
   Do not merge it unasked.
2. **Remove `docsys/src/docsys/markdownlint/sentence-per-line.js`** once `adopt-tools-0.5` is merged: it is the engine's markdownlint rule for the strict convention, and rumdl's MD013 now checks that.
   Nothing loads it after the merge (`markdown_custom_rules` is gone from the template).
   In the engine, `grep -ril markdownlint` finds what refers to it: `src/docsys/config.py`, `tests/test_sentence_per_line.py`, `tests/test_config.py`, its README; read them before deleting, since the engine may still need the rule's name or mapping for other projects.

3. **Close ADR-021's [open point 7](open-points.md)** when item 1 is merged: the gate now enforces what the ADR states, so the point is resolved by the merge, not by a new ADR.
   The four sealed records excluded since 0.4.0 stay as they are until the owner re-seals them or decides they stay as written.

## Where the work stands

- `ph14-adoption` (178b670, pushed, green) carries the tools template at v0.3.0: `just check` is the gate, in the devShell.
- ws2 (the engine as a package) is in progress.
  Tracks `ci`, `documents`, `link-allowance`, `author-tools` and `sentence-per-line` are merged into `ph14-adoption`.
  Track `switch` (`ph14-ws2-tr5-switch`, tasks `ts1` to `ts7`, 23 commits, pushed in both repositories) is **not** merged.
  It was cut from 4c1db65, before the tools adoption, so it rewrites the same ground: `docsys.yaml`, the pre-commit hook, CI, the gate's account `codifying/gate.md`, `pyproject.toml`, the flake.
  Whether it merges cleanly is untested.
- The engine (`docsys/`, submodule) is at df61634 on `ph14-adoption`, still on template v0.3.0; its update to v0.5.0 is on its own `adopt-tools-0.5` (cbf094d, pushed, green).

## Next action

Close ws2, following [Closing ws2](ws2-closing.md), "Close ws2", with these changes since it was written:

1. Combine `ph14-ws2-tr5-switch` with `ph14-adoption`, the engine first, then this repository (the pointer must name a commit already on the engine's remote).
   [`CONTRIBUTING.md`](../../../steering/CONTRIBUTING.md) rebases only branches never pushed; this one is pushed, so a merge is the likely route, but that is the owner's ruling to confirm.
   Resolve the gate files so that the gate stays `just check` from the template and runs `docsys check` as the switch's step; check that `project.just` still holds this repository's own checks.
2. Present each task to the owner before merging it, as the closing plan says.
3. Bring ws2 to *done* in [the plan](plan.md) and [Workstreams](workstreams.md), add the changelog entry, push with the owner's word, and check CI on both repositories.

Then ws1's remaining defects, then ws3, per [the plan](plan.md).

## Waits on the user

- The fate of the 40 rumdl findings, and then the merge of `adopt-tools-0.5` (item 1 above), whenever they choose.
- The sealed records' fate (item 3).
- The route for combining the `switch` track with the adoption (merge or rebase).
- The word to push, at the close of ws2.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
