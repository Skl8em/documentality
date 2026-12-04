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

Last updated: 2026-12-04, the `switch` track is merged into `ph14-adoption` in both repositories and pushed; `excluded-scope` is the next track.

## Where the work stands

- `ph14-adoption` carries the tools template at v0.7.0 and the switch: `just check` is the gate, in the devShell; its `test` step runs `docsys check`, and `scripts/` and `schema/` are gone.
  [`codifying/gate.md`](../../../codifying/gate.md) states what it runs.
- ws2 (the engine as a package) is in progress: every track but `excluded-scope` is merged.
- The engine (`docsys/`, submodule) is on `ph14-adoption` at its merge of the switch; the pointer here names it.
- The local branches `main` and `ph14-ws2-tr5-switch` of this repository, and `main` and `ph14-ws2-tr5-switch` of the engine, differ from their remote counterparts, the local `ph14-ws2-tr5-switch` here sharing no history with `ph14-adoption`: do not merge or push from them before the owner says which history is right.

## Next action

The `excluded-scope` track of [Closing ws2](ws2-closing.md): the ULID check stops reading what the scope excludes, which costs every run and crashes on a Markdown file that is not UTF-8.
Its branch is `ph14-ws2-tr7-excluded-scope`, in both repositories, cut from `ph14-adoption`; its steps are in its section of the closing plan.
Present it to the owner before merging it.

Then *Close ws2* in the same page, then ws1's remaining defects, then ws3, per [the plan](plan.md).

## Waits on the user

- Which history is right for the local branches named above.
- The word to push, at the close of ws2.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
- Not blocking: whether the ledger and phase-state checks leave the engine for this repository's `tools:` ([review](../../../steering/external-review/engine-performance.md), *The plan and the system*).
