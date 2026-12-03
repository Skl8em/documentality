---
title: "Development environment — the reproducible tooling shell"
force: instruct
verb: walk-through
intention: state
view: synchronic
provenance: { type: function, id: steering }
constitutive: no
audience: [contributor]
reader: H+M
status: draft
---

The project's tooling (the markdown linter, Node, Python, `uv`) is **pinned per project** in a Nix `devShell`, not installed globally.
This gives every contributor — and CI — the same bit-for-bit toolchain, so a check that passes locally passes everywhere.
Follow this to get the environment; the reasoning is in the Phase-09 [`plan.md`](../phases/refoundation/phase-09-tooling/plan.md) §Part 0.

## Prerequisites

- **Nix** with flakes enabled (`experimental-features = nix-command flakes`).
- Nothing else: the shell provides `rumdl`, `python3` with `pyyaml`, and `uv`.
  Run everything below inside it; a tool of the same name installed elsewhere on the machine is not the pinned one.

## Enter the shell

```sh
nix develop
```

This drops you into a shell with the pinned tools on `PATH`.
The exact versions are frozen in [`../flake.lock`](../flake.lock); the same lock is used in CI.

If you use **direnv** (with `nix-direnv`), the committed [`../.envrc`](../.envrc) enters the shell automatically on `cd`; run `direnv allow` once.

## Run the checks

```sh
python3 scripts/check.py     # the full gate: frontmatter + ULID + links
```

Our own validators under [`../scripts/`](../scripts/) are Python, and every one that reads frontmatter parses it as real YAML with `pyyaml`, pinned in the shell next to its interpreter.
`rumdl` needs the shell too, because its version decides which lines are findings.
`check.py` never runs from a stray global copy: started outside the shell, it re-runs itself under `nix develop`, and without nix it fails rather than run on other versions.

In VS Code, the task `docs: run the gate` (*Terminal › Run Task*) runs the same command and puts each failure in the Problems pane, on the file and line it names.

## Enable the pre-commit hook (optional)

To run the gate automatically before each commit, point git at the committed hooks directory once:

```sh
git config core.hooksPath .githooks
```

The [`../.githooks/pre-commit`](../.githooks/pre-commit) hook then runs `scripts/check.py` and blocks a commit that fails the gate.

## Work on the engine, `docsys/`

The engine is its own Python project, a git submodule.
The flake pins `uv` and the interpreter; the engine's own `uv.lock` pins its Python packages, basedpyright and ruff among them.
Inside the shell, `uv` builds every `.venv` on the flake's interpreter and downloads none (`UV_PYTHON`, `UV_PYTHON_DOWNLOADS=never`, set by the shell).

```sh
nix develop
git submodule update --init
uv sync --locked                    # this repository's .venv: docsys installed editable
cd docsys
uv sync --locked                    # the engine and its tools, in docsys/.venv
uv run pytest                       # its tests, which also run basedpyright and ruff
```

`--locked` fails rather than rewrite a `uv.lock` that no longer matches its `pyproject.toml`; a change of dependencies is locked deliberately, with `uv lock`, inside the shell.
A `.venv` points at the flake's interpreter by its Nix store path: after `nix flake update`, or a garbage collection that removed that path, run the two `uv sync` again.

In VS Code, open [`../documentation-system.code-workspace`](../documentation-system.code-workspace) rather than the folder, and install the extensions it recommends, basedpyright and Ruff.
Each folder of the workspace names its interpreter, the `.venv` above, so the editor needs no global Python.
The `docsys` folder runs the copies of basedpyright and ruff in `docsys/.venv`, with the engine's `pyproject.toml`, so the editor reports what `uv run pytest` reports.
basedpyright turns Pylance's own checking off.

## Lint Markdown in the editor

The `rvben.rumdl` extension reads `.rumdl.toml`, as the gate does, and runs the `rumdl` on the PATH (`rumdl.server.path` is `rumdl` in `.vscode/settings.json`).
Inside the devShell, for instance through direnv, that is the binary the gate runs; outside it the extension fails visibly instead of running another version.

## Update the toolchain

Bumping a tool is a deliberate, reviewed act — not a side effect of a global update:

```sh
nix flake update            # bump nixpkgs (and thus the pinned tools)
```

Commit the changed `flake.lock` in its own change, and re-run the checks, especially the markdown lint: a new `rumdl` can change which lines are findings.

## Why pinned per project (not home-manager)

Because the linter's version decides which lines are findings — rumdl's sentence rule gave 24 wrong verdicts on the tools template's 41-case fixture in 0.1.94 and 5 in 0.3.x — the binary version is part of the gate's behaviour.
Freezing `rumdl` in this repo's `flake.lock` keeps that behaviour stable and decoupled from unrelated environment updates.
A project with only default linting would not need this — pin when the exact version is part of the behaviour you want to freeze.
