# Study 04 — Results (PARTIAL corpus seal)

**Status: PARTIAL_CORPUS_SEAL 2026-08-20T20:10:00Z** — not the full multi-gauge Form. Single-gauge integer-mm onset vs sealed chart minutes for two tsunami positives + the Sandy storm-surge row; Tonga water-branch **VOID** until pressure channel pulled.

Charter: [Study 04](Study-04-Tsunami-vs-Storm-Surge) · Ledger: `corpus/study-04/study04_ledger.json`

---

## Frozen integers (this partial seal)

| Symbol | Value |
|---|---|
| `T_exc_min_mm` | 500 |
| `T_lag_tol_min` | 45 |
| Chart Pago (Samoa) | 57 min |
| Chart Nawiliwili (Tohoku) | 456 min |
| Onset | first sample \|level − first-hour median\| ≥ 500 mm |
| Quantization | CO-OPS meters decimal-string → integer mm |

---

## Grades

| Gauge / window | Class | lag_min | chart_min | onset_mm | Verdict |
|---|---|---:|---:|---:|---|
| Pago Pago 2009-09-29 (Samoa M8.1) | tsunami | 24 | 57 | −1255 | **WIN** |
| Nawiliwili 2011-03-11 (Tohoku M9.1) | tsunami | 446 | 456 | +608 | **WIN** |
| The Battery 2012-10-29/31 (Sandy) | storm surge | — | — | −503 | **not graded** — no seismic origin clock, so no lag exists to compare |
| Port San Luis 2022-01-15 (Tonga) | dual | −111 | 780 | +510 | **VOID_NEED_PRESSURE** |

**Summary:** the ledger records both tsunami rows as WIN against its chart minutes, which carry no source (below) · Sandy not graded (no origin clock) · Tonga VOID. No substrate program prints these grades.

**CORRECTED 2026-10-07 — what produced these rows, and the rules they follow.** Measured on this date:

- **No program produces the grades.** The ledger is `corpus/study-04/study04_ledger.json` in the sibling repository `github.com/gaiaftcl-sudo/uum8dSolarResearch` (local clone `gaiaftcl-eclipse-wiki`, commit `0d5ee9a`, 2026-08-20), 2,388 B, sha256 `dbb0426cac99501e78e7491ee863a45bfc13bf6bbcb051dda90bf757126a945f`. It lives in the sibling repository; its grades come from that ledger file alone. The rows above are the ledger's values; no substrate law emits them.
- **The integers re-derive from the pinned bytes.** `shasum -a 256 -c inventory.sha256` (1,150 B, sha256 `221efd63a3494720c32c94619f49ea7c9ca781c833444ff905fe03f6733000d9`) prints 7/7 OK over the four CO-OPS files and three ComCat files. An integer-only re-derivation (decimal strings converted to mm by string operations, every median, comparison and lag in 64-bit integer shell arithmetic) reproduces every baseline (−94, −181, 1489, −783 mm), every onset residual (−1255, +608, −503, +510 mm), every onset second (1254247920, 1299849120, 1351479240, 1642213440) and every lag (24, 446, −111 min). The raw CO-OPS and ComCat files were untracked in the sibling clone; they are now placed in this repository at `corpus/study-04/coops` and `corpus/study-04/comcat` (`shasum -a 256 -c SHA256SUMS` prints 7 OK, measured 2026-10-08), and `corpus/study-04/PROVENANCE.md` records each source URL as re-fetched 2026-10-07 (six return the same bytes; the Tohoku event record was revised by its publisher).
- **Three quantisation rules the ledger uses and does not state.** (a) ComCat origin milliseconds are truncated to seconds (1254246490990 ms → 1254246490). (b) `lag_min` is rounded to the **nearest** minute: 1430 s → 24 (floor 23), 26736 s → 446 (floor 445), −6645 s → −111 (truncation −110). (c) The first-hour baseline is the mean of the two middle values of ten samples, **truncated toward zero**: −363/2 → −181, −1567/2 → −783 (floor −182, −784). An observer using floor division reproduces lags 23 and 445, baselines −182 and −784, the Nawiliwili residual +609, and a Port San Luis onset at 02:18 UTC with residual +500 — different bytes from the rows above.
- **The chart minutes carry no source.** `chart_min` 57 (Pago), 456 (Nawiliwili) and 780 (Port San Luis) have no recorded solver, table URL or digest; the charter states its travel-time solver computes in floating point. The two tsunami WIN rows are |lag − chart| ≤ 45 against those numbers.
- **Sandy.** The ledger recorded **WIN** with class `adversary` because `origin_unix` is null; no comparison was made. The onset it records (−503 mm at 2012-10-29 02:54 UTC) is a crossing of the undetided first-hour median. The row now reads *not graded*.
- **CORRECTED 2026-10-08 — the tally.** The summary read "tsunami 2/2 WIN", a count that no substrate program prints; it now reads as the ledger's record.
- **Tonga.** The recorded onset (2022-01-15 02:24 UTC, 1642213440) precedes the ComCat origin (04:14:45 UTC, 1642220085) by 6,645 s; it fires on the raw tide against the first-hour median, not detided as the charter requires. The row stays VOID.

---

## Still OPEN for full LAW FROZEN

- Multi-gauge coherence (≥3 azimuthal quadrants)
- Full corpus rows (Kuril, Maule, Chignik, Noto, …)
- Tonga Lamb branch with co-timed air_pressure
- Detide via CO-OPS `predictions` product (this seal used first-hour median)
- Standing trigger on next M≥7.5 subsea event

> Partial seal is a finding, not a rename of the full Form. Full Form freezes only when the OPEN list closes.
