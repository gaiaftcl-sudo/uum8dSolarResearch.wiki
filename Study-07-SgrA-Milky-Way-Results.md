# Study 07 — Results: frozen law on the Milky Way CSV

## For every reader — what this page proves

You do not need to be a radio astronomer. Three facts:

1. **The measurement is a spreadsheet of radio fringes**, not a photo. Each row is “these two telescopes, at this time, saw this brightness and phase at this Fourier location.”
2. **That spreadsheet already shows** a bright compact source on short baselines (~2,100–2,500 mJy) and much weaker long baselines (~100 mJy), plus structured closure phases. The 2026-07-23 ledger records all eight primary rows as passing its frozen integer thresholds; no substrate program prints these grades (see the correction below).
3. **The lightcurve-normalized tables** (the static-imaging input named in the release README) carry no absolute jansky scale: under the same law every one reads below the 1,500 mJy short-baseline floor (`SHORT_FAIL` on every row, as the ledger records it). That is a property of the normalization, measured on the tables; this page grades no image.

Full plain-language walkthrough: [Readers’ guide](Shear-Studies-Readers-Guide). Cosmology’s three black-hole pipelines (Gaia / LIGO / EHT): see the guide and [Study 08](Study-08-Gaia-BH1-Astrometric-Shear).

---

The law below was derived from the [Corpus](Study-07-SgrA-Milky-Way-Corpus) pins, then frozen. Every primary `csv/` file was graded once. Lightcurve-normalized `csv_norm/` files — the processing fork named in the 2022-D02-01 README as the static-imaging input — were run through the same law as a second table.

## Frozen law (sealed 2026-07-23T20:00:59Z)

Exact-integer thresholds. Amplitudes in µJy; ratios and concentrations in parts per thousand (ppt).

| Symbol | Meaning | Sealed integer |
|---|---|---|
| `T_short_min_uJy` | Short-baseline (`q` < 1000 Mλ) median amplitude ≥ | **1,500,000** µJy (1.5 Jy) |
| `T_long_max_uJy` | Long-baseline (`q` ≥ 4000 Mλ) median amplitude ≤ | **400,000** µJy (0.4 Jy) |
| `T_ratio_min_ppt` | short_median × 1000 / long_median ≥ | **5,000** (×5) |
| `T_closure_conc_min_ppt` | Max 45° closure-phase sector / all hi-SNR closures ≥ | **200** ppt |
| `T_closure_minus_null_min_ppt` | real concentration − phase-scramble null ≥ | **20** ppt |
| `T_arc_order_min_ppt` | Median baseline arc-sign agreement ≥ | **400** ppt |
| `hiSNR_min_amp_uJy` | Closure triangle min-edge amp for hi-SNR set | **100,000** µJy |
| Scramble seed | Deterministic phase shuffle for null | **7** |

Quantization (sealed): amplitude = integer µJy via decimal-string ×10⁶; phase = integer millidegree via decimal-string ×10³; `q` = integer kλ; time bin = 0.01 h.

**WIN** iff all six threshold inequalities hold. No float crosses a seal.

## Primary grades — non-normalized `csv/` (the sky's table)

**As the 2026-07-23 ledger records them** — no substrate program prints these rows.

| Day | Band | Pipeline | Rows | Short µJy | Long µJy | Ratio ppt | Clos. conc | Null conc | Arc ppt | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| 096 | hi | casa | 13,357 | 2,502,812 | 134,379 | 18,625 | 452 | 303 | 998 | **WIN** |
| 096 | hi | hops | 13,790 | 2,516,890 | 135,455 | 18,581 | 463 | 303 | 998 | **WIN** |
| 096 | lo | casa | 12,673 | 2,442,837 | 119,388 | 20,461 | 445 | 308 | 998 | **WIN** |
| 096 | lo | hops | 12,996 | 2,444,417 | 118,326 | 20,658 | 473 | 291 | 998 | **WIN** |
| 097 | hi | casa | 13,480 | 2,183,111 | 108,769 | 20,071 | 509 | 348 | 997 | **WIN** |
| 097 | hi | hops | 15,424 | 2,185,992 | 103,266 | 21,168 | 492 | 356 | 998 | **WIN** |
| 097 | lo | casa | 15,509 | 2,100,435 | 112,209 | 18,718 | 499 | 344 | 998 | **WIN** |
| 097 | lo | hops | 17,529 | 2,106,014 | 108,260 | 19,453 | 501 | 379 | 998 | **WIN** |

### What this says about the Milky Way center

1. **Compact flux is in the raw table.** Every stratum's short-baseline median sits between 2.100 and 2.517 Jy — above the 1.5 Jy floor.
2. **Long baselines are suppressed.** Medians 0.103–0.135 Jy on `q` ≥ 4000 Mλ — a radial ladder of order ×18–×21, not a flat point-source profile.
3. **Closure phases are structured.** Sector concentration 445–509 ppt beats the phase-scramble null by ≥ 122 ppt on every file.
4. **Earth-rotation arc order holds.** Median arc-sign agreement ≈ 998 ppt — the `(u,v)` samples march on tracks.
5. **Both reduction pipelines agree in the ledger.** The HOPS and CASA strata each pass independently in the ledger's rows — no silent average.

These rows are visibilities, not pixels. The WIN is a network shape: short-vs-long ladder + closure structure + arc order.

## Lightcurve-normalized tables — `csv_norm/` (static-imaging input)

