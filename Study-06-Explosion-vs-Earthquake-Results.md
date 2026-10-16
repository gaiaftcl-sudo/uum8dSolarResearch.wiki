# Study 06 — Results: frozen law on Punggye-ri integer counts

## For every reader

1. The instrument wrote **integer seismometer counts** (miniSEED STEIM), not a float spectrum.
2. At IC.MDJ, every announced DPRK test (2006–2017) shows a travel-time appointment near **53 s** with huge SNR.
3. Near-site tectonic / collapse events either miss that appointment or sit far below the SNR floor.
4. The 2026-08-20 ledger records the detector firing on each of the six announced tests and on none of the three look-alikes. No substrate program prints these grades (see the correction below).

Charter: [Study 06](Study-06-Explosion-vs-Earthquake) · Corpus: [Corpus](Study-06-Explosion-vs-Earthquake-Corpus) · Ledger: `corpus/study-06/study06_ledger.json`

---

## Frozen law (sealed 2026-08-20T19:45:00Z)

| Symbol | Meaning | Sealed integer |
|---|---|---|
| `pn_pred_s` | IC.MDJ predicted regional onset from catalog origin | **53** s |
| `T_lag_s` | \|travel − pn_pred\| max | **2** s |
| `T_snr_ppt` | peak 1-s energy ×1000 / pre-origin 20-s median | **20,000** ppt |
| Onset | first 1-s bin after origin with energy ≥ 5× pre-median and ≥ median+500 | — |
| FIRE | onset found AND lag ≤ T_lag AND snr ≥ T_snr | — |

Station stratum this seal: **IC.MDJ.00.BHZ only**. IU.INCN = **VOID-by-inventory** (not pulled). No float crosses a seal.

**WIN (explosion)** iff detector FIRE. A look-alike row records whether the detector fired.

---

## Primary grades — announced explosions

**As the 2026-08-20 ledger records them** — no substrate program prints these rows.

| Event | Origin (UTC) | mb×1000 | travel_s | lag_s | snr_ppt | Verdict |
|---|---|---:|---:|---:|---:|---|
| usp000eurb (2006-10-09) | 2006-10-09T01:35:28.020Z | 4300 | 53 | 0 | 68,315 | **WIN** |
| usp000gxgc (2009-05-25) | 2009-05-25T00:54:43.120Z | 4700 | 53 | 0 | 584,014 | **WIN** |
| usc000f5t0 (2013-02-12) | 2013-02-12T02:57:51.490Z | 5100 | 53 | 0 | 1,324,649 | **WIN** |
| us10004bnm (2016-01-06) | 2016-01-06T01:30:01.480Z | 5100 | 53 | 0 | 643,006 | **WIN** |
| us10006n8a (2016-09-09) | 2016-09-09T00:30:01.440Z | 5300 | 53 | 0 | 718,965 | **WIN** |
| us2000aert (2017-09-03) | 2017-09-03T03:30:01.760Z | 6300 | 52 | −1 | 3,494,402 | **WIN** |

The ledger also records a leave-one-out pass under the same frozen integers. It reuses both frozen values (below), and no program reproduces it.

**CORRECTED 2026-10-07 — what produced these rows.** Measured on this date:

- **No program produces them.** The ledger is `corpus/study-06/study06_ledger.json` in the sibling repository `github.com/gaiaftcl-sudo/uum8dSolarResearch` (local clone `gaiaftcl-eclipse-wiki`, commit `0d5ee9a`, 2026-08-20), 6,784 B, sha256 `ca6c59f1e1efb496131d6aa30f42ac13afe78b249a8226b556971a73b15e6f3b`, in the sibling repository. Neither repository holds a miniSEED/STEIM reader, tracked or untracked, so no program in either reads the waveforms and writes these `travel_s`, `lag_s` or `snr_ppt` values; no substrate law emits them.
- **The frozen constants carry no recorded derivation.** `pn_pred_s = 53`: no derivation from the charter's arrival ladder or from any published table is recorded, and 53 equals the observed `travel_s` of five of the six positives (the sixth is 52). `T_snr_ppt = 20,000` likewise has no recorded derivation. The leave-one-out line reuses both frozen values, so no fold re-derives either one.
- **The law graded here differs from the charter's law.** The charter seals a P:Lg confinement ratio after a 4th-order difference high-pass, bucketed at 1/64-bit ([Study 06](Study-06-Explosion-vs-Earthquake)); the rows above grade `|travel_s − 53| ≤ 2 AND snr_ppt ≥ 20,000`. The charter's confinement law has no producer and no reported number.
- **The waveform bytes are pinned but not published.** `shasum -a 256 -c inventory.sha256` (900 B, sha256 `49355936d8879f89065614f8e6de56a24f156289b0af55bd25f1763af5e6ded2`) prints 10/10 OK; the nine `.mseed` files were untracked in the sibling clone; they are now placed in this repository at `corpus/study-06/mseed` (9 files, with `corpus/study-06/SHA256SUMS` byte-identical to that inventory; `shasum -a 256 -c SHA256SUMS` prints 10 OK, measured 2026-10-08), and the ledger records no request URL. Full digests: [Corpus](Study-06-Explosion-vs-Earthquake-Corpus).
- **Look-alike rows.** The ledger and the earlier text of this page graded the three look-alike rows **WIN** ("adversary correctly rejected"); they now read *no fire*, which is what the detector recorded.
- **CORRECTED 2026-10-08 — the tallies.** The headline counts "6/6 explosions WIN · 3/3 look-alikes do not fire", "6 / 6 WIN", the leave-one-out "6/6 WIN" and "3 / 3 do not fire" were grades that no substrate program prints. They now read as the 2026-08-20 ledger's records. The nine waveform files, which this block called committed nowhere, are placed at `corpus/study-06/mseed`.

---

## Look-alike rows — collapse + near-site

**As the 2026-08-20 ledger records them** — the detector did not fire on these rows.

| Event | Class | travel_s | lag_s | snr_ppt | FIRE | Verdict |
|---|---|---:|---:|---:|---|---|
| us2000aetk (2017-09-03 +8m30s) | cavity collapse | — | — | 2,734 | no | no fire |
| us2000ati7 (2017-09-23) | near-site ml 36/10 | 61 | +8 | 5,887 | no | no fire |
| us1000aqsx (2017-10-12) | near-site mb_lg 29/10 | 60 | +7 | 8,571 | no | no fire |

Shape separation: explosions keep the **53±2 s** appointment at SNR ≥ 20,000 ppt. The look-alikes either have no onset under the sealed rule, or arrive **+7…+8 s** off the frozen ladder with SNR below the floor.

---

## What this shows for UUM-8D

Raw ground motion is read as an **integer lattice appointment** (catalog clock + station track + count energy). On this stratum the appointment and the SNR floor separate the announced class from its near-site look-alikes.

---

**Status: LAW FROZEN — historical IC.MDJ seal complete. Prospective ComCat explosion-type events OPEN on the Registry. IU.INCN and 2010-05-12 holdout remain VOID / unscored until pulled.**
