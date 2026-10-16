# Study 25 — The exact permanent

**Status: LIVE ON GLAMA — fixture locked 2026-08-26**  
**Program:** [Shear Studies Index](Shear-Studies-Index) · [Math Court on Glama](Affine-Math-Court-Glama)

The study is **strobe → emit → seal**. Call `expose` at `https://affine.earth/language-invariant/mcp`  
`kind=qma_permanent` `object=1,1,1|1,1,1|1,1,1` · sealed permanent **6**  
Named replay: `execute_exact_permanent` · `math_court` domain `qma_permanent`  
Live `expose` answers on all nine cells: measured 2026-10-07, one cell at a time, `expose` with this study's `kind` returned verdict WIN, act `seal`, and the same `structuredContent` bytes on 9 of 9. The court source as corrected 2026-10-07 refuses an `expose` call that omits a field of the instance (`REFUSED_NO_INSTANCE`) instead of filling it from the fixture; live after the next cell roll. Local: `swift test --package-path LatticeRender --filter ExposeLaw`  
Caller: `bash clients/math-court-mcp/prove-live-court.sh`.

---

The matrix permanent is a #P-hard sum, and boson sampling is built on it. This court evaluates the permanent of one presented integer matrix of size n≤3.

Affine.Earth evaluates the permanent as integer combinatorics. No float register. The 3×3 all-ones matrix is **6**. The 2×2 `[[2,3],[5,7]]` is **29**; the court prints `energy_num` 29 with verdict MISS and detail `per=29_want_6`, because WIN is bound to the sealed fixture permanent 6. Instances larger than 3×3 are `REFUSED_INSTANCE_BOUND` — the sealed size of this court, not a scan of a larger space.

**The public example locked it.** The Glama client posted `matrix=1,1,1|1,1,1|1,1,1`. The cells returned permanent **6**. Same lock through `math_court` domain `qma_permanent`.

The court prints the exact integer permanent of a presented n≤3 matrix. Anyone on Glama can ask for that printout.

## Frozen law

| Symbol | Rule |
|---|---|
| `n=1` | `a00` |
| `n=2` | `a00 a11 + a01 a10` |
| `n=3` | six permutation products, exact integer |
| `n>3` | refused |
| WIN | the presented matrix's exact permanent equals the sealed fixture permanent `6` |
| MISS | any other well-formed `n≤3` matrix; its exact permanent is printed in `energy_num` |
| Fixture | `1,1,1\|1,1,1\|1,1,1` → `6` |

CORRECTED 2026-10-07 — the WIN row read “a well-formed `n≤3` matrix returns its exact permanent”. Measured with `execute_exact_permanent matrix=2,3|5,7`: `energy_num` 29, verdict MISS, detail `per=29_want_6`, identically on all nine cells; WIN is bound to `QMACourtLaw.fixturePermanent` (`"6"`) since commit `67305e243` (2026-08-30).
