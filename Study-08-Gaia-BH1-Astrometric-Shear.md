# Study 08 — Gaia BH1: raw astrometric appointments

Gaia BH1 is published as “Earth’s closest black hole” (El-Badry et al. 2023, cited as theirs): a dark companion of order ten solar masses, hundreds of parsecs away, inferred from the wobble of a visible G-type star. The instrument wrote **astrometric and spectroscopic constraints** — positions, proper motions, parallax, radial velocities, and (where published) epoch series — to which the discovery team fit an orbit with a point-mass companion.

This study runs the shear recipe on the star's public table. The **forcing** is the observational sampling clock (Gaia scanning law + ground RV epochs). The **response** is the raw public time-series / catalog vectors with Newtonian and Einsteinian mass models stripped at ingest. The published orbital solution (mass, period, eccentricity) is cited as the discovery team's and is not graded. The shear asks which appointments the **table’s shape** carries at the sealed integer resolution of the measurements.

Study 07 graded the raw visibility CSV on pipeline 3 (EHT). Study 08 opens pipeline 1 (Gaia astrometry). See [Readers’ guide](Shear-Studies-Readers-Guide) · [White paper](Shear-Studies-White-Paper) · [Study 07 Results](Study-07-SgrA-Milky-Way-Results).

> [!NOTE]
> Sourcing: **VERIFIED** = fetched live by this program on the stamp date; **REPORTED** = taken from published papers / archive docs at abstract level. Gaia BH1 discovery paper: El-Badry et al. 2023, MNRAS (REPORTED). Gaia source identifier for the luminous star is recorded at corpus ingest from the paper + ESA archive cross-match and sealed into the inventory — not guessed at grading time.

---

## What every reader should see

| Layer | What it is |
|---|---|
| **Instrument layer** | Gaia (and RV partners) measured a **star that moves** on the sky and in line-of-sight velocity. |
| **Model layer** | The discovery team's Kepler fit assigns an invisible companion mass (cited, not graded). |
| **Shear question** | Which sampling appointments and phase structure do the **raw integer-quantized vectors** keep? |

Same grammar as the eclipse and Sgr A\* studies: the raw table is graded.

---

## The forcing and its clock

- **Clock.** Gaia field-of-view transit times under the commanded scanning law; RV epoch timestamps from the spectroscopic programs named in the discovery paper. Binning sealed as integer seconds from a named JD epoch.
- **Track.** The luminous star’s path on the celestial sphere — right ascension / declination residuals vs a sealed reference, quantized to **integer microarcseconds (µas)** at ingest by decimal-string rules (same discipline as Study 07’s µJy). Radial velocity quantized to **integer meters per second**.
- **Independence.** Mass, inclination, and black-hole labels are **not** inputs to the forcing. They belong to the published solution, which is not graded.

---

## The response archive

| Archive | Role | Auth | Sourcing |
|---|---|---|---|
| [Gaia ESA Archive](https://gea.esac.esa.int/archive/) — `gaiadr3.gaia_source` + DataLink products for the sealed `source_id` | Mean astrometry; epoch photometry where DataLink serves it | Archive account as ESA requires | REPORTED — ingest VERIFIED at corpus stage |
| Discovery / follow-up supplementary tables (El-Badry et al. 2023 and named RV programs) | Epoch RV and any published epoch astrometry used in the mass fit | None for journal supplements when public | REPORTED at charter; SHA-256 at corpus |
| Scanning-law / observation-time tables as published by Gaia | Sampling clock for confinement windows | None / archive | REPORTED |

**Honest archive limit (chartered):** Gaia DR3 does not publish full epoch astrometry for all sources the way EHT publishes visibility CSV. Where only mean astrometry + RV epochs exist publicly, the Form grades **that** public surface and marks missing epoch-astrometry strata `VOID-by-inventory`. If a later Gaia release publishes epoch astrometry for the source, it enters through the Registry before scoring.

---

## The published solution (cited, not graded)

| Product | Relation to this study |
|---|---|
| Published BH1 orbital solution (*N* M☉ dark companion, period, eccentricity) | The discovery team's fit; cited, not graded |
| Popular “closest black hole” distance × mass description | Public description; not graded |

**What the shear reads.** The shear does not ask “is the wobble large?” It asks whether the raw integer series is confined to sampling appointments and phase structure that a **mass-free** sealed null (periodogram controls, phase-scrambled RV) does not show.

> [!WARNING]
> Capturing IEEE-754 `isSubnormal` / `isNaN` inside the core OS is **not** a seal. Continuous float thrash is outside the grading path. The sealed proof is integer appointments on the public table.

---

## Execution path — ingest (answered)

**Question:** pull raw Gaia DR3 into bare-metal core memory, or through NATS JetStream, so float thrash does not destabilize the OS?

**Answer — neither for float thrash.**

| Path | Verdict |
|---|---|
| Bare-metal core OS memory for IEEE float unrolling | **Forbidden** — continuous `Double` thrash must not enter the core execution path |
| NATS JetStream as a dump for float thrash | **Forbidden** — NATS carries sealed messages / mesh replication, not arithmetic noise |
| **Dedicated corpus ingest** (Study 07 pattern) | **Required** — `corpus/study-08/` directory; download → SHA-256 → integer µas / m·s⁻¹ quantization → `study08_ledger.json` → wiki Corpus/Results |
| NATS after grade | **Allowed** — publish WIN/MISS/VOID seal rows to the mesh once integers exist |

Concrete sequence:

1. Isolate raw vectors into `corpus/study-08/` (not into the core actor heap as `Double` state).
2. Map shifts as **integer residual series** (µas, m·s⁻¹) with sealed binning — the localized manifold read is on those integers, not on subnormal floats.
3. Freeze thresholds from the historical/control envelope; seal.
4. Publish the law's rows raw; the published mass solution is cited, not graded.
5. Only then emit a NATS seal if the mesh is live.

---

## The shear metric (to freeze at corpus)

1. **Confinement** — residuals inside sealed sampling windows; out-of-window structure grades as control.
2. **Traveling / phase lag** — orbital phase structure keyed to the sealed period **from the data’s own integer periodogram peak**, not from the published solution.

Exact thresholds: derived at corpus ingest, then frozen — same road as Study 07.

---

## Success criteria

- **S1** — Integer ingest + SHA-256 inventory for every public file used.
- **S2** — Frozen law dated before any scoring.
- **S3** — Next Gaia data release / updated BH1 solution pre-registered on the Registry page.

---

## Conditions

- One system, beside the binary-population statistics.
- The luminous star's wobble is the table.
- Epoch-astrometry gaps are VOID-by-inventory.

---

**Status: OPEN — the µas ingest comes first, and the thresholds freeze after it. Ingest path: dedicated corpus → integers → ledger; NATS only post-grade.**

**CORRECTED 2026-10-07 — the grade against the published solution is withdrawn.** Earlier text of this page named the published BH1 orbital solution "the adversary", set a success criterion to grade it MISS/WIN, and listed an "adversary gap" metric. All three graded another team's fit, so all three are removed; the study grades the public table and no other model. Nothing was scored under any of them: the status line above reads OPEN, no µas ingest.
