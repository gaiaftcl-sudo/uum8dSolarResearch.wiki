# Study 06 — Corpus inventory

Pulled 2026-08-20 from EarthScope/IRIS FDSN dataselect (`IC.MDJ.00.BHZ`) and USGS ComCat. SHA-256 sealed in `corpus/study-06/study06_ledger.json`.

| Path | Bytes | SHA-256 | Role |
|---|---:|---|---|
| `catalog/punggye-ri-2006-2017.txt` | 1235 | `2e5d7c4e98a9d84d1df108fbd69d1587f5ad88428349448bd89d471ad7e2c553` | ComCat text catalog ≤50 km of 41,300,000 µ°N 129,080,000 µ°E |
| `mseed/usp000eurb.mseed` | 20480 | `051886aca68b591d726bee7ffd27f3701d8af9b21c167aa72b3335121e591bc2` | DPRK test 1 |
| `mseed/usp000gxgc.mseed` | 24576 | `07adb94ba174e34ef25ba42a34fbc5831ef34e2370bd6ce4b487135cd625d3ca` | DPRK test 2 |
| `mseed/usc000f5t0.mseed` | 21504 | `344c8fb101e48c40e8a2395a7d90470ebbceb9a6f4709adc3fa72cce59464b27` | DPRK test 3 |
| `mseed/us10004bnm.mseed` | 30208 | `2ed5987b7d0aa8158469c9e7ca771955113cf9e02b1732a1d9aa012f5b3a34bd` | DPRK test 4 |
| `mseed/us10006n8a.mseed` | 32768 | `62a3294dfe8ca0ddd8df3e78adfed42ade927d4cb2ef4d7da6ba7944860dac41` | DPRK test 5 |
| `mseed/us2000aert.mseed` | 40960 | `9c3e35076404e656236aec4007165b3004847b437de1817b7d0e2150aba66038` | DPRK test 6 |
| `mseed/us2000aetk.mseed` | 27648 | `ceb3dfeb51fd8f4827d2131e74c48e27dfa3dcbe774a43be555254d632141f5c` | cavity collapse |
| `mseed/us2000ati7.mseed` | 29184 | `33739f0977208982c093fe7c05b566c5b3a62a7d563bc4d71dfbcaf454e3f10f` | near-site 2017-09-23 |
| `mseed/us1000aqsx.mseed` | 21504 | `984758659041f7ccaf67e3dc306e2131312016b3b4ebec00c18adf6cac81bd20` | near-site 2017-10-12 |

**VOID-by-inventory:** IU.INCN windows; 2010-05-12 contested micro-event; California quarry-blast annex.

Full digests: `corpus/study-06/inventory.sha256` and ledger `inventory` array.

**CORRECTED 2026-10-07 — full digests, and where the bytes are.** The SHA-256 column above was printed as 8-hex prefixes; it now carries the full values from `corpus/study-06/inventory.sha256` (900 B, sha256 `49355936d8879f89065614f8e6de56a24f156289b0af55bd25f1763af5e6ded2`), against which `shasum -a 256 -c` prints 10/10 OK, and the catalog's byte count (1,235 B) measured with `wc -c`. These paths are in the sibling repository `github.com/gaiaftcl-sudo/uum8dSolarResearch` (local clone `gaiaftcl-eclipse-wiki`), not in this one. There, the catalog, the inventory and the ledger are tracked (commit `0d5ee9a`); the nine `.mseed` files were untracked there. CORRECTED 2026-10-08: they are now placed in this repository at `corpus/study-06/mseed`, with `corpus/study-06/SHA256SUMS` byte-identical to that inventory (`shasum -a 256 -c SHA256SUMS` prints 10 OK). No request URL is recorded per file.
