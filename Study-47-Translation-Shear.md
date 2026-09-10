# Study 47 — Translation shear: the meaning that survives a language, and the meaning that does not

**Status: CHARTER. Nothing on this page has been measured yet.** The language strip at the top of the
home carries an authored string table for five languages today — the site chrome only, not the
studies — and shows the English source, marked *projection pending*, for the other nineteen. The exact projection court this page describes
is scaffolded and typechecks; it refuses every language pair until that pair's chart exists. This page
is the design of the measurement, written down before the run so the run cannot move it.

---

## The instrument under grading

A generative translator turns a sentence into floating-point vectors and samples a target string at a
temperature. Because it samples, the same input can return different outputs on different runs or
different models. **The subject under grading is that instrument, never the languages.**

The projection court takes the opposite discipline. Meaning is held as an invariant in the discrete
lattice; a language is a chart ψ over that invariant; translating from A to B is the transition map
ψ_B⁻¹ ∘ ψ_A, computed in integers. No float, no temperature. If the transform preserves the invariant
the target string is emitted; if it does not (shear residual ≠ 0) the court refuses; if a chart is
absent the court refuses; if the source language is not stated the court refuses — it does not guess
a source.

## The measurement, frozen before the run

- **The statement set.** N = 100 source statements, each carrying at least one exact token: an
  integer dose, an interval, a negation, a modal ("must", "must not"), a named entity. The set is
  committed and digest-pinned before any translator is called; no statement is added or removed
  after.
- **Runs.** K = 5 calls per statement per instrument, plus one round trip A→B→A.
- **Drift.** A statement drifts under an instrument when its K target strings are not byte-identical.
  Each target's SHA-256 is kept, so drift is re-checkable from the digests without keeping the text.
- **Token shear.** For each exact token in a statement, a shear event is a target in which that token
  is absent, altered, or negated while the source was not. Counted per instrument, per token class.
- **Round-trip residual.** One definition, used everywhere: the integer count of exact tokens in the
  source that are absent or altered after A→B→A. The court is required to return residual 0 or refuse.

Every reported figure is an integer count. Baseline target texts are not republished; their digests
and the quoted shear pairs are.

## What this study can and cannot call

**If the counts come back as designed,** the study will call: *the generative instruments tested
drift and shear exact tokens at the counted rates; the projection court, on every pair for which a
chart existed, returned residual 0 or refused, and never returned a drifted target.*

**It will not call,** whatever the counts: that the projection is better prose, more fluent, or more
natural — fluency is not graded here; that any translated sentence is fit for a clinical decision —
no page on this wiki grades that; or anything about a language pair whose chart did not exist at run
time — those pairs are recorded as **ABSENT**, refused by the court, and are not estimated.

## What must exist before the run

- **Material.** The cell's corpus feed reports 13,096,954 sealed integer bonds mined from the compiled
  intermediate form of public model weights. That figure is quoted from the feed, not re-counted by
  this study; the run will count what it reads.
- **The court.** `AffineTranslateCourt.swift`: the transition-map kernel in integers, typechecked, with
  a per-pair refusal until a chart exists and a refusal for an unstated source language. It is not yet
  served on the public court; the run cannot start until it is.
- **The charts.** For each first-wave language: a vocabulary trie and the integer lift into, and
  projection out of, the invariant lattice, derived from the bonds. Whether a usable chart can be
  derived from those bonds is itself a result of this work, not a premise of it.
- **The runner.** A `reproduce/` program that takes the pinned statement set, calls each instrument K
  times, keeps digests, and prints every figure this page will carry. It is not written yet; when it
  is, this page gains a Reproduce section and a seal, and its status leaves CHARTER.

## Related

- [Study 34 — the observer-invariant verdict](Study-34-Observer-Invariant-Verdict) — why a safety verdict needs an exact law
- [Study 35 — the safety brain that forgets](Study-35-The-Safety-Brain-That-Forgets) — what a floating instrument does across machines
- [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) — the method in one page
