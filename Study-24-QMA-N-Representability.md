# Study 24 — A molecule is consistent, or it fails

**Status: LIVE ON GLAMA — fixture locked 2026-08-26**  
**Program:** [Shear Studies Index](Shear-Studies-Index) · [Math Court on Glama](Affine-Math-Court-Glama)

The study is **strobe → emit → seal**. Call `expose` at `https://affine.earth/language-invariant/mcp`  
`kind=qma_nrep` `object=1/2,0/1|0/1,1/2` `n=2` · sealed **WIN**  
Named replay: `verify_n_representability` · `math_court` domain `qma_nrep`  
Live `expose` answers on all nine cells: measured 2026-10-07, one cell at a time, `expose` with this study's `kind` returned verdict WIN, act `seal`, and the same `structuredContent` bytes on 9 of 9. The court source as corrected 2026-10-07 refuses an `expose` call that omits a field of the instance (`REFUSED_NO_INSTANCE`) instead of filling it from the fixture; live after the next cell roll. Local: `swift test --package-path LatticeRender --filter ExposeLaw`  
Caller: `bash clients/math-court-mcp/prove-live-court.sh`.

---

N-representability is the QMA-complete problem behind quantum chemistry: given a local 2-particle density matrix, does it belong to a real N-particle state? This court reads one presented 2×2 rational 2-RDM and a particle count, and decides trace, symmetry and positivity exactly.

Affine.Earth maps the 2-RDM as a rational matrix. Trace, symmetry, and positivity are cross-multiplies. Either the local patches intersect on the 8-manifold or the intersection is void. There is no “almost positive.”

**The public example locked it.** The Glama client posted `rho2=1/2,0/1|0/1,1/2` with `n=2`. The cells returned **WIN**. The matrix `3/2,0/1|0/1,-1/2` with `n=2` returns **MISS**, detail `det_negative`, energy −3/4. Same lock through `math_court` domain `qma_nrep`.

Consistency of a presented 2-RDM is decided on affine.earth by exact rational cross-multiplies; a float token on the wire is refused.

## Frozen law

| Symbol | Rule |
|---|---|
| Trace | `a11+a22 = N(N−1)/2` exact |
| Symmetric | `a12 = a21` by cross-multiply |
| Positive | `a11 ≥ 0` and `det ≥ 0` |
| WIN | all three hold |
| MISS | any one fails |
| REFUSED | IEEE token on the wire |
