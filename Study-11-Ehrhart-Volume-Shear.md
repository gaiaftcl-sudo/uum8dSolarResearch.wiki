# Study 11 — Ehrhart volume: lattice points and exact volume

**Status: LAW FROZEN — 2026-08-22 · LIVE CLAIM**  
**Program:** [Shear Studies Index](Shear-Studies-Index) · [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) · [Impact study — Studies 11, 12, 13](Impact-Study-Fourier-Phantom)

| Surface | URL / key | Cited vs sealed |
|---|---|---|
| Claim UI | https://affine.earth/language-game/study-11-ehrhart.html | sealed POST |
| IDE | https://affine.earth/language-game/ide.html#ehrhart-volume | file template; no auto-POST |
| Look | https://affine.earth/language-game/#researcher | GET only |
| Affine story | https://affine.earth/language-game/#story/Study-11-Ehrhart-Volume-Shear | this charter |
| Court | `POST /language-invariant/game/geometry/ingest` `polytope_id=unit_square` `dilation=12` | sealed count **169** vol `1/1` · decimal `1.5` → HTTP 400 `REFUSED_FLOAT` |
| Public MCP | `math_court` domain `geometry` at `https://affine.earth/language-invariant/mcp` | live WIN 2026-08-27 · caller `bash clients/math-court-mcp/prove-live-court.sh` · local prover `gaiaftcl prove conjecture-workload` (not an MCP tool) |

Sibling courts on the same membrane: [Study 12](Study-12-Quantum-Parallel-Repetition-Shear) (exact rational repetition rate) · [Study 13](Study-13-Connes-Rigidity-Shear) (integer linking position).

---

## For every reader

1. **Volume is read from a lattice count.** Count integer points in the dilated polytope \(tP\); the leading coefficient of the Ehrhart polynomial \(L_P(t)=|tP\cap\mathbb{Z}^d|\) is the exact rational volume — no floats.
2. **The polynomial is checked against the counts.** The law interpolates \(L_P\) from \(L(0)\ldots L(d)\) by forward differences and requires it to reproduce every counted value up to \(T_{\max}=12\).
3. **Integer throughout.** Integer polytope boundaries, exact facet halfspaces, `Int64` counts and `num/den` volumes — the arithmetic the substrate seals.

Results: [Study 11 Results](Study-11-Ehrhart-Volume-Results) · Corpus: [Study 11 Corpus](Study-11-Ehrhart-Volume-Corpus)

**5 / 5 WIN** — printed by `gaiaftcl prove conjecture-workload`.

CORRECTED 2026-10-07 — this page read "Float adversary 5 / 5 MISS" and graded a float triangulation predictor. That predictor is `float_volume_predict` in `study11_grade.py` at uum8dSolarResearch `d6c7810` (sha256 `8ab0623ec5d0917ff92f2b3d5d603bdc810187637b796039b6d005769a2772da`), a floating-point method: it accumulates the volume in binary64 (`vol = 0.0`, line 89) over every vertex-0 simplex of the vertex list, multiplies by \(t^d\), and rounds. Its outputs are the `float_pred` values of `corpus/study-11/study11_ledger.json` (216, 72, 288, 216, 2304). It sits outside the law, as their method. Its row, its criterion and its tally are removed. Provenance, reconciled 2026-10-08: `corpus/study-11/study11_ledger.PROVENANCE-20261008.md`.

---

## The forcing and the track

| Piece | Instantiation |
|---|---|
| **Forcing** | Integer dilation \(t\in\mathbb{Z}_{\ge 0}\) applied to a lattice polytope \(P\subset\mathbb{Z}^d\) |
| **Clock** | The dilation index \(t\) — the appointment is \(L_P(t)\), not a Riemann sum |
| **Track** | Integer lattice \(\mathbb{Z}^d\); points must land inside exact facet halfspaces |
| **Raw archive** | Vertex lists in [Corpus](Study-11-Ehrhart-Volume-Corpus) — public, deterministic, no floats |
| **Future events** | Any new lattice polytope registered before its counts are examined |

---

## Why Ehrhart is native to UUM-8D

Ehrhart theory asks: *how many integer lattice points live inside a scaled convex polytope?* That question is already the substrate's geometry:

- Polytope facets are **affine halfspace inequalities** with integer coefficients.
- Dilations are **exact integer maps** on vertex coordinates.
- Volume emerges as the **leading coefficient** of \(L_P(t)\) via the \(d\)-fold forward difference \(\Delta^d L(0)/d!\) — a pure integer operation on the count table.

---

## Frozen law (2026-08-22)

The frozen values live in `Study11FrozenThresholds` (`cells/xcode/Sources/InvariantCompiler/Study11EhrhartVolumeShear.swift`): `T_max`, the schema and the marker.

| Symbol | Meaning | Sealed rule |
|---|---|---|
| `L(P,t)` | Lattice points in \(tP\) | Integer bbox enumeration + exact facet halfspaces |
| `vol(P)` | Euclidean volume | \(\Delta^d L(0)/d!\) as exact rational `num/den` |
| `T_max` | Maximum dilation graded | **12** |
| **WIN** | The interpolated polynomial reproduces every counted value, every counted value matches the reference Ehrhart polynomial for \(t=0\ldots T_{\max}\), **and** `vol == vol_charter` | — |

No float crosses the seal path. Volume comparisons are exact `Int64` rationals (`GaiaFTCLCore.Rational`, `num/den`).

---

## What the law prints

| Claim | Result |
|---|---|
| Integer lattice counting reproduces the reference Ehrhart polynomial for \(t=0\ldots 12\) | **5/5 WIN** |
| \(\Delta^d L(0)/d!\) equals the charter volume | **5/5 WIN** |

---

## Read next

- [Study 11 Results](Study-11-Ehrhart-Volume-Results)
- [Peer-review bundle](Peer-Review-Conjecture-Bundle)
- [Study 12 Results](Study-12-Quantum-Parallel-Repetition-Results)
- [Impact study — Studies 11, 12, 13](Impact-Study-Fourier-Phantom)
- Live IDE: https://affine.earth/language-game/ide.html#ehrhart-volume
