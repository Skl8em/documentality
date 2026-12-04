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

Last updated: 2026-12-04, ws2 is done and both phase branches are pushed; ws1's remaining defects are next.

## Where the work stands

- `ph14-adoption` carries the tools template at v0.7.0 and the switch: `just check` is the gate, in the devShell; its `test` step runs `docsys check`, and `scripts/` and `schema/` are gone.
  [`codifying/gate.md`](../../../codifying/gate.md) states what it runs.
- ws2 (the engine as a package) is done; `ph14-adoption` is pushed in both repositories.
- The engine (`docsys/`, submodule) is on `ph14-adoption`; the pointer here names its tip.
- The local branches `main` and `ph14-ws2-tr5-switch` of this repository, and `main` and `ph14-ws2-tr5-switch` of the engine, differ from their remote counterparts, the local `ph14-ws2-tr5-switch` here sharing no history with `ph14-adoption`: do not merge or push from them before the owner says which history is right.

## Next action

ws1, *Fix what the kit will teach*: the six defects in [Workstreams](workstreams.md), then ws3, per [the plan](plan.md).
Cut its first track from `ph14-adoption` by the `branch-and-commit` skill.

## Waits on the user

- Which history is right for the local branches named above.
- [Open point 5](open-points.md), `weft`'s functions and provenance map, which blocks ws4.
- Not blocking: whether the ledger and phase-state checks leave the engine for this repository's `tools:` ([review](../../../steering/external-review/engine-performance.md), *The plan and the system*).
