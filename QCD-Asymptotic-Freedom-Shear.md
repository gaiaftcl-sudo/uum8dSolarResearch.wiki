# How the studies read QCD — confinement and “freedom” are one appointment

**Status: PUBLIC READING — 2026-08-23**  
**Question:** how particles can be permanently bound and nearly free at the same time.  
**Anchors:** [Impact study](Impact-Study-Death-of-Continuous-Shear) · [11 Ehrhart](Study-11-Ehrhart-Volume-Results) · [12 QPR](Study-12-Quantum-Parallel-Repetition-Results) · [13 Connes](Study-13-Connes-Rigidity-Results) · [07](Study-07-SgrA-Milky-Way-Results) · [10](Study-10-Fermi-Gamma-Shear-Dark-Matter)

**Live court:** `POST https://affine.earth/language-invariant/game/qcd/ingest`, or `math_court` domain `qcd` — [explorer](Affine-Earth-Lattice-Endpoints). The court reads `color_isolated`, `dilation_t` and `q_bin`. It answers WIN when `color_isolated` is `0` and MISS otherwise; `q_bin` and `dilation_t` are returned, not graded.

CORRECTED 2026-10-07 — the line above read “Measured 2026-08-23: `role=phenomenologist` `q_bin=1` `dilation_t=2` → **WIN**”. That call, re-sent on 2026-10-07, returns HTTP 400 `REFUSED_NO_INSTANCE`, detail “this study grades on color_isolated, dilation_t, q_bin; missing color_isolated”, 357 B and the same bytes on all nine cells (one `curl --resolve` per cell), and the same refusal through `math_court` domain `qcd`. The grader has required `color_isolated` since commit `64426af36` (2026-08-31).

CORRECTED 2026-10-07 — on the binary the nine cells run on 2026-10-07, a `color_isolated` outside the Int64 decimals (`x`, `1/2`, `1x`, `99999999999999999999`) is read as `0` and answers WIN, echoed back as `color_isolated` 0 (measured on hel-00); only `1` answered MISS in that probe. The grader in `LatticeDomainIntegration.swift` as corrected on 2026-10-07 reads the three fields exactly and refuses such a value as `REFUSED_NOT_INTEGER`; the rule line above is that grader's rule (`verdict_reads` `[color_isolated]`).

CORRECTED 2026-10-08 — this page quoted and answered "the post" with no URL, bytes or sha256, said "The post is right about that", and stated three times what detector tables record ("no isolated color charge in the raw table", "The detectors never wrote an isolated quark", "The table never wrote a free quark") while no corpus is pinned here. It also set the lattice reading against "the float that lit up" and "a new particle being born in layer 47". Those sentences are removed; the page computes nothing about a detector table.

Gross, Wilczek, and Politzer (1973) described a non-Abelian coupling that weakens toward the ultraviolet. No detector table is pinned on this page (see the last section), so it states nothing about what one holds.

The studies do not recompute \(\beta(g)\). This page relates that published picture to integer laws that Studies 11, 12 and 13 already hold.

---

## The question

> How can particles be permanently confined and nearly free at the same time?

Continuum answer: \(\alpha_s\) **runs**. Gluons carry color and couple to themselves. Large distance → strong. Short distance / high \(Q\) → weak. No contradiction: same force, different scale.

“Strong” and “weak” are sizes. The integer laws below do not grade a size; they count lattice points, words and rationals.

---

## The studies’ answer (one sentence)

**There is one interaction, written as one integer law. Scale is dilation. “Free” is the leading term at small \(t\). “Confined” is the same polynomial when the lower-degree terms become the appointment. Pulling a quark does not free a generator — it lengthens the word until the relators emit a pair.**

In these integer laws no real-valued coupling runs; the sealed object is the count table at resolution \(t\).

---

## Study 11 — scale is dilation, not a real coupling

Ehrhart: one lattice polytope \(P\). Dilate it by the integer \(t\). Count \(h_P(t)=\lvert tP\cap\mathbb{Z}^d\rvert\). Volume is the **leading** coefficient \(\Delta^d h(0)/d!\). Surface and vertices are the **lower** terms.

