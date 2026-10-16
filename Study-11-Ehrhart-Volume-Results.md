# Study 11 — Results: Ehrhart volume without floats

## For every reader

1. **Count lattice points** in each dilated polytope \(tP\) using integers only.
2. **Interpolate the Ehrhart polynomial** \(L_P(t)\) from \(L(0)\ldots L(d)\) by forward differences, and check it against every counted value.
3. **Recover volume** as the leading coefficient \(\Delta^d L(0)/d!\) — an exact rational.

Every number on this page is printed by the substrate's own law: `gaiaftcl prove conjecture-workload`, Study 11 block (`EhrhartVolumePipeline.grade` over `EhrhartLatticePolytope.corpus()`). Charter: [Study 11](Study-11-Ehrhart-Volume-Shear) · Corpus: [Corpus](Study-11-Ehrhart-Volume-Corpus)

CORRECTED 2026-10-07 — this page carried a "float pred @12" column (216, 72, 288, 216, 1152), an "Adversary" grade and "5/5 adversary MISS". The ledger below, `corpus/study-11/study11_ledger.json`, records `float_pred` 216, 72, 288, 216, 2304. Its producer, `study11_grade.py` at uum8dSolarResearch `d6c7810` (6,147 B, sha256 `8ab0623ec5d0917ff92f2b3d5d603bdc810187637b796039b6d005769a2772da`), computed them with a floating-point method. `float_volume_predict` (lines 87–104) accumulates `vol = 0.0` in binary64 over every vertex-0 simplex of the vertex list, multiplies by \(t^d\), and rounds. The page's fifth value, 1152, is not that output. It equals the law's volume \(2/3\) times \(12^3\), a product no program in either repository prints. The column, the grade and the tally are removed; the substrate's law prints only the counts and volumes. Provenance, reconciled 2026-10-08: `corpus/study-11/study11_ledger.PROVENANCE-20261008.md`. The `hle_poly_d3` polynomial was typed as \(1+5t+4\binom{t}{2}+4\binom{t}{3}\), which gives 1205 at \(t=12\); the law's forward differences are \([1,5,8,4]\) and give the counted 1469.

---

## Frozen law (2026-08-22)

The frozen values live in `Study11FrozenThresholds` (`cells/xcode/Sources/InvariantCompiler/Study11EhrhartVolumeShear.swift`): `T_max`, the schema and the marker.

| Symbol | Meaning | Sealed value |
|---|---|---|
| `T_max` | Maximum dilation | **12** |
| `L(t)` | Integer points in \(tP\) | Bbox enumeration + exact facet halfspaces, counted point by point |
| `newton` | \(\Delta^k L(0)\), \(k=0\ldots d\) | Exact `Int64`; \(L(t)=\sum_k \Delta^k L(0)\binom{t}{k}\) |
| `vol` | \(\Delta^d L(0)/d!\) | Exact rational `num/den` |
| **WIN** | polynomial arm (the interpolated \(L\) reproduces every counted value) **and** reference arm (every counted value equals the charter polynomial) **and** volume arm (`vol` equals the charter volume) | — |
| Seal | marker `STUDY11_EHRHART_VOLUME_PROVEN` · schema `affine.earth.uum8d.ehrhart.volume.v1` | — |

No float crosses a seal. A value that leaves `Int64` is refused, never wrapped.

---

## Grades — lattice polytope corpus at \(t=12\)

**5 / 5 WIN** (all three arms true on every row)

| Polytope | dim | \(L(12)\) | \(L_P(t)\) | `newton` | Volume | Verdict |
|---|---:|---:|---|---|---|---|
| `unit_square` | 2 | 169 | \(t^2+2t+1\) | `[1,3,2]` | `1/1` | **WIN** |
| `unit_triangle` | 2 | 91 | \(\tfrac12 t^2+\tfrac32 t+1\) | `[1,2,1]` | `1/2` | **WIN** |
| `simplex3` | 3 | 455 | \(\tfrac16 t^3+t^2+\tfrac{11}{6}t+1\) | `[1,3,3,1]` | `1/6` | **WIN** |
| `hle_poly_d2` | 2 | 169 | \(t^2+2t+1\) | `[1,3,2]` | `1/1` | **WIN** |
| `hle_poly_d3` | 3 | 1469 | \(\tfrac23 t^3+2t^2+\tfrac73 t+1\) | `[1,5,8,4]` | `2/3` | **WIN** |

The distributed shard partition of `unit_square` at \(t=12\) (four bbox shards) sums to the whole count: the prover prints `shard partition: OK`.

### Count ladders \(L(0)\ldots L(12)\)

| Polytope | Ladder |
|---|---|
| `unit_square` | 1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169 |
| `unit_triangle` | 1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 66, 78, 91 |
| `simplex3` | 1, 4, 10, 20, 35, 56, 84, 120, 165, 220, 286, 364, 455 |
| `hle_poly_d2` | 1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169 |
| `hle_poly_d3` | 1, 6, 19, 44, 85, 146, 231, 344, 489, 670, 891, 1156, 1469 |

---

## What the law shows

For every corpus polytope the counted \(L(t)\), \(t=0\ldots 12\), is a polynomial of degree \(d\) in \(t\), and its leading coefficient is the polytope's exact volume. The volume is read from integer counts by forward differences; no integral is evaluated.

---

## Records

- Public court face: `math_court` domain `geometry`, `polytope_id=unit_square` `dilation=12` → `lattice_count` 169, `volume` `1/1`, marker `STUDY11_EHRHART_VOLUME_PROVEN`.
- The 2026-08-22 ledger `corpus/study-11/study11_ledger.json` (2,240 B, sha256 `c8c3b40c9749b20d5922bdbedffb2fe7f0b9b0062dc83c3f8d89019c673a7b67`) was written by an earlier Python grader that used float arithmetic. It is kept as history; no number on this page is read from it.

**Status: LAW FROZEN — 5/5 WIN. Re-run: `gaiaftcl prove conjecture-workload`.**
