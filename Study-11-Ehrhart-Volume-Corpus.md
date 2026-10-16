# Study 11 — Corpus: lattice polytope vertex pins

**Status: CORPUS SEALED — 2026-08-22**  
Charter: [Study 11](Study-11-Ehrhart-Volume-Shear) · Results: [Results](Study-11-Ehrhart-Volume-Results)

---

## Corpus inventory

All vertices are integer tuples in \(\mathbb{Z}^d\). No float coordinates. The law reads the same tables from `EhrhartLatticePolytope.vertices(for:)` in `cells/xcode/Sources/InvariantCompiler/EhrhartLatticeEngine.swift`; the volumes are the charter values the law's volume arm compares against (`EhrhartLatticePolytope.expectedVolume(for:)`).

| ID | dim | Vertices | Charter volume |
|---|---:|---|---|
| `unit_square` | 2 | `(0,0),(1,0),(1,1),(0,1)` | 1 |
| `unit_triangle` | 2 | `(0,0),(1,0),(0,1)` | 1/2 |
| `simplex3` | 3 | `(0,0,0),(1,0,0),(0,1,0),(0,0,1)` | 1/6 |
| `hle_poly_d2` | 2 | `(0,0),(1,0),(0,1),(-1,1)` | 1 |
| `hle_poly_d3` | 3 | `(0,0,0),(1,0,0),(0,1,0),(0,0,1),(-1,0,1),(0,-1,1)` | 2/3 |

The `hle_poly_*` labels name a Humanity's Last Exam polytope family. No URL, byte count or sha256 of that source is recorded in this repository, so the vertex lists above (and in the law file) are the input as it stands.

---

## Re-run

```bash
gaiaftcl prove conjecture-workload
```

The Study 11 block prints, per polytope, `L(12)`, the volume, the Ehrhart polynomial, the forward differences, the ladder \(L(0)\ldots L(12)\) and the three arms, then `shard partition: OK` and `5/5 WIN`.

The 2026-08-22 ledger `corpus/study-11/study11_ledger.json` (2,240 B, sha256 `c8c3b40c9749b20d5922bdbedffb2fe7f0b9b0062dc83c3f8d89019c673a7b67`) is the earlier Python grader's record. It is kept as history and is not the re-run path.

CORRECTED 2026-10-07 — this page named `python3 corpus/study-11/study11_grade.py` as the re-run and `adversary_miss: 5` as its expected summary. That grader computed with floats; the re-run is the Swift prover above, and the summary it prints carries no adversary count.

---

## Gaps (VOID)

| Slot | Reason |
|---|---|
| Dimension \(d \ge 4\) HLE polytope | Prospective registry OPEN |
| Barvinok-style high-dimensional corpus | Charter extension; enumeration suffices for this seal |
| Source document for the `hle_poly_*` family | URL, bytes and sha256 not recorded |
