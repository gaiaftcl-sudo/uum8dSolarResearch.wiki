# Study 20 — Rife light and sound (integer test claim)

**Status: LAW FROZEN + LIVE CLAIM — 2026-08-25 · test claim, not efficacy**  
**Program:** [Language-games study board](Language-Games-Study-Board) · [Discoveries by user](Discoveries-By-User)

| Surface | URL / key | Grade |
|---|---|---|
| Claim UI | https://affine.earth/language-game/study-20-rife.html | POST `rife` ingest |
| IDE | https://affine.earth/language-game/ide.html#rife-frequency | integer Hz and/or nm |
| Look | https://affine.earth/language-game/#researcher | GET only |
| Court | `POST /language-invariant/game/rife/ingest` | `hz` and/or `nm` · source+role |
| Affine story | https://affine.earth/language-game/#story/Study-20-Rife-Frequency | this charter |
| GitHub | https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki/Study-20-Rife-Frequency | door |

Walk: tap **440 Hz ISO 16 A440** → WIN — [Low-friction user flows](Low-Friction-User-Flows#rife--test-claim). A raw request body carrying the text `432.0` answers `REFUSED_FLOAT` on the ingest path (curl example below).

CORRECTED 2026-10-07 — this line said the claim page's **Refuse example** returns `432.0` `REFUSED_FLOAT`. The page builds `{ hz: 432.0 }` in JavaScript and sends `JSON.stringify` of it, which writes `{"hz":432}` because a JavaScript number has no separate `.0` form; that body answered `lattice_court` verdict WIN, `integer_frequency_claim_accepted`, `hz` 432, on 9/9 cells over two rounds. The refusal holds only for a body whose bytes carry `432.0`.

This study has a court. It is **not OPEN**. OPEN stays 03 / 05 / 08.

**Affine grades cited integers.**

---

## What was fetched this hour

[Wikipedia: Royal Rife](https://en.wikipedia.org/wiki/Royal_Rife) (GET 2026-08-25; pinned as `RifeFrequencyCourt.royalRifePin`: raw wikitext oldid 1368986585, 17,657 B, sha256 `5d1267d6758e9872d925ac6fa1982d766e4c7861540c4c12c444625ffd5732f7`, fetched 2026-10-07) describes microscopes and an “oscillating beam ray.” It **does not publish an integer Hz/nm table**. None is invented.

The court therefore accepts **any integer** `hz` and/or `nm` with `source`+`role` and seals CALORIE as `integer_frequency_claim_accepted`. Wiki label: **test claim, not efficacy**.

Optional cited fixture (published integers, attributed):

| cited_id | Integer | Source |
|---|---|---|
| `iso16-a440` | **440 Hz** | [Wikipedia A440](https://en.wikipedia.org/wiki/A440_(pitch_standard)) · ISO 16:1975 concert pitch |
| `visible-spectrum-380nm` | **380 nm** | [Wikipedia Visible spectrum](https://en.wikipedia.org/wiki/Visible_spectrum) — typical human-eye short bound |
| `visible-spectrum-750nm` | **750 nm** | same page — typical human-eye long bound |

Source pins (raw wikitext of the revision in effect on 2026-08-25, fetched twice with identical bytes on 2026-10-07; recorded per row in `RifeFrequencyCourt.citedFixture` and returned as `cited_source_*`): A440_(pitch_standard) oldid 1368304281, 8,634 B, sha256 `5104d26d7de499b48df5008af1fdae0bcb4caf763546ec1da0db2960ec96ba31`; Visible_spectrum oldid 1368627592, 37,711 B, sha256 `23f044bb891eb886d830d337a64f9e0e7a96cad0f9f283bc251ef954bf774115`.

Electronics Australia (1998) measured one marketed device at *about* 40 kHz. The court key is an integer on the fixture, and “about” is refused.

---

## Integer keys

| Key | Kind | Rule |
|---|---|---|
| `hz` | Int64 | positive integer when present |
| `nm` | Int64 | positive integer when present |
| `cited_id` | optional token | must match a fixture row if presented |
| `source` + `role` | required | empty source → HTTP 400 `REFUSED_UNATTRIBUTED` |

IEEE payload (`432.0` in the request bytes) → HTTP 400 `REFUSED_FLOAT` on the ingest path.

---

## Example POSTs

**WIN** (cited 440 Hz):

```json
{"source":"researcher","role":"researcher","hz":440,"cited_id":"iso16-a440"}
```

**WIN** (any integer Hz with source+role, not on the fixture):

```json
{"source":"researcher","role":"researcher","hz":727}
```

**REFUSED_FLOAT** (send these bytes as written, for example with `curl --data`; a JavaScript `JSON.stringify` writes `432`)

```json
{"source":"researcher","role":"researcher","hz":432.0}
```

**REFUSED_UNATTRIBUTED**

```json
{"source":"","role":"researcher","hz":440}
```

File-only HTML is not the court. **LIVE CLAIM** only if apex POST HTTP 200 WIN.

---

## What this page does

- Grades cited integer Hz and nm against the fixture
- Keeps OPEN 03 / 05 / 08 open

Swift: `cells/xcode/Sources/InvariantCompiler/RifeFrequencyCourt.swift` · domain `rife` in `LatticeDomainIntegration.swift`.
