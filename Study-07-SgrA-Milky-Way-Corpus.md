# Study 07 — Corpus: Sgr A* 2017 public visibilities

Product **2022-D02-01** (First Sagittarius A* EHT Results: Calibrated Data). Ingested 2026-07-23 from the public GitHub mirror. Every byte below is public; digests are SHA-256 of the files as pulled.

## Pull record

| Item | Value |
|---|---|
| Source URL | `https://github.com/eventhorizontelescope/2022-D02-01/raw/main/EHTC_FirstSgrAResults_May2022_csv.tgz` |
| Tarball | `EHTC_FirstSgrAResults_May2022_csv.tgz` |
| Bytes | 7,083,259 |
| SHA-256 | `709f322cd825669e1b30dacb3c9093f016ae3c931a19366b7b29f536ed0baebb` |
| Primary grading surface | `csv/` (non-normalized Stokes I) |
| Named processing variant | `csv_norm/` (lightcurve-normalized — Paper III static imaging input) |
| Reproduce | `curl -L -o EHTC_FirstSgrAResults_May2022_csv.tgz 'https://github.com/eventhorizontelescope/2022-D02-01/raw/main/EHTC_FirstSgrAResults_May2022_csv.tgz' && shasum -a 256 EHTC_FirstSgrAResults_May2022_csv.tgz` |

## File inventory (16 CSV)

| Path | Product | Bytes | SHA-256 |
|---|---|---|---|
| `csv/ER6_SGRA_2017_096_hi_casa_netcal-LMTcal_StokesI.csv` | csv | 1,082,760 | `7ef5bd7f6fdc261be7e57204c7274810fd6a88f28b6f723100271845cad8b9b6` |
| `csv/ER6_SGRA_2017_096_hi_hops_netcal-LMTcal_StokesI.csv` | csv | 1,117,260 | `8bc1bd0b2834b8a6529fa0e28b9813fb55c59d341b30c902e9f917ce72260e54` |
| `csv/ER6_SGRA_2017_096_lo_casa_netcal-LMTcal_StokesI.csv` | csv | 1,027,197 | `225b698525ffdd0299b636de531d9c1585c6472170c0ba04c2c7462ccad5083a` |
| `csv/ER6_SGRA_2017_096_lo_hops_netcal-LMTcal_StokesI.csv` | csv | 1,053,304 | `89429b2a65ba9e9a68c3ea7875b50ab2e00384a722b2f512ecb27e07432d8ccf` |
| `csv/ER6_SGRA_2017_097_hi_casa_netcal-LMTcal_StokesI.csv` | csv | 1,092,954 | `76aab2d2500d03c4f110611480f49545b08f485d513265cc278b7b4d02cde83c` |
| `csv/ER6_SGRA_2017_097_hi_hops_netcal-LMTcal_StokesI.csv` | csv | 1,247,937 | `62f2671aacd867f64fffe383e6d46d68106c4b67f586073d788f8e4ab5fbb597` |
| `csv/ER6_SGRA_2017_097_lo_casa_netcal-LMTcal_StokesI.csv` | csv | 1,257,848 | `a5a40d58da50969942ac8343900e6d97fae627681a6c3938a059fd15b70ad51f` |
| `csv/ER6_SGRA_2017_097_lo_hops_netcal-LMTcal_StokesI.csv` | csv | 1,419,016 | `8f02526ecc8fb85fe2489353f559a02c1d430cac39be34de6b76cfa28fd448ff` |
| `csv_norm/ER6_SGRA_2017_096_hi_casa_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,082,760 | `a1a9a93f4d09fd790b0d5e71ffc9f8182b5a7bd50b80c897d4ee6da8e3e96dbf` |
| `csv_norm/ER6_SGRA_2017_096_hi_hops_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,117,260 | `e3d2e204ec27c7060dd4c6231c642ad4bc32ab571e032c97c5bc285b9e27caac` |
| `csv_norm/ER6_SGRA_2017_096_lo_casa_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,027,197 | `1fcdd490abe7b8045898b14ff5e17321bf282eee670c8bd4d45fe9e2a233ccbf` |
| `csv_norm/ER6_SGRA_2017_096_lo_hops_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,053,304 | `5d509e3efe361fd1eab2e96ce55d9311e74df19ea4ce888370bdf2c80874fe61` |
| `csv_norm/ER6_SGRA_2017_097_hi_casa_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,092,954 | `6f79cd657851da9c203388200376e7eeb6bb21ad75235f338e1d7229f503cf33` |
| `csv_norm/ER6_SGRA_2017_097_hi_hops_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,247,937 | `44bf5fb7c1421425c468c7cddf3dad3240dd27e8fc4b8c44b3331b22ecfbed5e` |
| `csv_norm/ER6_SGRA_2017_097_lo_casa_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,257,848 | `f7f3b3d292432db74b2ef47d492e54fcf83b9058a7bad1da9c3a4d5db56b68b8` |
| `csv_norm/ER6_SGRA_2017_097_lo_hops_netcal-LMTcal-norm_StokesI.csv` | csv_norm | 1,419,016 | `4f85581f730cbc06db00caa646e17e9b3b1790dafcf3371394986be07be7abf1` |

**CORRECTED 2026-10-07 — full digests.** The SHA-256 column above was printed as 16-hex prefixes; it now carries the full values. Measured by extracting the pinned tarball (7,083,259 B, sha256 `709f322cd825669e1b30dacb3c9093f016ae3c931a19366b7b29f536ed0baebb`) and running `wc -c` and `shasum -a 256` on each of the 16 CSV files: 16/16 match the `inventory` array of `corpus/study-07/study07_ledger.json` (sibling repository `github.com/gaiaftcl-sudo/uum8dSolarResearch`, commit `ceeaf00`, 25,227 B, sha256 `6379448973bbefac78ff394d8db51a617457087b42c4187efcab83b77eaabd88`) in bytes and digest. Each full value begins with the prefix it replaces.

Full digests and per-file integer metrics live in `corpus/study-07/study07_ledger.json` in the research repository.

## What the corpus contains (machine summary)

Eight primary `csv/` strata (2 days × 2 bands × 2 pipelines). Observed envelope used to freeze the law:

| Pin | Integer |
|---|---|
| Short-baseline median amp min…max | 2,100,435 … 2,516,890 µJy |
| Long-baseline (`q` ≥ 4000 Mλ) median min…max | 103,266 … 135,455 µJy |
| Short/long ratio (parts per thousand) min…max | 18,581 … 21,168 |
| Closure-sector concentration min…max | 445 … 509 ppt |
| Scramble-null concentration max | 379 ppt |
| Min (real − null) concentration | 122 ppt |

This inventory is the 2017 EHT Stokes-I CSV set. ALMA CMZ slim filaments (cited 2026-08-24) are **not** in this tarball and have no SHA-256 row here. See the [charter](Study-07-SgrA-Milky-Way-Raw-Visibilities.md#cited-2026-08-24--alma-slim-filaments-in-the-cmz-not-a-court).

Back to [Study 07 charter](Study-07-SgrA-Milky-Way-Raw-Visibilities) · [Results](Study-07-SgrA-Milky-Way-Results) · [Registry](Study-07-SgrA-Milky-Way-Registry)
