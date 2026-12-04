---
title: "External review — the engine's speed, and whether to port it to Rust (2026-12-04)"
force: propose
verb: argue
intention: suasive
view: diachronic
provenance: { type: function, id: steering }
constitutive: no
concerns: [codifying, steering]
audience: [contributor, decider]
reader: H+M
status: stable
---

An adversarial review of the `docsys` engine and of the Phase 14 plan, taken on 2026-12-04 at commit `8041a46` of this repository.
Its question: is Python the right language for the engine, and would a Rust core, or a different architecture, make it faster?
It was written by an AI session (Claude Opus 5.5) at the project owner's request, from the two repositories and from measurements made in that session.
The rulings the project owner took on it are listed at the end.

## Verdict

A Rust port would not pay for itself now; a change of architecture would.
About three quarters of the engine's run time comes from three implementation choices that any language would inherit.
Once they are fixed in Python, Rust would save about another 0.3 s per run on this repository.
The case for Rust is distribution to ecosystems that do not run Python, not speed, and Phase 14 already puts distribution outside the era (open point 2).
The review also found one defect that is a correctness bug as well as a cost: the ULID check reads every Markdown file the scope excludes, and crashes on one that is not UTF-8.

## How it was measured

- The engine at commit `09f20de` of the `switch` track (`origin/ph14-ws2-tr5-switch` in `Skl8em/docsys`), run on this repository in a worktree of that track, because the engine refuses `ph14-adoption`'s `docsys.yaml`, which is still in the shape `scripts/check.py` reads.
  Every function cited below is the same at `82c5212`, the engine commit `ph14-adoption` points to, and the links below go there.
- 131 documents in scope, 0.7 MB.
- The `tools:` section removed from the configuration, so that only the engine is timed.
- Python 3.14.7, PyYAML 6.0.3 with libyaml available, macOS (Darwin 24.6); wall-clock time by `/usr/bin/time`, three runs each; the breakdown by `cProfile`, and by timing each step on its own.

## Where the time goes

| Step | Time |
| --- | --- |
| `docsys check`, the engine alone, as built | about 2.0 s |
| Python startup and `import docsys`, a fixed cost | about 0.15 s |
| Parsing frontmatter: 657 parses for 131 documents | about 0.6 s |
| The paired-change check: 54 `git show` processes, about 17 ms each | about 1.0 s |
| The engine with each document parsed once and the libyaml parser, same findings | 1.37–1.57 s, of which all checks but paired change: about 250 ms |
| The paired-change check's reads as one `git log` and one `git cat-file --batch` | 1,000 ms → 50 ms |
| `basedpyright`, which runs in the same gate, for comparison | 3.4 s |

With the three fixes the engine is projected at about 0.4 s; each fix was measured alone, the three together were not.
A Rust engine is estimated at 0.05–0.15 s on the same corpus; that is an estimate, not a measurement.

## Findings

### 1. Each check loads the corpus again

Every check lists the documents, reads them and parses their frontmatter on its own: six walks of the tree and 657 parses for 131 documents.
The fix is a corpus loaded once, the documents listed, read and parsed by one module, and checks that are functions of that corpus.
A Rust engine would need this design anyway, so building it in Python makes a later port a translation.

### 2. The YAML parser is PyYAML's pure-Python one

