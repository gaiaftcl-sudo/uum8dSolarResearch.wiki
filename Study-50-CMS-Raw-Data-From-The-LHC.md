# Study 50 — CMS Raw Data from the LHC, Read Exactly

> In March 2011 the Large Hadron Collider at CERN smashed protons together, and the CMS detector wrote down everything it saw. CERN made those recordings public, byte for byte. **Study 50 lets anyone with a Mac open them and watch the collisions — as a documentary in seven chapters, as a hologram you can turn in your hands, computed in exact integers on your own machine.**
>
> **Press release:** [Study 50 — CMS's 2011 collision data, turning in your hands on a Mac](Study-50-CMS-Raw-Data-From-The-LHC)

## Run it yourself

1. Download the **Affine IDE** from [affine.earth/download](https://affine.earth/download/) — version 0.2.6.1 or later.
2. Open it and choose **Study 50 — the LHC's own data** in the studies list.
3. Watch. The IDE reads the first file straight from CERN and the story begins on its own.

Take the controls whenever you like: **◀ ▶** step one collision, **◀ file / file ▶** move through the corpus, **LIVE** follows the stream again, **Turn / Slide / Zoom** move the hologram (drag, shift-drag, scroll). There is nothing else to install, no account, no GPU, and nothing is kept on your disk except the integers the study finds.

## What you are watching

![One proton collision from 21 March 2011, drawn in the Affine IDE from CMS RAW bytes](images/study-50-collision-hologram.png)

The canvas is CMS itself, drawn as a hologram: the pixel layers at the centre, the silicon strip tracker, the crystal calorimeter (ECAL), the hadron calorimeter (HCAL), the 3.8-tesla magnet and the muon chambers seven metres out. Two gold bunches of protons fly in along the beam and meet in the middle. Then the detector answers, from the inside out:

- **cyan points** — every pixel that registered charge in that collision, placed where its chip sits inside CMS;
- **emerald paths** — the tracks of charged particles: three hits, one on each pixel layer, that line up the way a particle curling out through the magnet lines up; drawn on, dimmer, along the curve their own bend implies;
- **the glow** of each part of the detector — how much it had to say about this collision, in bytes.

The canvas switches between three views of the same collision — from the side, and these two, which complete the picture in space and time:

- **Down the beam** — the view physicists read collisions in: looking straight along the beam pipe at the three pixel rings, every hit around the beam spot, and each track as the curve the magnet bends it into. A switch moves between the pixel layers close up and the whole silicon tracker.
- **The LHC clock** — one turn of the LHC as a ring of 3,564 bunch slots, each drawn with how many collisions it has carried so far; the bunch trains stand out as spokes. This collision's slot is marked in gold; when its event record and its pixel boards disagree on the slot, the boards' slot is marked too, three slots away.

| down the beam | the LHC clock |
|---|---|
| ![Looking down the beam pipe: three pixel rings, hits, and tracks leaving the collision](images/study-50-down-the-beam.png) | ![The LHC clock: 3,564 bunch slots, busy slots as cyan spokes, this collision in gold](images/study-50-lhc-clock.png) |

Beside the canvas, two forms name every element on screen — its colour, what it is, and its value for this collision — and walk through the projection step by step as it plays, the step being drawn highlighted.

The chat beside the canvas tells the story chapter by chapter, with the numbers for the collision on screen.

## The seven chapters

**1 · The bytes.** In 2011 the LHC collided protons at 7 TeV, 3.5 TeV in each beam. CMS recorded run 160957 on 21 March 2011, and CERN publishes those recordings exactly as the detector wrote them: Open Data record 35, `/MinimumBias/Run2011A-v1/RAW`, DOI [10.7483/OPENDATA.CMS.I8HN.DF32](https://doi.org/10.7483/OPENDATA.CMS.I8HN.DF32), free to use (CC0) — 71 files, 248,789,344,017 bytes, 1,913,190 recorded events. These are the LHC's ordinary collisions — the record calls them *soft-QCD events*, kept for the presence of low-energy particles, not for anything rare. Affine fetches each file from CERN in 16 MiB pieces, keeps none of it, and checks every byte against the checksum CERN publishes.

**2 · The container.** The file is ROOT, the container format of particle physics: a chain of compressed records. One record holds one collision's complete readout; a second stream holds each collision's own event record — run, luminosity section, event number, time, LHC orbit and bunch slot. Affine opens it with its own decompressor — no ROOT library, no CMS software — and checks every compressed block against its own checksum.

**3 · The crossing.** The LHC's beams circulate in opposite directions; each turn of the ring has 3,564 bunch slots, and where a slot holds a bunch from each beam, the bunches cross at the centre of CMS. The first collision of the first file carries the timestamp **2011-03-21 03:09:05.121034 UTC** in its event record, on orbit **175,639,113**, in bunch slot **2,705**. Its event record and its pixel boards' own headers carry the slot independently, and they agree. Affine places every collision on the clock axis *C4 = (run, luminosity section, orbit, bunch slot)* — four integers, as recorded.

**4 · The detector answers.** A collision is read out by up to 1,024 boards — pixel, strip tracker, preshower, ECAL, HCAL, the muon chambers and the trigger. Every board opens with the same header and closes with a trailer that states its own length. Affine checked every one: across the first file's 16,915 collisions, **10,588,790 board readouts (626 boards in every collision), none broken** — one ECAL readout flagged its own checksum, and was counted.

**5 · The innermost layer.** The pixel tracker sits 4.4, 7.3 and 10.2 cm from the beam, with two disks at each end: 15,865 chip entries in CMS's cabling table, each chip a grid of 80 × 52 pixels. A pixel reports only when the charge in it crosses a threshold. Affine places each hit where its chip sits — using CMS's own published cabling table and chip-to-module map — and bonds neighbouring hits (same chip, row and column each within one) into clusters. Then it finds the paths: three clusters whose angle around the beam and distance along it both grow in step with the radius. Their lines meet the beam at one point — **where along the beam that collision happened**, typically a few centimetres from the centre of CMS.

**6 · Every crossing.** Over the whole stream two kinds of crossing appear. Across the first five files, **138 of the 3,564 bunch slots carry 93,110 of the 120,742 collisions**, and there a crossing lights up **2,850 pixels on average; at every other slot, 60**. The busy slots are where collisions happened; at the others the detector sees almost nothing. That is the LHC's bunch pattern, read straight out of the detector. And one quiet fact that only the whole stream reveals: in about 3 % of crossings the event record's bunch slot is **exactly 3 lower** than the slot in the pixel boards' headers — in 3,854 of 120,742 collisions over five files, always 3, never any other amount.

**7 · The seal.** Every file ends in a seal — a SHA-256 over the census Affine writes — and a second seal over its index of collisions. Anyone who downloads the IDE and runs Study 50 reads the same bytes from CERN and must arrive at the same seals. The answer does not depend on whose computer runs it.

## What Affine is, and what it just did

Affine is an **exact-integer substrate**. In this study that means:

- **The data is the detector's own.** Nothing between you and CERN's bytes but integer arithmetic: no physics model, no CMS software, no ROOT library, no floating-point number anywhere on the data's path.
- **Every byte is pinned.** Each file is checked against the Adler-32 checksum CERN publishes, then sealed with SHA-256.
- **Every refusal has a name.** A hit at an address a chip does not have, a board whose length disagrees with itself, a record that does not close — each is counted and named, never smoothed away.
- **Nothing is stored.** The study streams each 2–3 GB file, keeps an index of where every collision's bytes live in CERN's file, and can fetch any one of them again with a single request.
- **What the raw data does not carry, it let the data decide.** Which way each pixel module faces is not in the raw bytes (CMS keeps it in its geometry description). Affine tried each possibility and kept the one under which the most tracks agree on a single collision point — checked on collisions it had not used to choose (165 → 402).

## The results, file by file

| file | collisions | pixel hits | clusters | census seal | index seal |
|---|---:|---:|---:|---|---|
| `7AEB2818…` | 16,915 | 36,088,470 | 9,374,091 | `fb007f85c22e10e6…` | `dacdd4a526f3187c…` |
| `02FD18E5…` | 25,734 | 57,360,147 | 14,872,039 | `7f77ad5b24f2f18b…` | `a9ea27fa73e25e4b…` |
| `0E402934…` | 25,769 | 57,038,442 | 14,793,073 | `12e5f812b19965fe…` | `40f20f5ca86dab1e…` |
| `107A864F…` | 26,809 | 60,589,436 | 15,780,658 | `4c9bbe2129857e34…` | `089577a5f1e7338d…` |
| `00CD8D3F…` | 25,515 | 56,033,401 | 14,519,333 | `275fe293447d70d7…` | `15271a1c9823efcd…` |

Every event record in these five files joined its collision (120,742 of 120,742). The table grows as the study reads on.

## Next: from paths to particles

The emerald paths show where charged particles went. Turning each path's bend into a momentum, and momenta and calorimeter energies into the masses of what was made, needs two more published ingredients: the detector's alignment and its calibration, both kept in CERN's conditions database for this run (global tag `FT_53_LV5_AN1`). That is the next tier of this study — and the same exact-integer law will carry it.

## Evidence, graded

| claim | grade | where it is shown |
|---|---|---|
| every byte matches CERN's published checksum | MEASURED | the journal of each file; the Adler-32 check refuses otherwise |
| census and index seals reproduce on any machine | MEASURED (one machine so far) | the seals above; the law runs the same integers everywhere |
| 10,588,790 board readouts in file 1 (626 per collision), none broken; one ECAL CRC flag | MEASURED | file 1's census |
| first collision's event record: stamped 2011-03-21 03:09:05.121034 UTC, orbit 175,639,113, slot 2,705 | MEASURED | the event record, decoded byte by byte; also a self-test vector |
| record slot = pixel slot − 3 in 3,854 of 120,742 collisions, never another offset | MEASURED | the slot-offset count in each file's tally |
| 138 busy slots hold 93,110 of 120,742 collisions; 2,850 vs 60 pixel hits per collision | MEASURED | the per-slot counts in each file's tally |
| hits placed in CMS by the published cabling and layout | DERIVED (barrel to ~1 mm, endcap ~1 cm) | the geometry law; module orientation chosen on held-out collisions |
| tracks, and where along the beam each collision happened | DERIVED | aligned triplets; 402 of 1,815 held-out triplets meet within 3 mm of their collision's point |
| momenta and masses | NOT YET | needs alignment and calibration — the next tier |

## Sources

- CMS Collaboration, *CMS RAW data, /MinimumBias/Run2011A-v1/RAW*, CERN Open Data Portal, record 35, DOI [10.7483/OPENDATA.CMS.I8HN.DF32](https://doi.org/10.7483/OPENDATA.CMS.I8HN.DF32) (CC0).
- CMSSW_5_3_X sources (Apache 2.0): `FEDNumbering.h`, `fed_header.h`, `fed_trailer.h`, `PixelDataFormatter.cc`, `FrameConversion.cc`, and the pixel cabling table `pixelToLNK.ascii`.
- CMS Collaboration, *The CMS experiment at the CERN LHC*, JINST 3 S08004 (2008) — the detector's layout and dimensions.

## The release note of 2 October 2026

MERGED 2026-10-14 — this section was the page `Study-50-Release` ("CMS's 2011 Collision Data, Turning in Your Hands on a Mac"); that address now points here.

**Study 50 reads raw CMS data from CERN in exact integers, seals each file it reads, and invites CERN and the CMS collaboration to validate its meaning.**

**Released with Affine IDE 0.2.6.1 · 2 October 2026**

A Mac. The CMS detector's own raw bytes from the Large Hadron Collider in 2011, streamed from CERN's public Open Data portal. Real proton-proton collisions at 7 TeV, their pixel hits placed inside a drawing of CMS that turns in your hands. Exact integers throughout: no floating-point number touches the data.

That is Study 50 in the Affine IDE, a free native macOS app in Swift 6.4. No account, no GPU, nothing installed besides the IDE, nothing stored on disk except the integers the study finds.

![One proton collision from 21 March 2011, drawn in the Affine IDE from CMS RAW bytes: cyan pixel hits at the centre, green tracks curling out through the detector layers](images/study-50-collision-hologram.png)

*One collision from 21 March 2011 (7,537 pixel hits, 77 tracks), drawn in the Affine IDE from the CMS RAW bytes. Cyan: pixel hits. Green: tracks, and their curves continued in the magnet. Outline after CMS's published dimensions, not to scale.*

### What you see

The IDE tells it as a documentary in seven chapters, from *The bytes* to *The seal*. The first collision of the first file is stamped 2011-03-21 03:09:05.121034 UTC in its event record, in bunch slot 2,705.

In the animation, gold bunches fly in along the beam and the detector answers from the inside out, ordered by radius for the eye (the pixel detector assigns every hit to one 25 ns bunch crossing). Each part glows by the bytes it sent: data volume, not energy. Pixel hits land where their chips sit, located by CMS's published cabling table (1,308 readout links, 15,865 chip entries), its chip-to-module map and layer radii of 4.4, 7.3 and 10.2 cm; in the first 460 collisions, 24 of 934,687 hits had no table entry. Placement is unaligned: barrel to about a millimetre, endcap about a centimetre.

The emerald tracks are aligned triplets, the pattern a charged particle leaves travelling out from the beam: one cluster per barrel layer, angle around the beam and distance along it growing in step with the radius. Each extends, dimmer, along a helix that continues its bend in CMS's 3.8 T field, drawn from unaligned clusters: an illustration of the path, not more hits and not a momentum. Extended back, the tracks gather on the beam line at the study's estimate of where the protons met.

Turn, slide and zoom the hologram; the form controls pick a chapter, step a collision or a file, or follow LIVE. The canvas shows the same collision three ways: from the side; *down the beam*, the three pixel rings seen along the beam pipe with every hit and track, out to the whole silicon tracker; and *the LHC clock*, one turn of the LHC as a ring of 3,564 bunch slots, the busy ones standing out, this collision's slot in gold and the pixel boards' slot marked when it differs. Beside it, two forms name every element on screen, with its colour and its value for this collision, and walk through the projection step by step as it plays.

![Study 50 in the Affine IDE: chapters and controls above the collision hologram, two forms beside it describing every element and every step](images/study-50-ide.jpg)

One collision, the 2,700th in file 2: 2011-03-21 04:42:13.809764 UTC, luminosity section 910, event 488,465,760. It left 7,537 pixel hits, 1,964 clusters and 77 tracks, and 626 readout boards sent data (CMS numbers its boards in a space of 1,024 identifiers). Its tracks reach the beam line about 1 mm from the centre of CMS (z = −1 mm) in the study's unaligned geometry, where barrel placement holds to about a millimetre. Over the 276 of the first 460 collisions with more than 800 pixel hits, that point's median is −2 mm, with quartiles at −35 and +33 mm.

### What the data said

**The LHC's bunch pattern, in the pixels.** Across the five files sealed so far, 138 of the 3,564 bunch slots carry 93,110 of the 120,742 recorded events. At those slots an event lights up 2,850 pixels on average; at every other slot, 60. The busy slots are where the bunches collided.

**A slot offset of exactly 3, in 3,854 events.** In 3,854 of the 120,742 events, the bunch slot in the event record is exactly 3 lower than the slot in the pixel boards' headers. Where they differ, it is by 3, never any other amount. Its cause is not read at this level of the data: it is a question for CMS.

### What Affine just did

No CMS software, no ROOT library: Affine wrote its own decompressor and decoder, reading the raw-data formats from CMS's published CMSSW 5.3 sources. It streams each 2–3 GB file by HTTP byte range, keeps none of it, and checks every byte against CERN's published Adler-32: file 1's 2,175,229,386 bytes give 71522280, equal to CERN's. File 1's 16,915 recorded events carry 10,588,790 readout-board records (one per board per event), every header and trailer checked, none broken. One ECAL board flagged its own checksum and was counted; 145 pixel hits at addresses a chip does not have were refused by name.

Across the five files, an exact integer test (neighbouring pixels on one chip, row and column each within one) bonded 267,109,896 pixel hits into 69,339,194 clusters, and all 120,742 event records joined their detector readout.

Each file ends in two SHA-256 seals, over its census and index. File 1's census seal, `fb007f85c22e10e676cca1ce60e21915989423a066f6e02d0a64a20dac56a19a`, reproduced byte for byte on a re-run, so far on one Mac; anyone who runs Study 50 reads the same bytes and must reach the same seals. The IDE's prover: 337 of 337 checks hold, 0 floating-point sites in the study's law.

Module orientation is not in the raw data, so Affine kept the one under which the most tracks agree on one collision point. On collisions held out of that choice, tracks agreeing within 3 mm rose from 165 of 862 to 402 of 1,815. CMS can check the choice against its own geometry.

Next tier: momenta, masses and particle identities, which need CMS's alignment and calibration (global tag FT_53_LV5_AN1) and reconstruction beyond the pixel layers, under the same exact-integer law.

### The invitation to CERN and the CMS collaboration

**What we offer.** The Study 50 law is open to CERN and the CMS collaboration for study: the Swift source of the decoder, placement, bonding and track tests, with the transcripts, seals and per-collision indexes, which locate each collision's bytes in CERN's file.

**How to validate it.** CMS's reconstruction of these events is public as CERN Open Data record 24; the code to repeat it is record 463. Match collisions on (run, luminosity section, event) and compare:

1. Affine's collision point along the beam against CMS's reconstructed primary vertices.
2. Affine's three-layer barrel tracks against CMS's tracks in the same part of the detector.
3. The -3 slot offset: tell us what it is.

> "Study 50 reads CMS's raw bytes exactly and seals what it finds. We are opening the law, its transcripts, seals and indexes to CERN and the CMS collaboration: we will allow them to study it and validate its meaning."
>
> — the founder of Affine.Earth

### Availability

Free in Affine IDE 0.2.6.1 for macOS: **[affine.earth/download](https://affine.earth/download/)**.

### About Affine.Earth

Affine.Earth is an exact-integer substrate. Every verdict is computed in integers and sealed, so it is the same on every machine. The Affine IDE is its native Mac client. **affine.earth**

### About the data

CERN Open Data record 35, `/MinimumBias/Run2011A-v1/RAW`, DOI 10.7483/OPENDATA.CMS.I8HN.DF32, license CC0. The CMS detector at the LHC recorded it in run 160957 in 2011: proton-proton collisions at 7 TeV (3.5 TeV per beam). The record describes them as soft-QCD events, selected for the presence of low-energy particles. The dataset is named MinimumBias: these are the LHC's ordinary collisions. The study's manifest covers 71 files and 248,789,344,017 bytes, and the record lists 1,913,190 recorded events. Neither CERN nor the CMS collaboration has endorsed or reviewed this work. Study 50 is Affine's own work, and this release is an invitation to CERN and the CMS collaboration, not a partnership.

