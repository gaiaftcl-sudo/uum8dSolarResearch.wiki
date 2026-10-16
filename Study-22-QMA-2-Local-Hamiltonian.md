# Study 22 — The ground state is a coordinate

**Status: LIVE ON GLAMA — fixture locked 2026-08-26**  
**Program:** [Shear Studies Index](Shear-Studies-Index) · [Math Court on Glama](Affine-Math-Court-Glama) · [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm)

The study is **strobe → emit → seal**. Call `expose` at `https://affine.earth/language-invariant/mcp`  
`kind=qma_2local` `object=0,1,1,1` `config=0,1` · sealed energy **−1/1**  
Named replay: `execute_2local_hamiltonian` · `math_court` domain `qma_2local`  
Live `expose` answers on all nine cells: measured 2026-10-07, one cell at a time, `expose` with this study's `kind` returned status CALORIE and the same bytes on 9 of 9. The court source as corrected 2026-10-07 refuses an `expose` call that omits a field of the instance (`REFUSED_NO_INSTANCE`) instead of filling it from the fixture; live after the next cell roll. Local: `swift test --package-path LatticeRender --filter ExposeLaw`  
Caller: `bash clients/math-court-mcp/prove-live-court.sh`.

---

The 2-local Hamiltonian is a QMA-complete problem — quantum k-SAT. This court reads posted ZZ terms and one presented configuration, and prints that configuration's energy.

A 2-qubit projector is a **spatial exclusion zone** on the Eisenstein lattice. The presented spin string either sits outside every exclusion or it is blocked. The energy is an exact rational `num/den`.

**The public example locked it.** The Glama client posted `constraints=0,1,1,1` and `config=0,1` as decimal strings. The nine cells returned energy **−1/1** and `AFFINE_QMA_2LOCAL`. Same payload through `math_court` domain `qma_2local`. A JSON float on that wire is refused.

`expose` strobes the instance, emits the exact energy, seals. Named tools replay that seal. Unknown grounds are not searched.

## Frozen law

| Symbol | Rule |
|---|---|
| `z = 1−2s` | computational bit → discrete direction |
| `E = Σ (J_num/J_den) z_i z_j` | exact rational |
| WIN | the fixture instance `0,1,1,1` at energy `−1/1` and no exclusion |
| MISS | aligned config (exclusion) on any instance, or the fixture instance at an energy ≠ sealed ground |
| REFUSED_UNSEALED_INSTANCE | any other instance; the posted configuration's exact energy is still printed |
| REFUSED_SPIN_DOMAIN | a config value outside `{0,1}` |
| REFUSED | IEEE token (`.` or `e`) on the wire |

CORRECTED 2026-10-07 — on the binary the nine cells run on 2026-10-07, WIN meant “the posted configuration's energy is `−1/1` with no exclusion” on any posted instance, and a config value outside `{0,1}` was not refused: `config=0,1,7` with `constraints=0,1,1,1` answered WIN at energy −1/1, identically on 9 of 9 cells. The court source as corrected 2026-10-07 (`QMACourtLaw.twoLocal`) answers as the table above states; live after the next cell roll.

## Falsifiers

| Falsifier | Effect |
|---|---|
| Fixture config energy ≠ −1/1 | Primary MISS |
| Float payload admitted | Court is broken |