| QCD language (picture) | Lattice court (Study 11) |
|---|---|
| Short distance / high energy | Small \(t\) — few lattice points; the leading term dominates; the body looks “almost free” of its boundary |
| Long distance / low energy | Large \(t\) — the full polynomial speaks; boundary (confinement) is the appointment |
| \(\alpha_s(Q^2)\) runs in \(\mathbb{R}\) | \(t\in\mathbb{Z}\); the **same** \(h_P\); no second force |

What two cells can seal byte for byte is the count table \(h_P(t)\) at integer \(t\).

**Freedom and confinement are two readings of one polynomial.** That is the “no contradiction,” stated as an integer.

---

## Study 13 — gluons self-couple because the letters do not commute

Photons do not carry the charge they mediate. Gluons do. Continuum language: the algebra is non-Abelian.

Lattice court: a word in generators. Abelian presentation (Study 13 free \(\mathbb{Z}^2\)) **commutes** — net translation only. Non-Abelian / relator-rich presentation **folds** different spellings onto one linking \((q,r)\).

| QCD fact | Linking court |
|---|---|
| No isolated quark | No sealed row writes a lone color generator. The observed objects are **singlets** — words the relators have already identified |
| Pulling one out makes new hadrons | You do not extract \(a\). You **append letters** (you spent energy). The relators complete \(a\bar a\) — a new meson — rather than a free \(a\) |
| Gluon self-interaction | The walk is non-commutative. Photon’s \(U(1)\) is the abelian control; QCD is the relator-rich walk |
| Color singlet | Rigid class: two words that are the same element land on the **same** \((q,r)\) |

`Z2_a2b` and `Z2_aba` already did this on the sealed corpus: different spellings, **one link**, after the relator. That is confinement as identity.

---

## Study 12 — “calculable at high energy” is a rational, not an amplitude

Jets, PDFs, Higgs production are said to be calculable because \(\alpha_s\) is small in the UV. Continuum court: \(\mathbb{C}\) amplitudes, then \(\lvert\alpha\rvert^2\).

Lattice court: a discrete product. CHSH’s ceiling \(3/4\) multiplies as \((3/4)^n\).

High-energy “almost free” = **few rungs** — a short product, a bound two cells can share.  
Low-energy “nonperturbative” = a **longer word** (Study 13) and a **larger \(t\)** (Study 11).

---

## Studies 07 and 10 — the factorization fork

A detector table is pinned when a study opens. In the published picture the observed objects are color singlets — jets and bound states — and the parton is read **after** a factorization / PDF / shower fork, the same class of move as:

- Study 07: the court reads the raw visibility CSV; the lightcurve-normalized table the ring image was built from is a separate file, made after a processing fork.
- Study 10: a line reported from a stack of three clusters, a sum formed before any one region’s table is read on its own.

The question an integer reading would ask of a pinned table is: **which integer bins of \(Q\) (or \(t\)) write free-color rows?** This page has no pinned table and does not answer it.

This page treats \(\alpha_s(Q^2)\) as a published continuum function, not as a sealed object.

---

## A layer as a dilation

The question: as layers transform a representation, which features survive?

Continuum ML: float activations, a feature that “appears at a level.”

Lattice answer: a **layer is a dilation**. What survives is the **invariant** — Jordan bond, linking class, Ehrhart leading coefficient. What becomes visible only at a level is a **lower-degree term** that needed a larger \(t\).

---

## The program already had the word

On this wiki, **confinement** already means: the response lives **inside the track**. Eclipse dent inside the umbra. Explosion energy inside the P-window. Visibility on the Earth-rotation arc.

QCD confinement is the same grammar at color: the charge lives **inside the singlet**. You cannot take it off the track. Spending energy lengthens the word; the track emits another singlet. Asymptotic freedom is the same track read at small \(t\), where the leading term is the useful description.

Freedom is not distance. Freedom is **the UV reading of a law that never let the generator leave**.

---

## What a sealed study would pin

A sealed QCD study, if opened, would pin **integer \(Q\) bins and raw event tables (jets as counts, no isolated color)**, each named by URL, bytes and sha256.

Until that corpus is pinned, this page is the **reading**, not a LAW FROZEN grade on LHC ntuples.

---

**Same interaction. Same polynomial. Scale is \(t\).**
