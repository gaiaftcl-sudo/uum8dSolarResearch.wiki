# Impact Study — Stellar dynamo: the integer step court

**Status: PUBLIC SYNTHESIS — 2026-08-25 · rewritten 2026-10-07 to report only what the substrate computes**  
**Charter:** [Study 21 — Stellar dynamo](Study-21-Stellar-Dynamo-Shear)  
**Door:** [Integer courts across domains](Death-of-Continuous-Shear) · [Impact study — Studies 11, 12, 13](Impact-Study-Fourier-Phantom) · [Integer courts — long page](Impact-Study-Death-of-Continuous-Shear)

CORRECTED 2026-10-07 — this page was a narrative that called Study 21 a kill shot against the continuum, said floats manufacture phantoms and that MHD codes failed, cited two papers as "the continuum court's own confession", and stated that the stellar field steps discretely on the 8D torus. None of that was computed by the substrate: the Study 21 court reads four integers and computes no stellar quantity. The narrative is removed; git keeps the 2026-08-25 text. What remains is what the court reads and returns, and the cited papers labelled as theirs.

---

## What the Study 21 court computes

The `dynamo` court reads a linking position \(L(w)=(q,r)\in\mathbb{Z}^2\) and a rational step \(n/d\) with \(d>0\). It answers WIN when all four are exact `Int64` values (and equal the cited fixture when a `cited_id` is presented), returns \(n/d\) reduced by \(\gcd\), and lists every check that ran. The fixture's \((q,r)=(0,1)\) is computed by the Study 13 law for the word `Z2_a2b`; its \(1/2\) is a chosen step. It reads no light curve, no field strength and no rotation period.

---

## Cited literature (theirs)

[van Saders, J. L. et al., *Weakened magnetic braking as the origin of anomalously rapid rotation in old field stars*, Nature **529**, 181–184 (2016)](https://doi.org/10.1038/nature16168) — DOI `10.1038/nature16168`, cited 2026-08-25. They report asteroseismic ages and rotation periods for old field stars, and they postulate that effective angular-momentum loss ceases above a critical Rossby number; their fit is \(Ro_{\mathrm{crit}}=216/100\pm 9/100\).

[Metcalfe, T. S., Egeland, R. & van Saders, J., *Stellar Evidence that the Solar Dynamo May Be in Transition*, ApJL **826**, L2 (2016)](https://doi.org/10.3847/2041-8205/826/1/L2) — DOI `10.3847/2041-8205/826/1/L2`, cited 2026-08-25. They write that magnetic braking efficiency is reduced beyond \(Ro\sim 2\), and that the Sun may be in a transitional evolutionary phase.

Those papers are **their** measurements and **their** statements. No Affine court reads, reproduces or grades them. Provenance gap: no fetched bytes or sha256 are recorded for either paper. Two fetches of each DOI landing page on 2026-10-08 returned different bytes (nature.com 364,733 and 364,731 B; iopscience.iop.org 173,686 B both times with two different sha256), so neither landing page can be pinned by digest.

---

## Sibling courts (what each one prints)

| What | Who computes it | Where |
|---|---|---|
| Ehrhart count \(L(12)=169\), volume `1/1` for `unit_square` | **Affine** — Study 11 law, `gaiaftcl prove conjecture-workload` | [`#ehrhart-volume`](https://affine.earth/language-game/ide.html#ehrhart-volume) · [Study 11](Study-11-Ehrhart-Volume-Shear) |
| Discrete rate \((3/4)^n\) · rounds 3 · `27/64` | **Affine** — Study 12 law | [`#qpr`](https://affine.earth/language-game/ide.html#qpr) · [Study 12](Study-12-Quantum-Parallel-Repetition-Shear) |
| Linking \(L(w)=(q,r)\) · word `Z2_a2b` · `(0,1)` | **Affine** — Study 13 law; the \((q,r)\) the dynamo fixture reuses | [`#connes-rigidity`](https://affine.earth/language-game/ide.html#connes-rigidity) · [Study 13](Study-13-Connes-Rigidity-Shear) |
| Traffic vs convective cell `PROVEN_CONTAINED` | **Affine** — Study 09 containment court, a weather shape, not stellar MHD | [`#convective-containment`](https://affine.earth/language-game/ide.html#convective-containment) · [Study 09](Study-09-Global-Convective-Bond) |

Study 09 is LIVE and stays a **containment** court. Do not POST dynamo keys into `weather.convective_containment`.

---

## Play the court

| Surface | URL |
|---|---|
| IDE | https://affine.earth/language-game/ide.html#stellar-dynamo |
| Claim | https://affine.earth/language-game/study-21-dynamo.html |
| Wiki charter | [Study-21-Stellar-Dynamo-Shear](Study-21-Stellar-Dynamo-Shear) |
| Affine story | [open the story on affine.earth](https://affine.earth/language-game/#story/Impact-Study-Stellar-Dynamo-Kill-Shot) |
| GitHub | [open the wiki page on GitHub](https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki/Impact-Study-Stellar-Dynamo-Kill-Shot) |

**WIN fixture** (Study 13 linking + chosen half-step, not a star B):

```json
{"source":"researcher","role":"researcher","q":0,"r":1,"n":1,"d":2,"cited_id":"z2-a2b-half-step"}
```

**REFUSED_FLOAT** (a decimal value on the wire):

```json
{"source":"researcher","role":"researcher","k":0.15}
```

Empty `source` → HTTP 400 `REFUSED_UNATTRIBUTED`. File-only HTML is not the court. **LIVE CLAIM** measured 2026-08-25: apex POST HTTP 200 WIN `STUDY21_DYNAMO_INTEGER_STEP` linking `(0,1)` spin `1/2`. `k=0.15` → HTTP 400 `REFUSED_FLOAT`.

---

## What this page does

- Grades the integer linking and the rational spin step
- Keeps Study 09 convective containment on its own court and OPEN on 03 / 05 / 08
- Links [Discoveries by user](Discoveries-By-User) · [How the IDE hologram works](How-the-IDE-Hologram-Works) · [Low-friction user flows](Low-Friction-User-Flows)

**Zero float on the court example.** Winning integers: linking `(0,1)`, spin `1/2`.
