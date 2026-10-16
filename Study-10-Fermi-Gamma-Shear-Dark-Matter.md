# Study 10 — Fermi Gamma Shear: the 43 GeV line and the Inner Galaxy null

**Status: CHARTER WITH ARCHIVE — 2026-08-20** — named HEASARC weekly photon FITS + paper. No keV ingest. Not OPEN. Edge word on mass: *not known*.  
**Paradigm:** [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) · [Program index](Shear-Studies-Index)

---

## For every reader — one paragraph

NASA’s Fermi telescope recorded photons for 15 years and 6 months. A team stacked Virgo, Fornax, and Ophiuchus, ran a likelihood analysis, and reported a ~**43,200 MeV** gamma-ray “line” as a dark-matter candidate (their result, cited below). The same paper reports the line **absent** in the inner ~3° of the Milky Way, where canonical annihilation (∝ ρ²) predicts the brightest signal. This charter will grade the raw weekly photon counts in integers — the Inner Galaxy null and the per-cluster strata — once they are ingested. The paper's stacked product is cited as theirs.

Paper: Fan, Shen, Liang et al., arXiv:2407.11737 / Phys. Rev. Lett. (DOI 10.1103/lq5r-sjp7). New Scientist coverage: the signal “vanishes closer to the centre of our galaxy.”

---

## The shear recipe (this study)

| Piece | Instantiation |
|---|---|
| **Forcing / track** | Sky cones on Virgo, Fornax, Ophiuchus (Liang ROIs) + **Inner Galaxy 3°** control + Earth-limb null control |
| **Clock** | MET integer seconds on weekly LAT photon files |
| **Raw archive** | [HEASARC weekly photon FITS](https://heasarc.gsfc.nasa.gov/FTP/fermi/data/lat/weekly/photon/) — ENERGY (→ integer keV), RA/DEC (→ milli-deg), TIME (MET Int64) |
| **Cited product** | The paper's stacked unbinned-likelihood 43 GeV line (Virgo+Fornax+Ophiuchus) — theirs; cited, not graded |
| **Law (to freeze at corpus)** | Inner Galaxy sealed energy-window count ≤ null floor; per-cluster sealed energy-window counts published raw |

**Verdict language:**

- **WIN:** the Inner Galaxy sealed energy-window count is at or below the frozen null floor  
- **MISS:** the Inner Galaxy count is above the frozen null floor  
- **VOID:** incomplete weekly inventory

Ingest: dedicated `corpus/study-10/` only — quantize once — **never** float-thrash into core OS or NATS (Study 08 rule).

---

## What the paper reports for the middle (cited)

Canonical annihilation ∝ ρ² (J-factor). The Inner Galaxy is the expected peak. Liang selected Virgo/Fornax/Ophiuchus for **highest cluster J-factors**, then measured **null** in the inner ~3° Galactic center (and Earth limb).

| Site | Expected under canonical DM | Measured (paper) |
|---|---|---|
| Virgo + Fornax + Ophiuchus (stacked) | Line | TS≈30 (~4.3σ global, their MC) |
| Inner Galaxy | **Brightest** line | **Null** |
| Earth limb | Instrument control | **Null** |

No integer reading is sealed: the weekly photon files are cited, not ingested. Edge word on the source of the line: ***not known***.

In UUM-8D, \(c^4\) names **`c4EntropyCap`** — an entropy bound on discrete transitions.

---

## Success criteria

- **S1** — SHA-256 inventory of weekly LAT files used; integer quantization rules sealed  
- **S2** — Frozen Inner Galaxy null floor dated before any scoring  
- **S3** — Per-cluster (no stack) strata published raw — Smirnov collective-noise caution sealed as a control  
- **S4** — Earth-limb control remains null under the same integers  

---

## Relation to sealed sisters

| Study | Same grammar |
|---|---|
| [07 — Sgr A\*](Study-07-SgrA-Milky-Way-Results) | Raw visibility table graded in integers |
| [06 — explosions](Study-06-Explosion-vs-Earthquake-Results) | Integer arrival appointment on raw counts |
| [08 — Gaia BH1](Study-08-Gaia-BH1-Astrometric-Shear) | Raw astrometric table; published fit cited, not graded |

---

## Cited 2026-08-24 — CMZ slim filaments are not this shear

Study 07's sky (Sgr A\* / the Central Molecular Zone) now carries a **cited** ALMA observation: Yang et al., A&A **694** A86 (2025-02-01), fetched **2026-08-24** — slim filaments, SiO 5–4 plus eight 1.3 mm lines, paper bounds long **>0.5 pc** and narrow **<0.03 pc**, in the 20 and 50 km s⁻¹ clouds. Full table and architectural reading live on [Study 07](Study-07-SgrA-Milky-Way-Raw-Visibilities#cited-2026-08-24--alma-slim-filaments-in-the-cmz-not-a-court).

That observation is cited literature. Fermi / 43 GeV is a different shear, and this charter grades its Inner Galaxy null. Some published work considers dark-matter “glue” for slim filaments; that reading is theirs, cited as theirs. Honest edge word on mass is ***not known***. This page does **not** say dark matter is disproved. Next increment on the filament side is court bind on Study 07 when keys exist — do not stub a court, and do not POST filaments into `physics`.

---

**Status: CHARTER WITH ARCHIVE — named HEASARC weekly photon FITS + paper. No keV corpus on the lattice. Data cited, not ingested. Claim on apex is not served yet. Edge word on mass: *not known*.**

**CORRECTED 2026-10-07 — the verdicts on dark matter are withdrawn.** Earlier text of this page titled the study "…why dark-matter annihilation is not possible", stated a "Sealed reading" that canonical dark matter as the source of the line is "not possible", named the paper's stacked product "the adversary" with a MISS success criterion, and called the stack "continuous shear". No integer was ever sealed for this study — the raw-archive row names only the HEASARC weekly-photon directory, with no file name, byte count or sha256, and no weekly file is ingested — so none of those statements was a measurement, and they are removed. The sentence "This page does **not** say dark matter is disproved.", deleted in `c0e0af9e4` (2026-09-14), is restored.