[`StrictLoader`](https://github.com/Skl8em/docsys/blob/82c5212d23e1cd44ed30ad1bf96186deb13662b9/src/docsys/yaml_frontmatter.py) subclasses `yaml.SafeLoader`, although libyaml is installed.
A subclass of `yaml.CSafeLoader` with the same duplicate-key refusal and the same implicit resolvers parses six times faster (950 µs → 152 µs a document), with identical values and line numbers on this corpus.

### 3. The paired-change check starts a process per file read, and reads its whole history on every run

[`_show`](https://github.com/Skl8em/docsys/blob/82c5212d23e1cd44ed30ad1bf96186deb13662b9/src/docsys/checks/paired_change.py) runs `git show` once for each side of each Python file each commit touched since `paired_change.since`.
The cost grows with every commit until someone moves the anchor by hand.
One `git cat-file --batch` process reads all the blobs; and since a commit never changes, its verdict could be cached by its SHA.

### 4. The scope's exclusions are walked and parsed anyway

[`_outside`](https://github.com/Skl8em/docsys/blob/82c5212d23e1cd44ed30ad1bf96186deb13662b9/src/docsys/checks/ulids.py), which lets a reference to an excluded record resolve, calls `excluded()`, which walks the whole tree without the scope and parses the frontmatter of every excluded Markdown file.

- **Cost**: with 3,000 small READMEs in an excluded `node_modules/`, the ULID check goes from about 40 ms to 1,820 ms, forty-five times slower.
  A JavaScript adopter's `node_modules/`, or a Python adopter's `.venv/`, is read on every run.
- **Crash**: a workspace whose excluded `vendor/` holds one Markdown file that is not UTF-8 makes `docsys check` stop with a `UnicodeDecodeError` traceback instead of a finding or exit code 2.
- **A docstring that misstates the code**: `documents.py` says the walk "does not enter a folder the scope leaves out wholly, so a build folder or a virtual environment costs nothing", which holds for `documents()` and not for this path.

The fix: look for excluded records only when a reference is left unresolved, and read what is excluded as data that may be malformed.
Rust would shrink the cost and keep the crash.

### At large scale, the language would matter

Even fixed, the Python engine costs about 1–2 ms a document, so 5,000 documents would take 5–10 s a run, and 10,000 about twice that; a compiled engine, or one that checks documents in parallel, would take an order of magnitude less.
These figures are extrapolated, not measured, and no adopter is near that size.

## The plan and the system

- **The question itself repeats the pattern the [first external review](external-review.md) named in 1f**: tooling phases that pay the previous phase's debt and open the next.
  The last 25 commits of `ph14-adoption` adopt the tools template and its Markdown linter; the `switch` track has waited unmerged since 2026-10-21; ws1, ws3 and ws4 have not started; the era ends on a condition about `weft`.
  No step on that path is slow.
- **Part of the package serves this repository alone**: the ledger and phase-state checks are about 740 of the engine's 3,700 lines, and about 920 lines of its conformance cases, and open point 3 turns them off for adopters.
  Run instead as `tools:` entries of this repository, they would leave the package, and every port of it, about a fifth smaller.
- **One rule is bound to Python**: the paired-change check exempts a comment-only change by comparing Python syntax trees with the `ast` module: only `.py` files get the exemption, and a port would need a Python parser to keep it.
- **What already makes a port safe** is the conformance suite: each rule stated as documents and expected findings in data files, which any implementation can be held to.
  Deferring the language question therefore costs little.
- **On the emancipation criterion**, Python is the more inspectable choice for an audience of people who write documentation, and `imagining/multi-ecosystem-distribution.md` already counts a wrapped binary's opacity against it.

## What this review did not check

- The three fixes together, end to end; and any Rust implementation.
- The libyaml parser on malformed YAML: its error messages and lines may differ from the pure-Python parser's, which the conformance suite would have to settle before the switch.
- Whether PyYAML's wheels bundle libyaml on every platform an adopter uses.
- The state of Rust's YAML crates and Python parsers.

## Rulings taken on it

Project owner, 2026-12-04.

- The engine stays in Python and is designed with a port in mind; the Rust question reopens on the conditions [ADR-045](../../phases/rush-to-mvp/phase-14-adoption/engine-language.md) states.
- The four fixes are scheduled: finding 4 in ws2, before it closes ([Closing ws2](../../phases/rush-to-mvp/phase-14-adoption/ws2-closing.md)); findings 1 to 3 once the MVP closes ([roadmap](../roadmap.md), *Parked*).
- Not ruled: whether the ledger and phase-state checks leave the package.
