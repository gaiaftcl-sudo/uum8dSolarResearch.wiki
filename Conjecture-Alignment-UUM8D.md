# Conjecture Alignment with UUM-8D — architectural map

**Status: PUBLIC — 2026-08-27**  
**Program:** [The lattice holds](The-Lattice-Holds) · [Shear Studies](Shear-Studies-Index) · [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) · [Peer-review bundle](Peer-Review-Conjecture-Bundle) · [Math Court](Affine-Math-Court-Glama) · [Quantum inventory](Quantum-Algorithms-Inventory)

Three conjectures — volume (Ehrhart), probability (quantum parallel repetition) and rigidity (Connes) — are stated on the Eisenstein whole-integer lattice. Each court row below names the law that computes its answer for a presented instance.

Live MCP: `https://affine.earth/language-invariant/mcp` · Registry: `earth.affine/math-court`  
Caller: `bash clients/math-court-mcp/prove-live-court.sh`  
Law: `LatticeRender/Sources/LatticeRender/QCCourtLaw.swift` + `QMACourtLaw.swift`

**Live `tools/list` read 49**, measured 2026-09-02 per-cell against all nine A records with SNI pinned (it read 48 on 2026-08-29 and 23 on 2026-08-27). QC-001…019, QC-021, the two projection tools and generic `expose` are all **LIVE on the apex**. The fixture replay of 2026-09-02 (`bash clients/math-court-mcp/prove-live-court.sh`; `clients/math-court-mcp/evidence/VERDICT-20260902T105931Z.json`, 8,240 B, sha256 `50cf8f15a48a359f75914d6a194f5599fa0be02404d0f9f00589960eda0a16e4`) answered 40 WIN of 41 rows, the single MISS being the fixture count 48 that this page and the fixture file now carry as 49; the re-run the same day (`VERDICT-20260902T203608Z.json`, 8,239 B, sha256 `5aae1fef35f1a5c7cb36ca9a50a8ecedadde070a7e66c6dc56a8a93481f4863e`) answered 41 of 41. Those 41 rows are `tools/list`, every `verify_*` and `expose` call below, `lattice_op`, the three `math_court` conjecture domains and the four QMA studies. The 49th tool is `execute_artifact_crucible`, the Coding Court — see [Affine Coding Court](Affine-Coding-Court-Architecture): `kind` selects the law (`affine_key`, `jordan`, `lattice`, `qc_*`, `qma_*`). The act is strobe → emit → seal. Local proof: `swift test --package-path LatticeRender --filter ExposeLaw`.

CORRECTED 2026-10-07 — this paragraph said every `verify_*`, `project_*` and `expose` call below was replayed on 2026-09-02, and it carried three forecast tool counts. Measured from the row ids of both 2026-09-02 VERDICT files: neither `project_shor_twin` nor `project_affine_key` was in either replay. No instrument produced the forecast counts, and they are removed.

---

## Court-exposed algorithms (how researchers call them)

`expose` strobes the instance, emits period/Jordan/energy, seals. Named tools replay that seal. Unknown grounds are not searched. Decimal strings only. VQE the *optimizer* and QAOA the *pulse schedule* are not tools.

