# UUM-8D and IUT — withdrawn

**Status: WITHDRAWN 2026-10-07.** This page carried a verdict on another framework, and that verdict is withdrawn.
**Program link:** [Readers’ guide](Shear-Studies-Readers-Guide) · [White paper](Shear-Studies-White-Paper) · [Shear index](Shear-Studies-Index)

RENAMED 2026-10-14 — this page was titled "UUM-8D and IUT — page withdrawn". It is UUM-8D and IUT — withdrawn; All studies lists it as withdrawn and no sidebar carries it.

CORRECTED 2026-10-08 — from 2026-07-24 this page read "Status: WIN SEALED", had the heading "the verification win: topology runs; paper stalls", and judged Shinichi Mochizuki's Inter-universal Teichmüller theory (IUT) in prose, in a "win table" and in a win card image. No number on it was computed by the substrate's law from bytes with a recorded sha256. It was a judgment of another model, and is withdrawn. The pages that link here have said "verdict withdrawn 2026-10-07" since that date, and this page now says the same. The 2026-07-24 text is still in the repository history (git blob `194f956dd56f79ca6d93ad9312ae467fbd799f5b`). Its claim `UUM8D-IUT-WIN-2026-07-24` is withdrawn and is not graded.

---

## What remains on this page

This is the substrate's own mechanism, described without comparing it to anything:

1. **Embedding.** A state is given coordinates in the measurement geometry M⁸ = S⁴ × C⁴, and a constraint is a boundary in those coordinates, so a machine can test whether a state is inside or outside a sealed region.
2. **Jordan bond.** Two presented lattices are bonded or not bonded. The law is `verify_jordan_bond` (`LatticeRender.JordanBondLaw`): with A, B and K given as `x0,…,x7|z` integer lattices, it returns the J_Z shear as integers, and a shear of zero is `AFFINE_JZ_SHEAR_ZERO`.
3. **Gate.** A state that leaves the sealed constraints is rejected at the gate, and the rejection names the invariant it broke.

> [!IMPORTANT]
> **Torsion ≠ linking number.** Affine torsion \(T^\lambda{}_{\mu\nu}\) is local and continuous. Linking number is global and integer. Do **not** read “Jordan bond” as “torsion”. The runtime invariant is an integer linking / bonded state.

None of this is a result about IUT. The substrate has not checked any IUT statement, and this page claims no such check.

---

## Read next

1. [Readers’ guide](Shear-Studies-Readers-Guide)
2. [White paper](Shear-Studies-White-Paper)

---

**Document control:** Version 1.0 · 2026-07-24 · withdrawn 2026-10-07 · corrected 2026-10-08
