---
title: "ADR register — every decision, taken on record"
force: decide
verb: enact
intention: suasive
view: diachronic
provenance: { type: function, id: steering }
constitutive: yes
audience: [contributor, decider]
reader: H+M
status: stable
retention: permanent
---

This is the **central register** — the *act* face of deciding: it takes each decision on record, dated, in one line.
It does not argue and it does not unfold consequences.
The **motivation (`justify`)** and the **implications (`entail`)** of each decision live in its **phase folder** under [`phases/`](../phases/README.md) — because a decision belongs with the effort that produced it (its provenance), not in a pile of all decisions.

Append-only: a row is never edited.
A superseding decision is a new row and a new record that sets `supersedes`.

| # | Decision | Phase | Date | Status |
| --- | --- | --- | --- | --- |
| [001](../phases/naive-sketch/phase-01-foundation/ADR-001-inscribed-act.md) | A document is an inscribed act with a `force` | 01-foundation | 2026-07-11 | superseded by 014 |
| [002](../phases/naive-sketch/phase-02-theory/ADR-002-perlocution-typology.md) | `perlocution` is an open typology; `prove`/`decide` are `convince` | 02-theory | 2026-07-11 | superseded by 015 |
| [003](../phases/naive-sketch/phase-02-theory/ADR-003-recommend-force.md) | Add `recommend` as the twelfth force | 02-theory | 2026-07-11 | accepted |
| [004](../phases/naive-sketch/phase-02-theory/ADR-004-drop-diataxis.md) | Drop the `diataxis` field; derive it | 02-theory | 2026-07-11 | accepted |
| [005](../phases/naive-sketch/phase-02-theory/ADR-005-verb-soft-summary.md) | `verb` is a soft summary; store only when it diverges | 02-theory | 2026-07-11 | accepted |
| [006](../phases/naive-sketch/phase-03-reorganization/ADR-006-audience-model.md) | Audience = roles × `reader`; audience lives in `structure/` | 03-reorganization | 2026-07-11 | superseded by 017 (for this project) |
| [007](../phases/naive-sketch/phase-03-reorganization/ADR-007-fractal-reorg.md) | Self-similar reorg: `write/` + `structure/`, forces by door | 03-reorganization | 2026-07-11 | accepted |
| [008](../phases/naive-sketch/phase-03-reorganization/ADR-008-tree-axis-declaration.md) | Declare `axis` + `dominant-community` at each tree root | 03-reorganization | 2026-07-11 | accepted |
| [009](../phases/naive-sketch/phase-03-reorganization/ADR-009-teach-onramp.md) | Add a `teach` on-ramp; enforce obligations by validation | 03-reorganization | 2026-07-11 | accepted |
| [010](../phases/naive-sketch/phase-04-disentanglement/ADR-010-product-vs-docs.md) | Disentangle product (users) from `docs/` (contributors) | 04-disentanglement | 2026-07-11 | accepted |
| [011](../phases/naive-sketch/phase-05-records-governance/ADR-011-entail-face.md) | `decide` gains a forward `entail` face (act / justify / entail) | 05-records-governance | 2026-07-12 | accepted |
| [012](../phases/naive-sketch/phase-05-records-governance/ADR-012-decisions-by-phase.md) | Group decision records by phase; `steering` function; this register | 05-records-governance | 2026-07-12 | accepted |
| [013](../phases/naive-sketch/phase-05-records-governance/ADR-013-open-pairings.md) | force × perlocution pairings are open defaults, not a constraint | 05-records-governance | 2026-07-12 | accepted |
| [014](../phases/refoundation/phase-06-refoundation/ADR-014-adopt-refoundation.md) | Adopt the Ferraris-grounded refoundation of the theory | 06-refoundation | 2026-07-21 | accepted |
| [015](../phases/refoundation/phase-06-refoundation/ADR-015-perlocution-floor.md) | Perlocution has no zero; forces are recognized cells | 06-refoundation | 2026-07-21 | accepted |
| [016](../phases/refoundation/phase-06-refoundation/ADR-016-force-space.md) | know/do/govern is a gloss; recommend & entail are extensions | 06-refoundation | 2026-07-21 | accepted |
| [017](../phases/refoundation/phase-06-refoundation/ADR-017-audience.md) | Audience: roles collapse, distance is the live axis, human/machine orthogonal | 06-refoundation | 2026-07-21 | accepted |
| [018](../phases/refoundation/phase-06-refoundation/ADR-018-shelf.md) | Source shelf vs generated surface; the catalogue is the pivot | 06-refoundation | 2026-07-21 | accepted |
| [020](../phases/refoundation/phase-06-refoundation/ADR-020-scope-phase-i.md) | Scope Phase I; defer and re-found Phase II | 06-refoundation | 2026-07-21 | superseded by 042 |
| [021](../phases/refoundation/phase-06-refoundation/ADR-021-line-breaks.md) | Semantic line breaks (one sentence per line) in Markdown source | 06-refoundation | 2026-07-21 | accepted |
| [022](../phases/refoundation/phase-07-structuring-tutorial/ADR-022-functions-first.md) | Front-end correction: functions first, distance per community, mutable groupings & eras | 07-structuring-tutorial | 2026-07-21 | accepted |
| [023](../phases/refoundation/phase-07-structuring-tutorial/ADR-023-tutorial-rewrite.md) | Tutorial rewrite: relevance not recurrence, `imagine`, organize-for-author, fractal explicit, conventional docs as examples | 07-structuring-tutorial | 2026-07-24 | accepted |
| [024](../phases/refoundation/phase-08-refactor/ADR-024-producer-shelf.md) | Producer shelf: dissolve `docs/`, provenance at root (`steering/` `imagine/` `phases/`) | 08-refactor | 2026-07-25 | accepted |
| [025](../phases/refoundation/phase-08-refactor/ADR-025-governance-axis.md) | Govern by domain governed; transversal/vertical tension irreducible; `concerns` coordinate; generate-don't-move | 08-refactor | 2026-07-25 | accepted |
| [026](../phases/refoundation/phase-08-refactor/ADR-026-floor-value-state.md) | The perlocution/intention floor value is `state`, not `none` | 08-refactor | 2026-07-25 | accepted |
| [027](../phases/refoundation/phase-08-refactor/ADR-027-gerund-naming.md) | Function folders and provenance ids take the gerund form | 08-refactor | 2026-08-01 | accepted |
| [028](../phases/refoundation/phase-09-tooling/ulid-identifiers.md) | ULID + slug identifiers: ULID in frontmatter, `<slug>.md` filenames, convention kept open | 09-tooling | 2026-08-01 | accepted |
| [029](../phases/refoundation/phase-10-schema/hosting-codeberg-github-mirror.md) | Hosting: canonical on Codeberg, mirrored to GitHub | 10-schema | 2026-08-03 | superseded by 034 |
| [030](../phases/refoundation/phase-10-schema/register-derived-constitutive.md) | `register` derived from `constitutive` + direction of fit; `constitutive` stored | 10-schema | 2026-08-03 | accepted |
| [031](../phases/refoundation/phase-10-schema/content-hash-fixity.md) | Content-hash fixity: an optional `hash:` seals each frozen record | 10-schema | 2026-08-03 | accepted |
| [032](../phases/refoundation/phase-10-schema/adr-tiering.md) | ADR tiering: a record earns an ADR by installing a standing obligation | 10-schema | 2026-08-03 | accepted |
| [033](../phases/refoundation/phase-10-schema/operationalizing-function.md) | `operationalizing` is the sixth function, between theory and product | 10-schema | 2026-08-03 | accepted |
| [034](../phases/refoundation/phase-10-schema/hosting-github-canonical.md) | Hosting: GitHub canonical; Codeberg deferred to a self-hosted Forgejo | 10-schema | 2026-09-12 | accepted |
| [035](../phases/refoundation/phase-12-codifying/codifying-function.md) | `codifying` is the seventh function, the account of the tooling | 12-codifying | 2026-09-23 | accepted |
| [036](../phases/refoundation/phase-11-tooling-hardening/closed-frontmatter-vocabulary.md) | The frontmatter vocabulary is closed; a field earns its place by carrying a reason | 11-tooling-hardening | 2026-09-24 | accepted |
| [037](../phases/refoundation/phase-11-tooling-hardening/yaml-source-generated-json.md) | The schema's source is YAML; its JSON is a generated artifact, kept for now | 11-tooling-hardening | 2026-09-24 | superseded by 044 |
| [038](../phases/refoundation/phase-11-tooling-hardening/unstarted-work-unnumbered.md) | Unstarted work is never referred to by number | 11-tooling-hardening | 2026-09-24 | accepted |
| [039](../phases/refoundation/phase-12-codifying/paired-change-rule.md) | A change to the tooling that explains nothing fails the gate | 12-codifying | 2026-09-24 | accepted |
| [040](../phases/refoundation/phase-12-codifying/paired-change-where-it-fails.md) | The paired-change rule fails where work lands (`main`, `develop`, a detached checkout) and skips tests and comment-only edits; refines 039 | 12-codifying | 2026-09-24 | accepted |
| [041](../phases/refoundation/phase-12-codifying/phase-ledger.md) | The current phase is declared once, in a ledger (`steering/phases.yaml`); a phase transition is an edit to it, and the gate checks every other place against it | 12-codifying | 2026-10-07 | accepted |
| [042](../phases/rush-to-mvp/phase-13-design/rush-to-mvp.md) | Phase I closes by ruling; the next era is a rush to a minimal viable product, ended by an observable condition on `weft`; no new gate check about the project's own state meanwhile | 13-design | 2026-10-09 | accepted |
| [043](../phases/rush-to-mvp/phase-13-design/licensing.md) | Licensing by kind of artefact: GPL-3.0-or-later for the engine, AGPL-3.0-or-later for services, CC0 for what adopters copy, CC BY-SA 4.0 for the prose; mapped in `REUSE.toml` | 13-design | 2026-10-10 | accepted |
| [044](../phases/rush-to-mvp/phase-14-adoption/one-vocabulary-read-directly.md) | The engine's YAML is the one frontmatter vocabulary, read directly; `schema/` and its generated JSON retire with `scripts/`; supersedes 037 | 14-adoption | 2026-10-21 | accepted |
| [045](../phases/rush-to-mvp/phase-14-adoption/engine-language.md) | The engine stays in Python, designed so that it can be ported; the Rust question reopens on the triggers the record states | 14-adoption | 2026-12-04 | accepted |

Rows 036–038 record decisions Phase 11 took on 2026-09-15, 2026-09-17 and 2026-09-13 and never wrote down; they were written by Phase 12, and the date column is the date they were recorded.

The ordinal in the `#` column is a **generated display number** (ADR-028): a record's identity is the ULID in its frontmatter (`id`), not a stored count.
New records keep `<slug>.md` filenames; older rows keep their `ADR-NNN` names for now (the naming convention is open — see the technical-debt tracker).

**One demotion, in Phase 10.**
ADR-019 (restart strategy: front-end first, reorg in Phase 08) left this register under the receivability test (ADR-032): it sequenced a plan, and once executed it obliges nobody.
Its record stays frozen and unedited at [`phases/refoundation/phase-06-refoundation/ADR-019-restart.md`](../phases/refoundation/phase-06-refoundation/ADR-019-restart.md) — a demoted decision was still taken — and the plan content it carried is held by [`roadmap.md`](roadmap.md).
The ordinal 019 is retired rather than reused: the numbers are generated display labels, so the gap costs nothing and every existing reference still resolves.

To add a decision: append a row here, and write its full record (context + `justify` + `entail`) in the current phase folder as `<slug>.md`, with an `id` minted by `docsys id`.