| QC | Algorithm | MCP tool | `math_court` domain | Fixture | Law that computes the answer |
|---|---|---|---|---|---|
| 11 | Ehrhart | `math_court` | `geometry` | `polytope_id=unit_square` `dilation=12` | `EhrhartLatticePolytope` counts · local print `gaiaftcl prove conjecture-workload` |
| 12 | Parallel repetition | `math_court` | `chance` | `rounds=8` | `QuantumParallelRepetitionEngine` · same print |
| 13 | Connes rigidity | `math_court` | `algebra` | `word=Z2_a2b` | `ConnesRigidityEngine` · same print |
| 22 | 2-local / VQE *problem* | `expose` `kind=qma_2local` · replay `execute_2local_hamiltonian` | `qma_2local` · `qc_vqe` | `object=0,1,1,1` `config=0,1` → **−1/1** | `ExposeLaw` · `QMACourtLaw.twoLocal` |
| 23 | Spin-glass / QAOA *problem* | `expose` `kind=qma_spinglass` · replay `route_spin_glass_manifold` | `qma_spinglass` · `qc_qaoa` | triangle spins → **−1** | `ExposeLaw` · `QMACourtLaw.spinGlass` |
| 24 | N-representability | `expose` `kind=qma_nrep` · replay `verify_n_representability` | `qma_nrep` | `rho2=1/2,0/1\|0/1,1/2` `n=2` | `ExposeLaw` · `QMACourtLaw.nRepresentability` |
| 25 | Permanent | `expose` `kind=qma_permanent` · replay `execute_exact_permanent` | `qma_permanent` | all-ones 3×3 → **6** | `ExposeLaw` · `QMACourtLaw.exactPermanent` |
| QC-001 | Shor witness | `verify_shor_witness` | `qc_shor` | N=15 halfPow=4 factor=3 cofactor=5 | `QCCourtLaw.shorWitness` |
| QC-001 | Period | `verify_period` | `qc_period` | a=7 N=15 r=4 proper_divisors=1,2 | `QCCourtLaw.period` |
| QC-001b | **Shor twin — post ONE half, receive the other** | `project_shor_twin` | `qc_shor_twin` | post `N=3233 halfPow=794` → factors **61*53**; post `N=3233 factor=61 cofactor=53` → **a=794** | `QCCourtLaw.shorTwin` — bijection: two gcds forward, CRT back |
| QC-021b | **Affine key — post ONE face, receive the other** | `project_affine_key` | `qc_affine_key` | post `A=65537` → **Q=0423314d19…** (full Q pinned in `AffineExposeHonestyTests.swift`); post `q_hex` alone → **CHI_EXHAUSTED** (pinned in `AffineKeyProjectionTests.swift`) | `QCCourtLaw.affineKeyProject` — `A·G` is total; `Q→A` is the discrete log |
| QC-002 | Grover | `verify_grover` | `qc_grover` | oracle=0001 marked=3 | `QCCourtLaw.grover` |
| QC-003 | QFT phases | `verify_qft_phases` | `qc_qft` | n=4 k=1 phases=0/4,1/4,2/4,3/4 | `QCCourtLaw.qftPhases` |
| QC-004 | QPE | `verify_qpe_phase` | `qc_qpe` | m=2 k=1 phase=1/4 | `QCCourtLaw.qpePhase` |
| QC-005 | HHL | `verify_hhl` | `qc_hhl` | I₂ x = b | `QCCourtLaw.hhl` |
| QC-006 | Deutsch–Jozsa | `verify_deutsch_jozsa` | `qc_dj` | table=00 class=constant | `QCCourtLaw.deutschJozsa` |
| QC-007 | Bernstein–Vazirani | `verify_bernstein_vazirani` | `qc_bv` | hidden=101 | `QCCourtLaw.bernsteinVazirani` |
| QC-008 | Simon | `verify_simon` | `qc_simon` | mask=11 x=00 y=11 | `QCCourtLaw.simon` |
| QC-009 | Amp. amp. | `verify_amplitude_amplification` | `qc_ampamp` | oracle=0001 iterations=1 | `QCCourtLaw.ampAmp` |
| QC-010 | Amp. est. | `verify_amplitude_estimation` | `qc_ampest` | N=4 M=1 fraction=1/4 | `QCCourtLaw.ampEst` |
| QC-011 | Kickback | `verify_phase_kickback` | `qc_kickback` | m=1 k=1 phase=1/2 | `QCCourtLaw.phaseKickback` |
| QC-012 | Walk C2 | `verify_quantum_walk` | `qc_walk` | steps=2 start=0 end=0 | `QCCourtLaw.quantumWalk` |
| QC-013 | VQE energy | `verify_vqe_energy` | `qc_vqe` | `constraints=0,1,1,1` `config=0,1` | `QCCourtLaw.vqeEnergy` → `QMACourtLaw.twoLocal` |
| QC-014 | QAOA energy | `verify_qaoa_energy` | `qc_qaoa` | `edges=0,1,1;1,2,1;2,0,1` `spins=1,-1,1` | `QCCourtLaw.qaoaEnergy` → `QMACourtLaw.spinGlass` |
| QC-015 | Counting | `verify_quantum_counting` | `qc_count` | oracle=0001 count=1 | `QCCourtLaw.quantumCounting` |
| QC-016 | Teleport | `verify_teleport` | `qc_teleport` | alice=01 corrections=00 bob=01 | `QCCourtLaw.teleport` |
| QC-017 | Superdense | `verify_superdense` | `qc_superdense` | bits=11 decoded=11 | `QCCourtLaw.superdense` |
| QC-018 | Bell | `verify_bell_measurement` | `qc_bell` | ab=00 class=00 | `QCCourtLaw.bellMeasurement` |
| QC-019 | Topological word | `verify_topological_word` | `qc_topo` | word=Z2_a2b q=0 r=1 | `QCCourtLaw.topologicalWord` (Study 13 coordinates) |
| QC-021 | Presented (k, Q) | `verify_presented_pair` | `qc_pair` | k=1 q_hex=0279be66…f81798 (secp256k1 G) | `QCCourtLaw.presentedPair` — textbook fixture only, not the Patoshi path |
| Jordan | Jordan bond J_Z | `verify_jordan_bond` | — | `A=1,1,1,1,1,1,1,1\|1` `B=1,1,1,1,1,1,1,1\|1` `K=3,-2,5,1,7,1,4,2\|1` → `AFFINE_JZ_SHEAR_ZERO` | `JordanBondLaw.verify` |
| Jordan | Lattice operation | `lattice_op` | — | empty `op` → the op list, `AFFINE_MATH_LATTICE_OP` | `JordanBondLaw.apply` — same law as `verify_jordan_bond`, one operation at a time |
| expose | Affine key / any catalog kind | `expose` | `affine_key` | `kind=affine_key` `object=04…` (G uncompressed) | `ExposeLaw` → `AffineExposeLaw` strobe → emit → seal — NO k |

