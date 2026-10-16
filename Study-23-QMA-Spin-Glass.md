# Study 23 — The spin-glass energy is an exact integer

**Status: LIVE ON GLAMA — fixture locked 2026-08-26**  
**Program:** [Shear Studies Index](Shear-Studies-Index) · [Math Court on Glama](Affine-Math-Court-Glama)

The study is **strobe → emit → seal**. Call `expose` at `https://affine.earth/language-invariant/mcp`  
`kind=qma_spinglass` `object=0,1,1;1,2,1;2,0,1` `spins=1,-1,1` · sealed energy **−1**  
Named replay: `route_spin_glass_manifold` · `math_court` domain `qma_spinglass`  
Live `expose` answers on all nine cells: measured 2026-10-07, one cell at a time, `expose` with this study's `kind` returned status CALORIE and the same bytes on 9 of 9. The court source as corrected 2026-10-07 refuses an `expose` call that omits a field of the instance (`REFUSED_NO_INSTANCE`) instead of filling it from the fixture; live after the next cell roll. Local: `swift test --package-path LatticeRender --filter ExposeLaw`  
Caller: `bash clients/math-court-mcp/prove-live-court.sh`.

---

Three-dimensional spin glasses and the transverse Ising model are NP-hard / QMA-hard. This court reads posted integer couplings and one presented spin per site, prints that configuration's Ising energy as an exact integer, and grades it by the frozen law below.

Affine.Earth deletes time and temperature from the law. A spin is a discrete ±1 direction on the flat torus. Frustrations are lattice seams. Energy is an exact integer.

**The public example locked it.** The Glama client posted the antiferromagnetic triangle `edges=0,1,1;1,2,1;2,0,1` with `spins=1,-1,1`. The cells returned energy **−1**. All-up `1,1,1` is energy **+3** — the excited class, a MISS. Same lock through `math_court` domain `qma_spinglass`.

To grade a presented spin string, post decimal strings to affine.earth; the court prints the integer energy.

## Frozen law

| Symbol | Rule |
|---|---|
| `E = Σ J_ij s_i s_j` | `s ∈ {+1,−1}`; any other spin is `REFUSED_SPIN_DOMAIN` |
| WIN | the fixture triangle `0,1,1;1,2,1;2,0,1` at energy `−1` |
| MISS | the fixture triangle at any other energy |
| REFUSED_UNSEALED_INSTANCE | any other set of edges; the posted configuration's exact energy is still printed |
| REFUSED | IEEE token on the wire |

CORRECTED 2026-10-07 — on the binary the nine cells run on 2026-10-07, WIN meant “energy `−1`” on any posted edges, and the spin domain was not checked: spins `3,-1,1` on the fixture triangle answered WIN at energy −1 (−3 − 1 + 3), and edges `0,1,5;1,2,-3;2,0,-3` with spins `1,1,1` answered WIN at energy −1 where spins `1,-1,1` on the same edges reach −5, each identically on 9 of 9 cells. The court source as corrected 2026-10-07 (`QMACourtLaw.spinGlass`) answers as the table above states; live after the next cell roll.

All-up `1,1,1` is energy `+3` — MISS, the excited class.
