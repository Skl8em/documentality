---
title: "Decision — the engine stays in Python, designed so that it can be ported; the Rust question reopens on three stated triggers"
id: 01M90KJQ3SPVNQFSMN2P343766
slug: engine-language
force: decide
intention: suasive
view: diachronic
provenance: { type: project, id: phase-14-adoption }
constitutive: yes
concerns: [codifying, steering]
distance: initiated
audience: [contributor, decider]
reader: H+M
status: accepted
retention: permanent
supersedes: null
superseded-by: null
hash: sha256:badfd5ca079465dbff3ababd98ef0a2325a95275e757ccb6d9ef815cc92d43ef
---

## Status

accepted — 2026-12-04, by the project owner, on the [review of the engine's speed](../../../steering/external-review/engine-performance.md).
It clears the [ADR-032](../../refoundation/phase-10-schema/adr-tiering.md) test: it binds how every later change to the engine is designed, and it names the conditions on which it is reopened.

## Context and forces in play *(justify)*

**Speed does not call for Rust today.**
On this repository, 131 documents in scope, `docsys check` takes about 2 s, three quarters of it from three implementation choices rather than from the language: each check loads the corpus again, the YAML parser is the pure-Python one, and the paired-change check starts a `git show` per file it reads.
Fixed in Python, the run is projected at about 0.4 s, against an estimated 0.05–0.15 s for a Rust engine; the review gives the measurements.

**Size might.**
Even fixed, the Python engine costs about 1–2 ms a document, so a corpus of thousands of documents takes seconds a run, where a compiled engine, or one that checks in parallel, would take an order of magnitude less.
No adopter is near that size.

**A port is cheap to defer, and design can make it dear.**
The conformance suite states each rule as data, so any implementation can be held to it; what would make a port expensive is design that leans on Python, not the code's size, about 3,700 lines.
One rule already leans on it: the paired-change check exempts a comment-only change by comparing Python syntax trees with `ast`, an exemption only `.py` files get and a port would need a Python parser to keep.

**The emancipation criterion favours Python for this audience.**
The engine is read and changed by people who write documentation, more of whom read Python than Rust, and a compiled binary wrapped for each ecosystem is the less inspectable of the two strategies [`multi-ecosystem-distribution.md`](../../../imagining/multi-ecosystem-distribution.md) names.

**Two other needs would call for a compiled engine.**
A single binary is the simplest way to reach a project that does not run Python, which Phase 14's [open point 2](open-points.md) leaves outside the era: such a project installs the Python tool beside its own, unpinned by its lockfile.
And checking a document while it is written, in an editor, is paid on every keystroke, where Python's start-up alone, about 0.15 s, is felt; a server that stays loaded avoids the start-up but not the parse.

## Options considered

- **Port to Rust now** — consequence: a faster engine and a single binary, for a rewrite that delays the MVP condition on `weft` for a speed no adopter needs yet.
- **Stay in Python, with no constraint** — consequence: nothing to do now, and design choices that may each make a later port dearer.
- **Stay in Python, designed for a port, with stated triggers** — consequence: the measured fixes made in Python, a few constraints on how the engine grows, and the question reopened on observable conditions.

## Decision

1. **The engine stays in Python**, the reference implementation the conformance suite describes.
2. **It is designed with a port in mind.**
   A change to the engine keeps these true:
   - each rule's behaviour is stated in `conformance/` as documents and expected findings, and what the suite does not state a port is free to do differently;
   - what the engine reads and writes — `docsys.yaml`, the vocabulary, the findings, the exit codes — is in a format any language reads, and no behaviour is defined only by a Python library;
   - the corpus is loaded once — the documents listed, read and parsed by one module — and each check is a function from that corpus, the configuration and the facts read from git to its findings;
   - a rule depends on what the documents, the configuration and git say, not on the host language; the paired-change rule's comment-only exemption, which depends on Python's `ast`, is the known exception, to be restated in neutral terms when the rule is next changed or ported.
3. **The Rust question is reopened when one of these holds**:
   - a project that uses the system has more than 5,000 documents in scope, as `docsys report` counts them;
   - a project that would adopt the system cannot run the Python package, or cannot pin it in its own ecosystem's lockfile, and the project owner rules that it is to be served;
   - work starts on checking documents while they are edited, a language server or a watch mode, where the engine runs on every change.

   Reopened means measured on the case that triggered it and decided by a new record that supersedes this one, not ported by default.

## Entail — what follows

- The fix to the ULID check's reading of excluded documents is made in ws2 before it closes, and the three other fixes the review names once the MVP closes; loading the corpus once, the third point of decision 2, is one of those three ([Closing ws2](ws2-closing.md); [roadmap](../../../steering/roadmap.md), *Parked*).
- The engine's maintainer documentation points at this record, since a session on the engine does not load this repository; the pointer is added with the ws2 fix.
- The first two triggers are known only as far as an adopter says so: nothing measures adopters' corpora or ecosystems, so the project owner watches them, not the gate.
  The third is this project's own decision, and whoever plans that work reopens the question in the same plan.

## Honest limit

**The Rust figures are estimates.**
The review measured the Python engine, not a Rust one.

**The threshold is a judgment.**
5,000 documents is where the extrapolated Python run reaches 5–10 s; the extrapolation assumes every check stays linear in the number of documents, which the review checked by reading the code, not on such a corpus.
