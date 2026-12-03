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

Last updated: 2026-12-03, the tools template at v0.7.0 (rumdl, MD076 tight, a licence per kind of file) is merged into `ph14-adoption` in both repositories; ws2's `switch` track waits to be combined with the adoption.

## One thing this phase must not forget

**Close ADR-021's [open point 7](open-points.md).**
The gate now enforces what the ADR states (one sentence per line, checked by rumdl), so the resolution is to record that in the open point, not a new ADR.
The seventeen sealed records excluded from the lint stay as they are until the owner re-seals them or decides they stay as written.

## Where the work stands

- `ph14-adoption` carries the tools template at v0.7.0: `just check` is the gate, in the devShell, with rumdl as the Markdown gate.
- ws2 (the engine as a package) is in progress.
  Tracks `ci`, `documents`, `link-allowance`, `author-tools` and `sentence-per-line` are merged into `ph14-adoption`.
  Track `switch` (`ph14-ws2-tr5-switch`, tasks `ts1` to `ts7`, 23 commits, pushed in both repositories) is **not** merged.
  It was cut from 4c1db65, before the tools adoption, so it rewrites the same ground: `docsys.yaml`, the pre-commit hook, CI, the gate's account `codifying/gate.md`, `pyproject.toml`, the flake.
  Whether it merges cleanly is untested.
- The engine (`docsys/`, submodule) is on `ph14-adoption` at the same template version, its markdownlint rule removed; the pointer here names its merge commit.

## Next action

Close ws2, following [Closing ws2](ws2-closing.md), "Close ws2", with these changes since it was written:

1. Combine `ph14-ws2-tr5-switch` with `ph14-adoption`, the engine first, then this repository (the pointer must name a commit already on the engine's remote).
   [`CONTRIBUTING.md`](../../../steering/CONTRIBUTING.md) rebases only branches never pushed; this one is pushed, so a merge is the likely route, but that is the owner's ruling to confirm.
   Resolve the gate files so that the gate stays `just check` from the template and runs `docsys check` as the switch's step; check that `project.just` still holds this repository's own checks.
2. Present each task to the owner before merging it, as the closing plan says.
3. Bring ws2 to *done* in [the plan](plan.md) and [Workstreams](workstreams.md), add the changelog entry, push with the owner's word, and check CI on both repositories.

Then ws1's remaining defects, then ws3, per [the plan](plan.md).

## Waits on the user

- The sealed records' fate (the item above).
- The route for combining the `switch` track with the adoption (merge or rebase).
- The word to push, at the close of ws2.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
