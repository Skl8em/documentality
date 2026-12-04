---
title: "The gate — one command, every check, one verdict"
force: explain
intention: formative
view: synchronic
provenance: { type: function, id: codifying }
constitutive: no
distance: initiated
audience: [contributor]
reader: H+M
status: draft
---

**Read this before** adding, removing or reordering a check, or before trusting one line of the gate's output as a verdict on the corpus.
It is written for the maintainer, initiated in tooling engineering; the theory it enforces is [`operationalizing/`](../operationalizing/README.md)'s.

## What the gate is

One command, `just check`, run inside the Nix devShell, and one exit status.
It is the tools template's recipe: the formatters and linters (ruff for Python, rumdl for Markdown), the two type checkers (basedpyright and ty), the tests, and the licence check (`reuse lint`).
This repository's tests are its documentation checks: `project.just` makes the `test` recipe run `uv run --locked docsys check`.
The same command runs in the opt-in pre-commit hook (`git config core.hooksPath .githooks`) and in CI; the hook enters the devShell first when it is started outside it.
This repository runs [`docsys`](https://github.com/Skl8em/docsys) as an adopter does, installed from the submodule `docsys/` at the commit it pins; [`docsys-commands.md`](docsys-commands.md) is the reference for this command and the others, and [`docsys-configuration.md`](docsys-configuration.md) for every key of [`docsys.yaml`](../docsys.yaml).

The property `docsys check` establishes is a **conjunction**: it is green if and only if no finding is an error.
A failing check does not stop the ones after it, nor a failing tool the next; the reader, a maintainer or an agent fixing a corpus, wants every failure from one run, not one per run.
`just check` does not keep that property across recipes: it stops at the first recipe that fails, so a lint failure hides the documentation checks until it is fixed.
The engine's [runner fiche](https://github.com/Skl8em/docsys/blob/main/docs/runner.md) says how a run is made and what makes it fail.

Red must mean *wrong*, never *unsettled*.
Phase 09 built this in as a rule:

> A linter that flags an open question trains people to ignore it.
> Contested rules warn; settled rules fail.

What the vocabulary still leaves open is a warning and never fails the gate (`frontmatter/open`); a rule the methodology states as a heuristic is a warning too; and the gate's authority rests on that discipline, since one check that failed on an undecided question would spend it.
This repository changes no rule's severity: `docsys.yaml` has no `rules:` section.

## What it checks, and in what order

The engine's checks run first, in the engine's order: links, frontmatter, identifiers, slugs, fixity, the paired-change rule, the phase ledger, the phase state.
The order is a reading order, not a dependency: no check relies on another having run, and one defect is reported once, by the check that owns it.
Which of them run is this repository's choice, made by the sections `docsys.yaml` carries: the register, the paired-change rule and the phases are all configured here, so every check runs.

Their fixtures are the engine's: its conformance suite and its tests run in the engine's own CI and hook, and not in this gate.
A green run here trusts the engine at the commit the submodule pins; a pointer moved to an engine commit whose own checks are red would not turn this gate red.

Then the tools run, in the order `docsys.yaml` lists them under `tools:`, each one's output printed under its name; there is one, **`problem-matcher`**, the fixtures of the editor's problem matchers (*The output contract*, below).

Markdown is not linted by `docsys check` but by the template's `lint` recipe, which runs rumdl, configured by [`.rumdl.toml`](../.rumdl.toml) with its own list of what it skips.
The line-break convention of ADR-021, one sentence per line, is rumdl's MD013 in `sentence-per-line` mode, tested in rumdl's own suite.
rumdl's own link check, MD057, is off (`markdown_rules` in `.copier-answers.yml`): whether a link resolves is `docsys`'s rule, `links/resolve`, which accepts a dead link from a frozen record only with its reason in `links.allow`; with both on, rumdl would fail the links the allowance accepts, and nothing could clear them but an edit to a frozen record.

A check's fixtures run before it, because a green check says nothing if it has stopped detecting anything.

To add a check, ask who needs it.
A check that every project adopting the system needs goes to the engine, with its conformance cases written red first, and is paired there with its account.
A check that only this repository needs is a program in [`tools/`](../tools/), this repository's own checks, with its fixtures listed ahead of it under `tools:`, and an account here.

## What it reads

Every Markdown file under the workspace is a document, tracked by git or not, unless `scope.exclude` in `docsys.yaml` leaves it out, with its reason: the upstream essays of `theorising/`, the pre-refoundation records of `phases/naive-sketch/`, the agent's `.claude/`, raw agent transcripts, the engine's submodule `docsys/`, which is another repository checked by its own CI, and the folders uv and direnv build.
`docsys report` lists the exclusions with their reasons and counts.
Because the gate reads the disk and not git's index, an untracked file is checked like a tracked one, and no separate check for untracked files is needed.

## The environment it enters

The devShell is the tools template's, pinned by `flake.lock`: it provides the interpreter, `uv`, `just`, `rumdl` and the `git` through which the paired-change rule reads the history, and sets `TOOLS_DEVSHELL=1`.
Every recipe refuses to run without it, so the gate never goes green on versions other than the pinned ones.
`uv.lock` pins `docsys`, installed editable from the submodule, its Python dependencies, ruff and the two type checkers, and `--locked` refuses to run on a lockfile that no longer matches `pyproject.toml`.
`docsys` does not pin the tools it runs: it runs what the `PATH` finds, and inside the devShell under `uv run`, `python3` is the virtual environment's.
The pinned versions are part of the contract: rumdl's version decides which lines are findings, and a YAML parser from another environment could read a frontmatter differently.
[`environment.md`](../steering/environment.md) says how to enter the devShell.

The editor lints Markdown as well, through the `rvben.rumdl` extension, which runs the `rumdl` on the PATH (`rumdl.server.path` in `.vscode/settings.json`): inside the devShell that is the gate's binary, so no check compares versions, and outside it the extension fails instead of using another copy.

## The output contract

`just` prints each recipe's commands and the output of what they run; the documentation checks are the `test` recipe's.
`docsys check` prints its error findings, one per line, as `path:line: rule: message — fix: the edit that clears it`; then, under `warnings (N), reported without failing the run:`, its warning findings, the same line indented by two spaces; then each tool's output under `=== name ===`; then one line, `docsys check passed` or `docsys check failed`, with the counts.
A refused `docsys.yaml` stops the run before any check, with one line, `docsys: docsys.yaml: message — fix: …`, and exit `2`.
Every finding names its file, its line, its rule and, after `fix:`, the edit that clears it; the engine's checks build their messages that way, and its conformance suite fails a finding without its fix.
The lines of a tool are the tool's own; this repository's checks follow the same rule, and their fixtures enforce the `fix:` clause.

The editor reads the same output.
VS Code's task `docs: run the gate` ([`.vscode/tasks.json`](../.vscode/tasks.json)) runs `docsys check` alone, not the whole of `just check`, and reads its output through three problem matchers, which put each failure in the Problems pane on the file and line it names, with its rule: an error finding, `path:line: rule: message — fix: …`; a warning finding, the same line indented by two spaces; and a refused `docsys.yaml`, `docsys: docsys.yaml: message`, which names the file only.
So the shape of a line is part of the contract: a failure on a file starts with its path, which holds no whitespace, in one of those forms, and no other line may, a green summary least of all.
`problem-matcher` (`tools/test_problem_matcher.py`) runs the three patterns over lines of each shape, copied from real runs, and over the lines that must stay out of the pane.

## The rule that keeps this shelf true

The paired-change rule ([ADR-039](../phases/refoundation/phase-12-codifying/paired-change-rule.md), refined by [ADR-040](../phases/refoundation/phase-12-codifying/paired-change-where-it-fails.md)) fails a commit that changes the mechanism and touches no file under `writing/`, `structuring/`, `operationalizing/` or `codifying/` and not `steering/ARCHITECTURE.md`.
This fiche is one of the files that satisfies it, which is why a change to the gate lands with an edit here.
How the rule works — the commit as the unit, what needs no account, where it fails rather than warns, the anchor, and what it does not establish — is explained with the engine's check, in [the paired-change fiche](https://github.com/Skl8em/docsys/blob/main/docs/paired-change.md).

What is this repository's is the configuration, `paired_change:` in `docsys.yaml`:

- **The mechanism** is what decides what the gate runs and how: `docsys.yaml`, the recipes in `justfile` and `project.just`, this repository's own checks in `tools/`, the hook in `.githooks/`, the CI workflows in `.github/workflows/`, and the devShell's `flake.nix`.
  `docsys.yaml` includes moving `since`, which accepts a commit and so needs an account like any other change.
  The template's own configuration files (`.rumdl.toml`, `ruff.toml`, `pyrightconfig.json`, `ty.toml`) are not listed: they change with `copier update`, and the template accounts for them.
- **The tests of `tools/`** (`tools/test_`) are exempt: they explain themselves.
- **The submodule pointer `docsys` is not mechanism.**
  The engine's changes are paired with their accounts in the engine's repository; listed here, every pointer commit would need an account of its own in the same commit.
- **The anchor, `since`**, is the last commit of `ph14-adoption` before the switch to `docsys check` was merged into it: the commits before it answered to older mechanism lists, `scripts/` and `schema/`, then the template's gate, and the current list would fail some of them; every commit of the switch, merged after it, pairs under the current list.
- **The rule fails on `main` and `develop`**, and on a detached checkout, which is how CI sees a pull request; anywhere else it warns, so work in progress is not blocked.
  CI fetches the full history, since an anchor it cannot reach is an error.
- **The phase ledger is kept out of `docsys.yaml`**: it lives in `steering/phases.yaml`, `phases.ledger` points at it, and a phase transition is a ruling the roadmap explains, not a change to the tooling.
- **The hook is opt-in**, so a clone that has not opted in meets a violation only in CI, after the commit exists.

## Where the project is: the ledger and the phase-state check

The current phase is declared once, in the ledger [`steering/phases.yaml`](../steering/phases.yaml): an ordered list of phases, each `done`, `current` or `planned`, the planned ones unnumbered (ADR-038).
It is the project's state, kept with steering; `phases:` in `docsys.yaml` only says where it is and how to read every other place that speaks of the current phase.
The phase-ledger check verifies the ledger's own rules, and the phase-state check every other place against it; what each rule verifies, and why, is explained with the engine's checks, in [the phase-ledger and phase-state fiche](https://github.com/Skl8em/docsys/blob/main/docs/phase-state.md).

What is this repository's is where those places are: the phase folders under `phases/<era>/`, the phase rows of the [roadmap](../steering/roadmap.md) and of the [phases index](../phases/README.md) with their markers (`done`, `in progress`, `unnumbered`; the text after a ` — ` is free), the status line of the root `README.md`, and the `phase:` fields.
The root `README.md` is also the root document, the one that carries the tree's `axis` and `dominant-community`.

What the gate does not check yet: that a closed phase's README says `done` and its records are sealed.
That rule, as planned, conflicts with ADR-031's choice to leave the naive-sketch era unsealed and rests on a `status` vocabulary nobody has ruled, so it was handed to the life-cycle phase ([roadmap](../steering/roadmap.md); open point 12 in the [Phase 12 plan](../phases/refoundation/phase-12-codifying/plan.md#open-points-and-when-each-is-settled)).

Starting a phase is one edit to the ledger, and the gate then names every place still describing the old one.

## What the gate does not establish

- **That the documents are good.**
  It checks structure — frontmatter, links, identifiers, fixity seals, one-sentence-per-line — not whether a document's force is the right one, or its claims true.
- **That a fix is correct**, only that one is stated.
- **What lies outside the scope.**
  An excluded document is not checked at all; `.claude/`, the agent's own configuration and skills, is not documentation, and the contributing rules a skill applies are written in [`CONTRIBUTING.md`](../steering/CONTRIBUTING.md), which the gate does check.
- **That the engine still detects what it claims to.**
  Its fixtures run in its own repository, not here.
- **That the checks cover what matters.**
  The gate can only be as broad as its checks; a whole class of failure with no check is invisible to it.
  The paired-change rule exists because one such class, the tooling changing unexplained, went unseen twice.
- **That an account of the tooling is true.**
  The paired-change rule establishes that a change to the mechanism came with an edit to a file that explains it, not that the edit says what the code now does.
- **That a place which agrees with the ledger is true.**
  The phase-state check verifies that the roadmap, the index and the status line name the right phase, not that what they say of it is right.
- **That VS Code shows what the gate prints.**
  `problem-matcher` tests the patterns with Python's `re`, which reads them as JavaScript does only because they use nothing the two read differently; VS Code's own reading of them is not tested.
- **Fixity for every frozen record.**
  Frozen records that predate the seal carry none, and the rule that reports them, `hashes/unsealed`, is off by default.
