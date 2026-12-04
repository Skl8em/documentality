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

Last updated: 2026-12-04, ADR-045 keeps the engine in Python, designed for a port, and adds the `excluded-scope` track to ws2; the `switch` track still waits to be combined with the adoption.

## Where the work stands

- `ph14-adoption` carries the tools template at v0.7.0: `just check` is the gate, in the devShell, with rumdl as the Markdown gate.
- ws2 (the engine as a package) is in progress.
  Tracks `ci`, `documents`, `link-allowance`, `author-tools` and `sentence-per-line` are merged into `ph14-adoption`.
  Track `switch` (tasks `ts1` to `ts7`, 23 commits, pushed in both repositories) is **not** merged.
  Merge it from `origin/ph14-ws2-tr5-switch`: the local branch of that name is a rewritten copy with the same subjects and no history in common with `ph14-adoption`, while the remote one forks from it at 4c1db65.
  It was cut before the tools adoption, so it rewrites the same ground: `docsys.yaml`, the pre-commit hook, CI, the gate's account `codifying/gate.md`, `pyproject.toml`, the flake.
  Expect conflicts too in `steering/ADR.md` (its row 044 beside this branch's 045) and `steering/CHANGELOG.md` (both branches have a v4.0-alpha.46; this one also has .47, to renumber after the switch's entry).
  Whether it merges cleanly is untested.
- Track `excluded-scope` is planned, not started: the ULID check reads every excluded Markdown file and crashes on one that is not UTF-8 ([review](../../../steering/external-review/engine-performance.md), finding 4).
- The engine (`docsys/`, submodule) is on `ph14-adoption` at the same template version; the pointer here names its merge commit.

## Next action

Close ws2, following [Closing ws2](ws2-closing.md), with these changes since it was written:

1. Combine the `switch` track with `ph14-adoption`, the engine first, then this repository (the pointer must name a commit already on the engine's remote).
   [`CONTRIBUTING.md`](../../../steering/CONTRIBUTING.md) rebases only branches never pushed; this one is pushed, so a merge is the likely route, but that is the owner's ruling to confirm.
   Resolve the gate files so that the gate stays `just check` from the template and runs `docsys check` as the switch's step; check that `project.just` still holds this repository's own checks.
2. Carry out the `excluded-scope` track, as its section of the closing plan says.
3. Present each task to the owner before merging it.
4. Bring ws2 to *done* in [the plan](plan.md) and [Workstreams](workstreams.md), add the changelog entry, push with the owner's word, and check CI on both repositories.

Then ws1's remaining defects, then ws3, per [the plan](plan.md).

## Waits on the user

- The route for combining the `switch` track with the adoption (merge or rebase).
- The word to push, at the close of ws2.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
- Not blocking: whether the ledger and phase-state checks leave the engine for this repository's `tools:` ([review](../../../steering/external-review/engine-performance.md), *The plan and the system*).
