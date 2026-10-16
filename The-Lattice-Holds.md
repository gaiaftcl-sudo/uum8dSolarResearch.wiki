# The lattice holds — what Studies 11, 12 and 13 print

**Status: PUBLIC — 2026-08-22 · rewritten 2026-10-08 to report only what the substrate computes**  
**Results:** Studies [11](Study-11-Ehrhart-Volume-Results) · [12](Study-12-Quantum-Parallel-Repetition-Results) · [13](Study-13-Connes-Rigidity-Results) · [what the three laws print](Impact-Study-Fourier-Phantom) · [Peer-review bundle](Peer-Review-Conjecture-Bundle)  
**Live courts:** [explore on affine.earth](Affine-Earth-Lattice-Endpoints) — catalog `GET /language-invariant/games`, then one POST per role.

CORRECTED 2026-10-08 — this page was titled "Affine leaves Einstein's broken path" and set three integer laws against continuous mathematics. It said "The float adversary was required to miss. It missed." and scored "11: 5/5 WIN · 5/5 MISS", "12: 4/4 WIN · 4/4 MISS" and "13: 5/5 WIN · 5/5 MISS". It also called other methods "theater", "the same crime at the foundations" and "the adversary", and closed on "The continuum sheared." The MISS columns came from predictors outside the laws: Study 11's from a triangulation predictor, Study 12's from a typed constant `751/1000`, and Study 13's from \(|q|+|r|+1\). The page told readers to reproduce the studies with `python3 corpus/study-11/study11_grade.py`, `study12_grade.py` and `study13_grade.py`, and none of those files is in this repository. It cited a "SHA256d lock" `9921436c…` that no program in this repository prints. All of it is removed. The page now reports the three laws' own print, and it judges no other method or framework.

---

## What the three laws print

Printed by `gaiaftcl prove conjecture-workload` (one block per study; it ends `CALORIE: conjecture-workload 3/3 PASS`).

| Study | Court | What the law prints |
|---|---|---|
| 11 — Ehrhart volume | `math_court` `geometry` | For each of five polytopes, the lattice counts \(L(0..12)\), the polynomial \(L(t)\) and the volume \(\Delta^d L(0)/d!\). `unit_square`: \(L(12)=169\), \(L(t)=t^2+2t+1\), volume `1/1`. `hle_poly_d3`: \(L(12)=1469\), newton `[1,5,8,4]`, volume `2/3`. Each row reports its polynomial, reference and volume arms. |
| 12 — Quantum parallel repetition | `math_court` `chance` | The per-round CHSH classical value `3/4` and the exact discrete rate \((3/4)^n\): `3/4`, `9/16`, `81/256`, `6561/65536` at \(n = 1, 2, 4, 8\). |
| 13 — Connes rigidity | `math_court` `algebra` | Each group word reduced by its relators and walked on the Eisenstein hex: `Z2_a2b` → linking `(0,1)`, class `RIGID_CYCLE`; `S3_abab` → `(2,2)`, `RIGID_BOUNDED`. |

One call per court, on the public membrane:

- `math_court` `geometry` `polytope_id=unit_square` `dilation=12`
- `math_court` `chance` `rounds=3`
- `math_court` `algebra` `word=Z2_a2b`

A decimal on the wire (`dilation` `1.5`) is refused as `REFUSED_FLOAT`.

---

## Exact arithmetic on the courts' path

Rationals are `num/den`; comparison is cross-multiplication; a value that leaves `Int64` in the Study 11 and Study 12 laws is refused, never wrapped. Measured 2026-10-08 on a local court built from the 2026-10-08 tree: the fixture calls `study11-geometry`, `study12-chance` and `study13-algebra` each returned the same bytes on three calls in two court processes, on both the raw JSON-RPC face and the HTTP face (`evidence/observer-independence-local-court-20261008/`).

---

## Reproduce

```bash
gaiaftcl prove conjecture-workload
```

The Results pages above carry the full print for each study.

---

## What this page does

- Reports the numbers the three laws print, and only those.
