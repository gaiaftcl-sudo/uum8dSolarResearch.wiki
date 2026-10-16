# Study 21 — Stellar dynamo (integer step court)

**Status: LAW FROZEN + LIVE CLAIM — 2026-08-25 · integer step court, not a Kepler/TESS observation**  
**Impact page:** [Impact study — stellar dynamo](Impact-Study-Stellar-Dynamo-Kill-Shot)  
**Program:** [Language-games study board](Language-Games-Study-Board) · [Integer courts across domains](Death-of-Continuous-Shear) · [Impact study — Studies 11, 12, 13](Impact-Study-Fourier-Phantom)

The `dynamo` court reads four integers — a linking position \(L(w)=(q,r)\in\mathbb{Z}^2\) and a rational step \(n/d\) with \(d>0\) — and answers WIN when they are exact `Int64` values (and, when a `cited_id` is presented, equal to the cited fixture). It reads no light curve and no field strength, and it computes no stellar quantity.

CORRECTED 2026-10-07 — this page called the study a kill shot against the continuum, named gyrochronology and continuous MHD as dead equations, and stated that a middle-aged star's magnetic transition is a deterministic integer step function. No substrate computation produced those statements: the court checks the shape of four integers and nothing stellar. They are removed.

| Surface | URL / key | Grade |
|---|---|---|
| Impact page | [Impact study — stellar dynamo](Impact-Study-Stellar-Dynamo-Kill-Shot) · [affine story](https://affine.earth/language-game/#story/Impact-Study-Stellar-Dynamo-Kill-Shot) | context |
| Claim UI | https://affine.earth/language-game/study-21-dynamo.html | POST `dynamo` ingest |
| IDE | https://affine.earth/language-game/ide.html#stellar-dynamo | integer `q`,`r`,`n`,`d` |
| Look | https://affine.earth/language-game/#researcher | GET only |
| Court | `POST /language-invariant/game/dynamo/ingest` | `(q,r)` + `n/d` · source+role |
| Affine story | https://affine.earth/language-game/#story/Study-21-Stellar-Dynamo-Shear | this charter |
| GitHub | https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki/Study-21-Stellar-Dynamo-Shear | door |

Walk: tap **Z2_a2b (0,1) + 1/2** → WIN; **Refuse example** → `k=0.15` `REFUSED_FLOAT` — [Low-friction user flows](Low-Friction-User-Flows#stellar-dynamo--integer-step).

This study has a court. It is **not OPEN**. OPEN stays 03 / 05 / 08.

**Affine grades the integer link and the rational step.** The court is the live route. Apex POST: HTTP 200 WIN `STUDY21_DYNAMO_INTEGER_STEP` linking `(0,1)` spin `1/2`; `math_court` `dynamo` with the fixture answered the same structuredContent on 27/27 calls across the nine cells (measured 2026-10-07). `k=0.15` → HTTP 400 `REFUSED_FLOAT`.

---

## Cited literature (theirs)

| Paper | DOI | What they publish |
|---|---|---|
| van Saders et al., *Weakened magnetic braking as the origin of anomalously rapid rotation in old field stars*, Nature **529**, 181 (2016) | [10.1038/nature16168](https://doi.org/10.1038/nature16168) | Asteroseismic ages and rotation periods of old field stars; they postulate that angular-momentum loss ceases above \(Ro_{\mathrm{crit}}=216/100\pm 9/100\). |
| Metcalfe, Egeland & van Saders, *Stellar Evidence that the Solar Dynamo May Be in Transition*, ApJL **826**, L2 (2016) | [10.3847/2041-8205/826/1/L2](https://doi.org/10.3847/2041-8205/826/1/L2) | A transition at \(Ro\sim 2\); the Sun may be in a transitional phase. |

Those numbers are **theirs**. They are cited as theirs. Provenance gap: the papers were cited by DOI on 2026-08-25; no fetched bytes or sha256 are recorded. Two fetches of each DOI landing page on 2026-10-08 returned different bytes (nature.com 364,733 and 364,731 B; iopscience.iop.org 173,686 B both times with two different sha256), so neither landing page can be pinned by digest.

---

## What the court reads

\[
L(w)=(q,r)\in\mathbb{Z}^{2},\qquad \text{spin step } \frac{n}{d}\in\mathbb{Q},\ d>0
\]

- **Linking position:** the fixture's \((q,r)=(0,1)\) is computed by the Study 13 law — `ConnesPresentation.cyclicZ2.relatorReduced(a·a·b).linkingPosition()` — the same law the algebra court grades `Z2_a2b` with ([Study 13](Study-13-Connes-Rigidity-Shear)).
- **Rational step:** \(n/d\) is reduced by \(\gcd(|n|, d)\) and returned as `spin_reduced`; the fixture's \(1/2\) is a chosen step, not a measured spin.
- **Checks on WIN:** `q,r,n,d exact Int64` · `d > 0` · `n/d reduced by gcd` · the cited-integer equality when a `cited_id` is presented. The answer's `check` field lists them.

Cross-see [Study 12](Study-12-Quantum-Parallel-Repetition-Shear) for exact rational rates and [Study 11](Study-11-Ehrhart-Volume-Shear) for Ehrhart counts.

---

## Integer keys

| Key | Kind | Rule |
|---|---|---|
| `q` | Int64 | Jordan link first coordinate |
| `r` | Int64 | Jordan link second coordinate |
| `n` | Int64 | rational spin numerator |
| `d` | Int64 | rational spin denominator; must be \(>0\) |
| `cited_id` | optional token | must match the fixture row if presented |
| `source` + `role` | required | empty source → HTTP 400 `REFUSED_UNATTRIBUTED` |

IEEE payload (`k=0.15`, `omega=1.2`, `eta=0.01`) → HTTP 400 `REFUSED_FLOAT`.  
Keys outside the court's reading — `k` / `omega` / `eta` / `rossby` and the rest of `StellarDynamoCourt.mhdKeys` — answer `REFUSED_NO_STD` even as integers.

---

## Cited fixture (not a star B)

| cited_id | Integers | Source |
|---|---|---|
| `z2-a2b-half-step` | \((q,r)=(0,1)\) · \(n/d=1/2\) | [Study 13](Study-13-Connes-Rigidity-Shear) word `Z2_a2b` linking `(0,1)`, computed by the Study 13 law, plus a chosen rational half-step |

No Kepler / TESS \(B\) is invented. Study 09 convective is LIVE and is a **different** court — [Study 09](Study-09-Global-Convective-Bond).

---

## Example POSTs

**WIN** (cited Study 13 link + half-step):

```json
{"source":"researcher","role":"researcher","q":0,"r":1,"n":1,"d":2,"cited_id":"z2-a2b-half-step"}
```

**REFUSED_FLOAT**

```json
{"source":"researcher","role":"researcher","k":0.15}
```

**REFUSED_UNATTRIBUTED**

```json
{"source":"","role":"researcher","q":0,"r":1,"n":1,"d":2}
```

---

## What this page does

- Grades the integer linking \((q,r)\) and the rational spin step \(n/d\)
- Keeps Study 09 convective containment on its own court and OPEN on 03 / 05 / 08

Swift: `cells/xcode/Sources/InvariantCompiler/StellarDynamoCourt.swift` · domain `dynamo` in `LatticeDomainIntegration.swift`.
