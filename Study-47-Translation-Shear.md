# Study 47 — Translation shear: the meaning that survives a language, and the meaning that does not

*Read this page in your own language with the strip at the top of the home. What you are watching is
not a translation in the usual sense. The meaning is held as one sealed invariant in the discrete
lattice; each language is a chart over that same invariant; switching languages is a change of
coordinates, computed in exact integers. Nothing is re-guessed on the way across.*

**Status: CHARTER — the instrument is scaffolded and typechecks; the measurement has not run.** The
mined material is present (13,096,954 sealed integer bonds, mined from public model weights and
their compiled intermediate form). What remains is deriving each language's chart from those bonds.
Until a chart exists for a language pair, the court **refuses** that pair — it never guesses.

---

## The claim under grading

Mainstream machine translation treats a sentence as a cloud of floating-point vectors and *samples*
a target string with a temperature. The output drifts: run it twice, or on two models, and the
meaning moves — a number changes, a negation drops, a "should" softens to a "could". **The subject
under grading here is that instrument, never the languages.**

Affine.Earth's discipline is the opposite. Meaning is an **invariant** in the discrete lattice; a
language is a local chart ψ over that invariant; translating from A to B is the exact transition map
ψ_B⁻¹ ∘ ψ_A on the mined integer weights. Zero float, zero temperature. So the same source must yield
the **byte-identical** target every time, and the round trip must return the invariant exactly — a
shear residual of **0**.

## What we will measure — all integers, all sealed

1. **Drift.** For N sealed source statements, call each generative baseline K times, and round-trip
   A→B→A. Count the statements whose target is **not** byte-identical across the K runs. Through
   the invariant court the count is **0 by construction**, and we prove it rather than assert it.
2. **Token shear.** For every statement carrying an exact token — an integer dose, a negation, a
   modal, a named entity — seal each case where a generative path **changes that token** in the
   target while the source meaning did not. Reported as counts, per model, per token class, with the
   source and both renderings quoted. Research, not a clinical claim.
3. **Round-trip residual.** A→B→A through the court returns the source token multiset exactly
   (residual 0) or the court refuses (REFUSED_SHEAR). Generative round trips accumulate a non-zero
   residual we count exactly.

## What we call, and what we refuse to call

**We call:** generative translation is non-deterministic and shears exact tokens at a rate we can
count; the invariant projection, where a chart exists, is deterministic and preserves the invariant
by construction — and refuses rather than drift where it cannot.

**We refuse to call:** that the projection is "better prose" or "more fluent". Fluency is not
graded here. We grade *drift* and *token preservation* — the two properties a safety-critical
sentence about a dose, a dosage interval or a contraindication actually needs.

**ABSENT:** every language pair whose chart is not yet derived. The court says so; no page fills it
in. On the home today, five languages project through an authored seed while the charts are built;
the other twenty show the English source and say *projection pending*. That honesty is the product.

## Why it matters beyond us

A clinician, a regulator, a family reading a consent form: each of them is handed a translation and
told to trust it. If the instrument that produced it can return two different sentences for one
input, the trust was never earned — it was assumed. An exact projection gives them a sentence they
can **re-derive**, in their own language, and get the same bytes back. That is what "the same on
every machine alive" means when the machine is speaking to a person.

## What must exist first

- **Mined material — present.** 13,096,954 sealed integer bonds in the corpus store, read live
  through the public court.
- **The court — scaffolded.** `AffineTranslateCourt.swift`: the exact transition-map kernel, zero
  float, typechecked under strict concurrency, with an honest per-pair refusal until a chart exists.
- **The derivation — next.** Each language's vocabulary trie and its integer lift into / projection
  out of the invariant lattice, derived from the bonds for the first-wave locales.

## Reproduce (once the charts land)

Run `affine_translate_text` over the sealed statement set, K times each, beside two generative
baselines; seal the drift counts and the shear cases. Every figure an integer. The pulled baseline
outputs are discarded after the counts are taken; only counts and quoted pairs survive.

## Related

- [Study 34 — the observer-invariant verdict](Study-34-Observer-Invariant-Verdict) — why a safety verdict needs an exact law
- [Study 35 — the safety brain that forgets](Study-35-The-Safety-Brain-That-Forgets) — what a floating instrument does across machines
- [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) — the method in one page
