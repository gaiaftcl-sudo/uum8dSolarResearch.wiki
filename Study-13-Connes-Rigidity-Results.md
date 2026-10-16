# Study 13 — Results: Connes rigidity as Eisenstein linking

**Status: LOCAL PROVER GRADE — not Connes's operator-algebra theorem.**  
Charter: [Study 13](Study-13-Connes-Rigidity-Shear) · Alignment: [Conjecture map](Conjecture-Alignment-UUM8D) · Bundle: [Peer-review](Peer-Review-Conjecture-Bundle)

This page was **missing from both wiki trees** (git history has no `Study-13-*-Results.md`). The press sidebar already linked it. The grade lives in Swift.

---

## Where the numbers come from

| Piece | Path |
|---|---|
| Engine | `cells/xcode/Sources/InvariantCompiler/ConnesRigidityEngine.swift` |
| Unified prove | `ConjectureWorkloadProver.proveLocal()` → `ConnesRigidityEngine.gradeCorpus()` |
| CLI | `gaiaftcl prove conjecture-workload` |
| Marker | `STUDY13_CONNES_RIGIDITY_PROVEN` |
| Enum charter field | still `"CHARTER_SEALED"` in `Study13FrozenThresholds` |
| Pass rule in prover | every corpus word WIN |

Public court face: `math_court` domain `algebra`. **Not a Glama tool named Connes / QFT / spectral gap.**

---

## Wired corpus (five words)

WIN iff the relator-reduced word classifies as a rigid class of its presentation (not `NON_RIGID`).

| Label | Presentation | Link \((q,r)\) | Class | Verdict |
|---|---|---|---|---|
| `Z2_a2b` | cyclic \(\mathbb{Z}/2\) | \((0,1)\) | `RIGID_CYCLE` | **WIN** |
| `Z2_aba` | cyclic \(\mathbb{Z}/2\) | \((0,1)\) | `RIGID_CYCLE` | **WIN** |
| `Z2_abAB` | free abelian \(\mathbb{Z}^2\) | \((0,0)\) | `RIGID_COMMUTATIVE` | **WIN** |
| `Z2_ba` | free abelian \(\mathbb{Z}^2\) | \((1,1)\) | `RIGID_TRANSLATION` | **WIN** |
| `S3_abab` | \(S_3\) fragment | \((2,2)\) | `RIGID_BOUNDED` | **WIN** |

**5 / 5 WIN** — each row is the line `<word>: WIN class=… link=(q,r)` printed by `gaiaftcl prove conjecture-workload`. Positions follow `relatorReduced` then `linkingPosition` in the engine.

CORRECTED 2026-10-07 — this table carried an "Adversary" column (+1 on every row) and the WIN rule required that integer to differ from \(|q|+|r|\); the prover passed with 4 of 5 words. The integer was \(|q|+|r|+1\) by construction, so it carried nothing the law computed. The column and that half of the rule are removed, and the prover now requires every corpus word.

---

## What this is

**This is:** five integer walks on the Eisenstein hex. Relators fold words; the sealed object is \((q,r)\).

The charter's published rigid/non-rigid group-pair archive is the next Results corpus.

Re-run:

```bash
gaiaftcl prove conjecture-workload
```
