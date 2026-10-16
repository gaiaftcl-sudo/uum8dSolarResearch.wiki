# Study 12 — Results: quantum parallel repetition as exact rationals

**Status: LOCAL PROVER GRADE — not a published Raz corpus.**  
Charter: [Study 12](Study-12-Quantum-Parallel-Repetition-Shear) · Alignment: [Conjecture map](Conjecture-Alignment-UUM8D) · Bundle: [Peer-review](Peer-Review-Conjecture-Bundle)

This page was **missing from both wiki trees** (git history has no `Study-12-*-Results.md`). The press sidebar and [The lattice holds](The-Lattice-Holds) already linked it. The grade lives in Swift, not in a recovered markdown file.

---

## Where the numbers come from

| Piece | Path |
|---|---|
| Engine | `cells/xcode/Sources/InvariantCompiler/QuantumParallelRepetitionEngine.swift` |
| Unified prove | `ConjectureWorkloadProver.proveLocal()` → `gradeRepetition(rounds: [1, 2, 4, 8])` |
| CLI | `gaiaftcl prove conjecture-workload` |
| Marker | `STUDY12_QPR_PROVEN` |
| Enum charter field | still `"CHARTER_SEALED"` in `Study12FrozenThresholds` |

Public court face: `math_court` domain `chance` (same integration as Study 11 geometry / Study 13 algebra). **No dedicated Glama tool named Shor/Grover/QFT.**

---

## Frozen fixture (what the engine grades)

The per-round CHSH classical value is enumerated exactly over the 16 local deterministic strategy pairs (Alice's output a function of \(x\) alone, Bob's of \(y\) alone) and equals the charter \(3/4\). The `bound` column is the exact product of \(n\) single-round values, \((3/4)^n\); it is a product, not an enumeration of the \(n\)-fold repeated game. The discrete rate is the same product accumulated by `QPRRoundState.advance` (multiply wins×3, trials×4). WIN iff the per-round value equals \(3/4\) **and** the discrete rate is not above the bound.

| \(n\) | Per-round value | Bound \((3/4)^n\) | Discrete rate | Verdict |
|---:|---|---|---|---|
| 1 | `3/4` | `3/4` | `3/4` | **WIN** |
| 2 | `3/4` | `9/16` | `9/16` | **WIN** |
| 4 | `3/4` | `81/256` | `81/256` | **WIN** |
| 8 | `3/4` | `6561/65536` | `6561/65536` | **WIN** |

**4 / 4 WIN** — each row is the line `n=…: WIN per_round=… bound=… discrete=…` printed by `gaiaftcl prove conjecture-workload`.

CORRECTED 2026-10-07 — this table carried a "Float adversary (wired)" column of `751/1000` and the WIN rule required the discrete rate to differ from it. `751/1000` was a constant typed into the engine for every \(n\). The column and that half of the rule are removed.

---

## What this is

**This is:** a wired integer appointment. The discrete rate is an immutable rational string. Two cells that replay the engine get the same four rows.

The engine grades CHSH classical products.

**Tau is stubbed.** `QPRTau.stub` fills 64-byte dummy hashes in place of a live Bitcoin header.

Re-run:

```bash
gaiaftcl prove conjecture-workload
```
