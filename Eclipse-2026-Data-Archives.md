# The data archives — every source, exactly how to reach it

Everything the experiment consumes is public. This page records each archive's access mechanics — including the quirks we hit live, so no one re-discovers them — and the provenance ledger of every byte the substrate has actually ingested.

## Tier 1 — wired and live-verified (Stage 1–3)

### MIT Haystack **Madrigal** — the TEC backbone
- **Base:** `https://cedar.openmadrigal.org` (HTTPS only — plain http 301s). **No account**; every call carries an identification triple (`user_fullname`/`user_email`/`user_affiliation`) from `~/.gaiaftcl/helio_sources.toml`.
- **Discovery:** `getExperimentsService.py?code=8000` (World-wide GNSS TEC; Millstone Hill ISR is code 30). **Quirk #1 (measured):** the end bound must be *next-day 00:00* — an end bound of `23:59:59` intermittently returns an EMPTY experiment list.
- **Files:** `getExperimentFilesService.py?id=<exp>` — gridded vertical TEC is **kindat 3500** (`TEC binned 1 degree by 1 degree by 5 min`), category 1 = final (e.g. `gps240408g.002.hdf5`); line-of-sight TEC is kindat 3505 (Stage-4 material).
- **Extraction:** `isprintService.py` — ASCII always, never HDF5. **Quirk #2 (measured):** `parms` is a REPEATED query key (`parms=YEAR&parms=MONTH&…`), and filters percent-encode `=` and `,` (`filter%3Dgdlat%2C32%2C34`, `%20` between filters). Columns come back whitespace-aligned: `YEAR MONTH DAY HOUR MIN SEC GDLAT GLON TEC DTEC`, 5-minute bins stamped at ~hh:mm:30.
- **Quirk #3 (measured):** isprint scans the ENTIRE day file server-side before the first byte — an eclipse-day file takes several minutes to first byte; the client runs a 900 s request timeout (120 s produced `-1001` timeouts).
- **Strategy (measured):** one scan costs the same whatever the filter, so fetch ONE bounding box over every wanted station per day and slice locally — 7 stations cost the same wall-clock as 1.
- Coverage: world TEC files reach back through 2003 (thinner receiver network in early years — recorded as such, each year's baseline kept to its own year).

### GFZ Potsdam **Kp** — the quiet/disturbed gate
- `https://kp.gfz.de/app/json/?start=<day>T00:00:00Z&end=<day>T23:59:59Z&index=Kp` (the old `kp.gfz-potsdam.de` host 301s here). Eight 3-hour values per UT day, keyless JSON. Drives the pre-registered **max Kp ≤ 4** quiet rule for every baseline day.

### USGS **Geomagnetism web service** — magnetometers
- `https://geomag.usgs.gov/ws/data/?id=BOU&format=json&elements=H&sampling_period=60&starttime=…&endtime=…` — keyless JSON (`times[]` + per-element `values[]` with nulls for gaps). 1-minute H component; the Stage-3 capture channel.

### NOAA SWPC — the real-time nowcast
- `https://services.swpc.noaa.gov/json/planetary_k_index_1m.json` — 1-minute estimated planetary K, keyless. `eclipse-watch` reads it every pass; **est Kp ≥ 5 = the storm pivot**.

### NASA GSFC — Besselian elements
- `https://eclipse.gsfc.nasa.gov/SEbeselm/SEbeselm2001/SE<YYYY><Mon><DD>[T|A]beselm.html` — the element polynomials embedded verbatim in the substrate (fingerprints: 2017 `via allEclipseIDs`, 2024 `17af652a628dc38e`, 2026 `f9f9f8eebf7ed0cc`). Note: eclipsewise.com and theskylive.com block programmatic fetch (403); the GSFC tables do not.

## Tier 2 — documented for Stage 4 (the deep retrospective)

| Archive | What | Access | Registration |
|---|---|---|---|
| **NASA CDDIS** | 1 Hz RINEX (15-min Hatanaka+gzip granules, ~285 sites, ~25 GB/day; consolidated to tars after 6 months) | `https://cddis.nasa.gov/archive/gnss/data/highrate/YYYY/DDD/HH/` | **Earthdata login** (free) |
| **EarthScope/GAGE** | NOTA high-rate + NTRIP real-time (1 Hz BINEX/RTCM) | archive + `rtgps@earthscope.org` for caster creds | free registration |
| **ESA Swarm** | MAGx_LR 1 Hz / MAGx_HR 50 Hz vector field, EFIx_LP 2 Hz plasma, TEC products (CDF) | VirES `https://vires.services` / `swarm-diss.eo.esa.int` | **ESA EO** (~2 working days) |
| **UCAR CDAAC** | COSMIC-2 `ionPrf` electron-density profiles (netCDF, Abel-inverted, 6 satellites) | `https://data.cosmic.ucar.edu/gnss-ro/cosmic2/` (DOI 10.5065/t353-c093) | free (some products) |
| **GIRO/DIDBase** | 64 ionosondes, 42 real-time (minutes latency), foF2/TID diagnostics | `https://giro.uml.edu/didbase/` | free (rules-of-road ack) |
| **SuperMAG** | >600 baseline-corrected magnetometers, 1-min uniform + indices | `https://supermag.jhuapl.edu/` | free registration |
| **NASA OMNIWeb** | 1-min bow-shock-nose IMF/plasma + Dst/AE/SYM-H, 1995→ | `https://omniweb.gsfc.nasa.gov/` | none |
| **WDC Kyoto** | Dst (the storm-intensity canon) | `https://wdc.kugi.kyoto-u.ac.jp/dstdir/` | none |
| **IRIS/EarthScope DMC** | infrasound/seismic miniSEED (TA 40 Hz BDF channels) | FDSN `https://service.iris.edu/` | none |
| **IGS real-time** | NTRIP correction streams | `caster.cddis.eosdis.nasa.gov`, `products.igs-ip.net` | free registration |

Registrations are **account signups**; none block the current pipeline.

## The provenance discipline

Every fetched artifact lands as a row in `helio_ingest_provenance` carrying the **SHA-256 of the raw fetched bytes**, the exact request URL, the source file path inside the archive, the row count that survived quantization, and the fetch timestamp. Every sample row in `helio_series_samples` points back to its provenance row. Same-scan slices share the same SHA — visible below.

**CORRECTED 2026-10-07 — the pair corpus the frozen law reads was not pinned on this page.** Measured with `wc -l`, `wc -c` and `shasum -a 256`: `~/.gaiaftcl/franklin/eclipse-fossils.jsonl` is 94 rows, 677,805 B, sha256 `0dc752bbd5b3c8e9aec94f71fb6f97dc32e92b95b5888f836635b423ffd9638f` (82 historical rows plus 12 rows on the 2026-08-12 geometry: 4 measured 2026-08-12, 8 controls measured 2026-07-16 and 2026-08-05). It lives on the steward disk; committing it is what lets a second observer fetch these bytes.

**CORRECTED 2026-10-07 — the scan digests below are printed in full (64 hex), replacing the 12-hex prefixes the renderer wrote.** Each full value was read from the ledger with `sqlite3 -readonly substrate.sqlite "SELECT day_iso, content_sha256, sum(row_count) FROM helio_ingest_provenance WHERE source='madrigal' GROUP BY day_iso"`; every one begins with the prefix it replaces, each UT day in the table carries exactly one digest, and each day's `sum(row_count)` equals the vTEC-bin count in its row. The `GAIA` block is otherwise the historical renderer output described on the [Overview](Eclipse-2026-Overview).

<!-- GAIA:BEGIN ingest-ledger -->
| UT day | Stations sliced | vTEC bins | Scan SHA-256 | Max Kp (exact; the index steps in thirds) | Class |
|---|---|---|---|---|---|
| 2003-10-29 | 7 | 1860 | `145dc2eaf8ca504256ce624ef5af145e3e591b8085f525af70c12b157ed20ff0` | 9 | DISTURBED |
| 2003-10-30 | 7 | 1816 | `abaf5f22591e0aa06c22fd31c6741c1b7786dd2c75208471f3a704afbd2299ed` | 9 | DISTURBED |
| 2017-07-25 | 5 | 1440 | `1a8590fab838aa6bf08d4c7a81a15cbc230aba7c75e728d1314b0beedfbab1a9` | 3 | quiet |
| 2017-08-14 | 5 | 1440 | `1cc6b02e6c84f621d37d7d29a5d791ccf1683861508c7885222717a9607c22e6` | 2 | quiet |
| 2017-08-21 | 5 | 1440 | `1d94e38b4b4d0254c7fdc5660a3600a7a6ec1b9539a998b26081705eabd643d0` | 3 | quiet |
| 2017-08-28 | 5 | 1440 | `7c195648907e24aaf939ee77d9004d1e8103a4150ac91bea650e498219fab46e` | 2/3 | quiet |
| 2023-09-17 | 4 | 1152 | `37f0b808236e58f4c9f766dc544497918439831d7a94c29b6f99e1b29a11a45d` | 10/3 | quiet |
| 2023-09-30 | 4 | 1152 | `86df55f9289f4edb27f53d20bf9bffd46653acdbb7942d520e3e2a6b5ebea9fc` | 7/3 | quiet |
| 2023-10-02 | 4 | 1152 | `aa254ad157b2df2c806bf5ac596cd3e061f9d4d93334d6b4e5433ed4984161fe` | 3 | quiet |
| 2023-10-07 | 4 | 1152 | `11079644ae38db21ef5bef50664db90937d7c18c814cc9ade747be5a6bc8ada4` | 5/3 | quiet |
| 2023-10-14 | 4 | 1152 | `a5cc83d231c87fd747ff4be301eb565be937720206cce1a5e9414a400283c9f7` | 3 | quiet |
| 2023-10-21 | 4 | 1152 | `9cd98d7d699c7e4efdab4a5200aff88926d345b81cf8452f487c3462d6a618b1` | 5 | DISTURBED |
| 2024-03-12 | 7 | 2016 | `881948be8b5619e19c8859946fc1b927c335262dfa044603161131dcdff760e0` | 7/3 | quiet |
| 2024-04-01 | 7 | 2016 | `3c4eb2649f94ee4d7bc58662fbca63250400e72a7eebb126e7c8cc49a23a8c78` | 11/3 | quiet |
| 2024-04-08 | 7 | 2014 | `7f36c28f7ab61ec3fa509309ec13b6aeb2af79962b10dfa71339bf41dcb3740c` | 10/3 | quiet |
| 2024-04-15 | 7 | 2016 | `d09d2dcafe16ac2d8943508d1822bfdf2d28a78270461a646a540e955924b7e4` | 8/3 | quiet |
| 2024-05-10 | 7 | 2013 | `eb16ca1b2801e0a95f5b5b95c0c2cbc20cb12886ea27e18597cdc901b2fc88ee` | 26/3 | DISTURBED |
| 2024-05-11 | 7 | 2012 | `dc0c9c4b4a4ce32f71ed330f96cb343a6535c0c922c3f3629c93401e1a9c83eb` | 9 | DISTURBED |

*One Madrigal world-file scan per day, sliced per station locally; SHA-256 over the raw fetched bytes. Generated from `helio_ingest_provenance` + ledger Kp.*
<!-- GAIA:END ingest-ledger -->

## Quantization registry (the single float→int crossing)

| Quantity | Unit stored | Scale | Where it comes from |
|---|---|---|---|
| `vtec` | milliTECU | ×1000 | Madrigal gridded TEC (lower-median fold per second across grid cells) |
| `kp` | Kp tenths | ×10 | GFZ definitive/nowcast |
| `kp_est` | Kp hundredths | ×100 | SWPC 1-minute nowcast |
| `mag_h` | milli-nT | ×1000 | USGS observatory H |
| `isr_ne` | 10⁹ m⁻³ | ÷10⁹ | Millstone Hill ISR (Stage-4) |
| obscuration | ppm of disk area | ×10⁶ | substrate Besselian calculator |
| contacts | whole seconds UT | — | substrate Besselian calculator |

Round-half-even, `IngestQuantizer` is the only crossing, non-finite values stay absent (never a fake zero), and nothing downstream of the store ever touches a float (Constraints 3/5).