```bash
bash clients/math-court-mcp/prove-live-court.sh
swift test --package-path LatticeRender --filter QCCourtLaw
```

`AffineMathCourt.swift` dispatches each QC tool (`verify_*` from QC-001 to QC-021, and both `project_*` tools) to the `QCCourtLaw` function in the last column, and `CapabilityRegistry.swift` names `JordanBondLaw.verify` and `JordanBondLaw.apply` as the primitives of the two Jordan tools. The Lean files under `proof/lean/FirstRoars/` are separate textbook instances with their own QC numbering, beside the court. Each one's own header sits beside its tool in [Quantum inventory](Quantum-Algorithms-Inventory).

CORRECTED 2026-10-07 — the last column named Lean files as the seal of each court row. Measured from each file's own header and theorems at HEAD `845c3dde2`: `BosonSampling2.lean` (cited for counting) is headed QC-015 Boson Sampling; `CTQW2.lean` (walk) is headed QC-013 Continuous-Time Quantum Walk; `QSVT2.lean` (kickback) is headed QC-011 QSVT; `QFTN4.lean` proves QFT₄ on |0⟩ and |1⟩, while `QCCourtLaw.qftPhases` reads n = 2, 4 and 8; `DeutschJozsa2.lean` is a 1-bit witness, while `QCCourtLaw.deutschJozsa` reads 2- and 4-entry tables; no tracked `.lean` file names teleport or superdense. The column now names the law the court runs. The QC-021b row said a posted `q_hex` alone answers NOT_KNOWN; `QCCourtLaw.affineKeyProject` answers `CHI_EXHAUSTED`. The `verify_jordan_bond` and `lattice_op` rows were added because two studies cite this page for those tools.

---

## Summary

| Conjecture | Law (the court domain's own `law` field) | Study | Printed by |
|---|---|---|---|
| **Ehrhart Volume** | `h_P(t)=\|tP intersect Z^d\|; vol = Delta^d h(0)/d!` | [Study 11](Study-11-Ehrhart-Volume-Results) | `gaiaftcl prove conjecture-workload` · `math_court` domain `geometry` |
| **Quantum Parallel Repetition** | `W_n = (3/4)^n in Q` | [Study 12](Study-12-Quantum-Parallel-Repetition-Results) | same · domain `chance` |
| **Connes Rigidity** | `L(w)=(q,r) in Z^2` | [Study 13](Study-13-Connes-Rigidity-Results) | same · domain `algebra` |

The verdict for each corpus row is what `gaiaftcl prove conjecture-workload` prints at the commit you run.

CORRECTED 2026-10-07 — this table carried a typed WIN tally for each study, a fit grade for each conjecture, and a row for a conjecture that no court domain computes. The tallies are now read from the prover's own print, and the grades and that row are removed. Measured: `git grep -i 'zeta\|riemann'` over `AffineMathCourt.swift`, `LatticeDomainIntegration.swift`, `CapabilityRegistry.swift`, `LatticeRender/Sources` and `mcp-tools.json` returns nothing at HEAD `845c3dde2`.

---

## 1. Ehrhart Volume Conjecture — Study 11

**What the law computes:** volume is the leading coefficient of an integer count polynomial. Each count \(h_P(t)\) is the exact number of lattice points in the dilated polytope \(tP\).

**Results:** [Study 11 Results](Study-11-Ehrhart-Volume-Results)

---

## 2. Quantum Parallel Repetition — Study 12

**What the law computes:** the classical CHSH ceiling \(3/4\) multiplies as \((3/4)^n\), an exact rational. Each round advances a vQbit by one discrete swap and multiplies the carried fraction by \(3/4\).

**Results:** [Study 12 Results](Study-12-Quantum-Parallel-Repetition-Results)

---

## 3. Connes Rigidity Conjecture — Study 13

**What the law computes:** group words that are the same element after relators share an Eisenstein linking coordinate \((q,r)\).

**Results:** [Study 13 Results](Study-13-Connes-Rigidity-Results)

---

## Peer review

Sanitized geometries, schemas, scrubbed stream archives, and the SHA256d lock live at [Peer-Review Conjecture Bundle](Peer-Review-Conjecture-Bundle). Execution-cell source, KVM routing, and SIMD kernels are not in that tree.