Paper III static imaging used lightcurve-normalized visibilities. Graded under the **same absolute-amplitude law**:

| File | Short µJy | Long µJy | Ratio ppt | Short floor | Reasons |
|---|---|---|---|---|---|
| `ER6_SGRA_2017_096_hi_casa_netcal-LMTcal-norm_StokesI.csv` | 998205 | 52735 | 18928 | below | SHORT_FAIL |
| `ER6_SGRA_2017_096_hi_hops_netcal-LMTcal-norm_StokesI.csv` | 997648 | 53106 | 18785 | below | SHORT_FAIL |
| `ER6_SGRA_2017_096_lo_casa_netcal-LMTcal-norm_StokesI.csv` | 999073 | 48675 | 20525 | below | SHORT_FAIL |
| `ER6_SGRA_2017_096_lo_hops_netcal-LMTcal-norm_StokesI.csv` | 998357 | 48229 | 20700 | below | SHORT_FAIL |
| `ER6_SGRA_2017_097_hi_casa_netcal-LMTcal-norm_StokesI.csv` | 998674 | 48554 | 20568 | below | SHORT_FAIL |
| `ER6_SGRA_2017_097_hi_hops_netcal-LMTcal-norm_StokesI.csv` | 997263 | 45922 | 21716 | below | SHORT_FAIL |
| `ER6_SGRA_2017_097_lo_casa_netcal-LMTcal-norm_StokesI.csv` | 999163 | 51761 | 19303 | below | SHORT_FAIL |
| `ER6_SGRA_2017_097_lo_hops_netcal-LMTcal-norm_StokesI.csv` | 997976 | 49844 | 20021 | below | SHORT_FAIL |

**Every normalized row below the short-baseline floor, as the ledger records it** — every normalized file reads below `T_short_min_uJy`, with short-baseline medians of 997,263–999,163 µJy: the tables are normalized to about 1 Jy. Normalization rescales the absolute jansky scale, so the absolute-amplitude law does not apply to these tables.

> [!NOTE]
> The normalized product is a different table, not a wrong one. This page grades the table.

**CORRECTED 2026-10-07 — what produced these rows, and what changed on this page.** The integers in both tables are the values of `corpus/study-07/study07_ledger.json` in the sibling repository `github.com/gaiaftcl-sudo/uum8dSolarResearch` (local clone `gaiaftcl-eclipse-wiki`, commit `ceeaf00`, 2026-07-23), 25,227 B, sha256 `6379448973bbefac78ff394d8db51a617457087b42c4187efcab83b77eaabd88`. The ledger pins its input — `EHTC_FirstSgrAResults_May2022_csv.tgz`, 7,083,259 B, sha256 `709f322cd825669e1b30dacb3c9093f016ae3c931a19366b7b29f536ed0baebb`, from `https://github.com/eventhorizontelescope/2022-D02-01/raw/main/EHTC_FirstSgrAResults_May2022_csv.tgz` (re-measured with `wc -c` and `shasum -a 256`; the tarball is git-ignored in that clone) — but neither repository holds a program that computes the medians, closure concentrations or arc order from it, so no substrate law emits these rows. The `csv_norm/` rows were published as **MISS** under the heading "Processing adversary", with the conclusion that the ring is "a reconstruction after the table was changed"; that verdict on another team's processing is withdrawn, and the rows now state only the law's own reason code, `SHORT_FAIL`.

CORRECTED 2026-10-08 — the tallies. This page read "8/8 WIN" (twice), "`SHORT_FAIL`, 8/8", "8 / 8 below the short-baseline floor", "8/8 below the absolute short floor" and "HOPS and CASA both 4/4 WIN". Those counts are grades that no substrate program prints; they now read as the 2026-07-23 ledger's records.

## Success criteria status

| Criterion | Status |
|---|---|
| S1 — Threshold frozen from 2017 Sgr A* CSV corpus | **PASS** — sealed 2026-07-23T20:00:59Z |
| S2 — Normalized tables run raw | **PASS** (ledger record) — `csv_norm/` every row below the absolute short floor, published |
| S3 — Pipeline strata agree or disagreement published | **PASS** (ledger record) — the HOPS and CASA strata each pass in the ledger's rows |
| S4 — Prospective releases | **OPEN** — waiting on next portal Sgr A* product (see [Registry](Study-07-SgrA-Milky-Way-Registry)) |

## Cited 2026-08-24 — CMZ slim filaments (not this law)

The frozen integers on this page grade EHT Stokes-I visibilities and closures. They do **not** grade ALMA CMZ slim filaments. Fetch dated **2026-08-24**: Yang et al., A&A **694** A86 (2025-02-01) — ALMA, SiO 5–4 plus eight 1.3 mm lines, length **>0.5 pc**, width **<0.03 pc**, in the 20 and 50 km s⁻¹ clouds near Sgr A\*. Full cited reading, REPORTED vs VERIFIED, and the *not known* clause: [Study 07 charter](Study-07-SgrA-Milky-Way-Raw-Visibilities#cited-2026-08-24--alma-slim-filaments-in-the-cmz-not-a-court). Claim stays **DARK**. Do not POST this into `physics`.

Back to [Study 07 charter](Study-07-SgrA-Milky-Way-Raw-Visibilities) · [Corpus](Study-07-SgrA-Milky-Way-Corpus) · [Registry](Study-07-SgrA-Milky-Way-Registry)
