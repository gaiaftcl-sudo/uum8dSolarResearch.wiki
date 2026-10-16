# Success criteria — what "the study succeeded" means, decidably

Every criterion below is pinned to a sealed, fingerprint-checked Form and decided by the T+1 resolution on measured public data. Nothing here is judged by narrative; each tier passes or fails in the same rendered tables the world can read now.

## Tier 0 — Pre-registration integrity *(testable every day; already green)*

All Forms re-verify from disk, and both prediction Forms re-derive **byte-for-byte** from the NASA Besselian elements. Any drift before the resolution runs — constants, roster, coordinates, elements — falsifies the pre-registration itself. This is the criterion that gives the others their meaning.

<!-- GAIA:BEGIN forms-registry -->
| Form | Kind | Class | Closure | Terminal | Fingerprint | Stamped |
|---|---|---|---|---|---|---|
| 2024 benchmark | projection | shadow-projection | 7/7 | CALORIE | `89afd825011f060e` | 2026-07-16T16:01:47Z |
| 2026 prediction | prediction-2026-08-12 | shadow-projection | PREREGISTERED | CALORIE | `c3e6841a206b8058` | 2026-07-16T16:02:00Z |
| 2026 prediction extensions | prediction-extensions-2026-08-12 | shadow-projection | PREREGISTERED | CALORIE | `b106d2926b1bf2cf` | 2026-07-16T18:54:39Z |
| historical universality | historical-universality | shadow-projection | 15/16 | CURE | `6fe49bee70289fee` | 2026-07-16T18:14:09Z |

*Loaded and fingerprint-checked from `~/.gaiaftcl/franklin/invariants/` at render time.*
<!-- GAIA:END forms-registry -->

## Tier 1 — The base prediction (Form `c3e6841a206b8058`)

| ID | Criterion | Decided by |
|---|---|---|
| **S1** | All five totality stations — Reykjavik, Látrabjarg, A Coruña, León, Zaragoza — **PROJECT** under the frozen law: depletion ≥ 300‰ of obscuration inside their ≥80% gate windows | resolution crucible on measured vTEC, when the archive posts (~2026-08-30) |
| **S2** | Both declared controls — Norwich CT (13.2%), Millstone Hill (15.9%) — **seal dead cat** (their gate can never open, by geometry alone) | same crucible |

CALORIE iff **5/5 projections and 0 false positives**.

## Tier 2 — The shear-born extensions (Form `b106d2926b1bf2cf`)

The criteria that read shape — order, confinement and quantified nulls:

| ID | Criterion | Decided by |
|---|---|---|
| **S3** — traveling signature | Depletion minima in the pinned order **Látrabjarg → +192 s → Reykjavik → +2372 s → A Coruña → +53 s → León → +32 s → Zaragoza**, each deepest bin riding its own max-obscuration second within [−300, +1200] s | `eclipse-shear` on measured 2026 vTEC |
| **S4** — confinement (storm-proof) | Excess in-window depletion (gate-window median − ±2 h flank median) **≥ 50,189 ppm** at every totality station, **< 50,189 ppm** at both controls | same analysis |
| **S5** — quantified nulls | No gate-scale signature at the controls, with pre-stated sub-threshold expectations: Norwich 40,790–73,923 ppm · Millstone 49,036–88,868 ppm (below quiet variance at 300-s bins) | same analysis |

## Tier 3 — Cross-regime universality *(reported, not sealed)*

The 2026 couplings land inside the measured historical band **309–560‰** — extending the one-frozen-law result from three eclipses and a full solar cycle (2017 SC24-declining · 2023 annular · 2024 SC25-max) to a fourth eclipse and the hardest geometry transfer: high latitude, +25.8° Sun, near sunset over Europe.

## The storm contingency (pre-registered; never triggered — eclipse day measured quiet, max Kp 2.667)

If SWPC est-Kp ≥ 5 during 15:30–20:00 UT on eclipse day: **S1–S4 remain decidable** — that is exactly what the shear bought — while S5 weakens with a storm annotation. An eclipse stays total through a G-storm, and confinement belongs to the shadow.

## Failure semantics (LAW 3)

Any miss seals **CURE**, raw, in these same tables — never renamed. A high-latitude coupling break or a lag-window violation would itself be a finding of the study, published identically to a pass.

---

# Why reading the shear changes the game

## 1. From magnitude to signature

A depth reading is a scalar — *how far TEC dropped*. On May 11, 2024 the Gannon storm produced eclipse-grade depletions at all seven benchmark stations with no shadow overhead, and the frozen magnitude clause false-positived 7/7 ([Storm days](Eclipse-2026-Model-Shear)). The second-generation law reads *what shape* as well as *how much*: confined to the gate minutes, riding each station's own maximum with the measured bottomside lag. On every 2024-05-11 storm row the depth cleared the magnitude clause and the excess stayed below the 50,189 ppm threshold (at most 42,836 ppm; Mazatlán −67,412 ppm).

## 2. Storm-immune eclipse science

A coincident geomagnetic storm is the main operational risk of a solar-max eclipse campaign. The confinement discriminant stays decidable **through** a G5: a storm floods the ±2 h flanks (measured at 665,000–724,000 ppm on May 11) and pins its minima to window edges; every eclipse row's window is at least 57,543 ppm deeper than its flanks. At SC25 maximum, a storm on eclipse day is the strongest test the pre-registration admits.

## 3. The failures became the instrument

This study ingested the frozen law's own false positives **on purpose**, measured exactly how they differ from the eclipse rows — flank flooding, edge-pinned minima, no lag relation to the geometry — and that structure *became* the second-generation discriminant, then a sealed falsifiable prediction 27 days ahead. The recorded CURE taught the next CALORIE.

## 4. A general template

Wherever a computable forcing meets a noisy medium, the same read applies: pair the forcing's own timetable with the response, demand confinement + traveling coherence against that timetable, and present the look-alike corpus (the "storms" of that domain) to the same law. Launch- and eruption-driven TIDs, flare-vs-storm thermospheric response, any forcing whose look-alikes match its magnitude but not its timetable. And if S3+S4 hold when the pinned archive grades August 12, the ionosphere will have been shown to carry a readable, per-second copy of the umbra's ground track that survives storm contamination — the Moon as a calibrated signal generator, photochemistry separated from electrodynamics at 300-second resolution, from public raw data on one machine.
