# Study 19 — Combinatorial State Space: 5-Player Go First Dice

**Status: LAW FROZEN + LIVE CLAIM — 2026-08-24 · Meyer 2023 5×d60 CALORIE**  
**Program:** [Language-games study board](Language-Games-Study-Board) · [Study 11 Ehrhart](Study-11-Ehrhart-Volume-Shear) · [Study 12 chance](Study-12-Quantum-Parallel-Repetition-Shear)

| Surface | URL / key | Grade |
|---|---|---|
| Claim UI | https://affine.earth/language-game/study-19-gofirst.html | POST `gofirst` ingest |
| IDE | https://affine.earth/language-game/ide.html#gofirst-dice | hash loads the cited faces and POSTs |
| Look | https://affine.earth/language-game/#researcher | GET only |
| Court | `POST /language-invariant/game/gofirst/ingest` | `die_a`…`die_e` + `cited_id` + `perm_num`/`perm_den` · source+role |
| Affine story | https://affine.earth/language-game/#story/Study-19-Go-First-Dice | this charter |
| GitHub | https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki/Study-19-Go-First-Dice | door |

The court **verifies** a presented N=5 face tuple against the cited published fixture: five dice of 60 strictly increasing integer faces, equal face for face to the Meyer 2023 lists, no face value shared between two dice (300 distinct integers). When `perm_num` / `perm_den` are presented it checks that ratio equals `1/120` by cross-multiplication (`a·d < c·b` false both ways) — the same law as `GaiaFTCLCore.Rational` and GET `/language-invariant/rational/boundary`. It verifies the presented tuple in one pass (LAW 4 / LAW 9).

Seal path: event-sourced — the seal refuses what the constructor refuses, and a decode on any peer runs the same predicate. GET `/language-invariant/eisenstein/seal` is the decode-path sibling.

**Integration payload:** the published N=5 face configuration as a checkable integer tuple. A presented uniformity is exact `1/120` (`perm_num=1`, `perm_den=120`); a decimal such as `0.008333` is refused as `REFUSED_FLOAT`.

CORRECTED 2026-10-07 — this page said the court maps 120 orderings as exact rationals, prunes a traversal and runs an exact discrete optimisation, and that every WIN checks `1/120`. The court does none of the first three. At HEAD 845c3dde2 every WIN carried `uniformity` `1/120` and named the `1/120` check even when no `perm_num` / `perm_den` was presented (measured on hel-00 and nbg-03); the ratio is checked only when presented. A paragraph about other solvers is removed.

---

## Integer keys

| Key | Kind | Rule |
|---|---|---|
| `die_a`…`die_e` | Int64 lists | five published 60-face lists, strictly increasing |
| `cited_id` | exact token | `meyer-2023-5d60` |
| `n_players` | Int64 | 5 |
| `face_counts` | Int64 list | `[60,60,60,60,60]` |
| `perm_num` / `perm_den` | Int64 | exact Rational `1/120` via `!(p<t) && !(t<p)` |
| `source` + `role` | required | empty source → HTTP 400 `REFUSED_UNATTRIBUTED` |

IEEE payload (`0.008333`, `1.5`) → HTTP 400 `REFUSED_FLOAT`.

---

## Cited published fixture (not invented)

**Paul Meyer (2023)** — permutation-fair five 60-sided dice. Faces transcribed 2026-08-24 from [Wikipedia: Go First Dice](https://en.wikipedia.org/wiki/Go_First_Dice). Source pin (`GoFirstDiceCourt.sourcePin`, fetched 2026-10-07): raw wikitext of revision oldid 1314124259, `https://en.wikipedia.org/w/index.php?title=Go_First_Dice&oldid=1314124259&action=raw`, 8,212 B, sha256 `1e6bb9ab28ed3a83cf559711fe070fdd66451a40f16c8977bcd7846418d6791c`; its "Numbers on each 60-sided die" table equals the five lists below face for face.

Problem paper (states the N=5 question and two other constructions): Ford, Grime, Harshbarger, Pollock, *Go First Dice for Five Players and Beyond*, Recreational Mathematics Magazine 10(17) 2023, [DOI 10.2478/rmm-2023-0004](https://doi.org/10.2478/rmm-2023-0004). Harshbarger’s mixed d20+d36+2×d48+d54 construction is cited there and on [ericharshbarger.org/dice/go_first_dice.html](http://www.ericharshbarger.org/dice/go_first_dice.html). This court seals the **complete public integer lists** (Meyer 5×d60).

Five dice × 60 faces = 300 integers. Tiny.

Die A: `1 10 19 20 21 22 39 40 41 42 51 60 61 62 71 80 81 90 99 100 109 118 119 120 121 122 123 132 133 150 151 168 169 178 179 180 181 182 183 192 201 202 211 220 221 230 239 240 241 250 259 260 261 262 279 280 281 282 291 300`

Die B: `2 9 13 16 25 28 33 36 45 48 52 59 65 68 72 79 85 86 94 95 101 108 112 115 126 129 134 141 145 146 155 156 160 167 172 175 187 188 196 197 203 210 212 219 225 226 234 235 244 247 251 258 266 267 274 275 283 290 294 297`

Die C: `3 8 12 17 24 29 32 37 44 49 53 58 64 69 73 78 83 88 92 97 102 107 111 116 125 130 135 140 143 148 153 158 161 166 171 176 185 190 194 199 204 209 213 218 223 228 232 237 243 248 252 257 264 269 272 277 284 289 293 298`

Die D: `4 7 11 18 26 27 34 35 43 50 54 57 63 70 74 77 84 87 93 96 103 106 110 117 127 128 137 138 142 149 152 159 163 164 173 174 184 191 195 198 205 208 214 217 224 227 231 238 245 246 254 255 263 270 271 278 286 287 295 296`

Die E: `5 6 14 15 23 30 31 38 46 47 55 56 66 67 75 76 82 89 91 98 104 105 113 114 124 131 136 139 144 147 154 157 162 165 170 177 186 189 193 200 206 207 215 216 222 229 233 236 242 249 253 256 265 268 273 276 285 288 292 299`

Checks on WIN: cited-tuple match · face-count 60 · strictly increasing · no-tie (300 distinct) · the `1/120` rational only when `perm_num` / `perm_den` are presented. **5! is not enumerated.**

---

## Example POSTs

**WIN** (cited faces + exact 1/120):

```json
{"source":"researcher","role":"combinatorist","cited_id":"meyer-2023-5d60","n_players":5,"perm_num":1,"perm_den":120,"die_a":[1,10,19],"…":"full 60-face lists on the claim UI"}
```

**REFUSED_FLOAT**

```json
{"source":"researcher","role":"combinatorist","cited_id":"meyer-2023-5d60","perm_den":0.008333}
```

**REFUSED_UNATTRIBUTED**

```json
{"source":"","role":"combinatorist","cited_id":"meyer-2023-5d60","perm_num":1,"perm_den":120}
```

**REFUSED_CITED_MISMATCH** — any face not on the Meyer 2023 lists.

File-only HTML is not the court. **LIVE CLAIM** only if apex POST HTTP 200 WIN. Until the membrane binary carries `gofirst`, the claim page says **unknown game_id / DARK**.

---

## What this page does

- Verifies the presented Meyer faces
- Writes the uniformity as the exact rational 1/120
- Keeps OPEN 03 / 05 / 08 open and Studies 16–18 as they are

Swift: `cells/xcode/Sources/InvariantCompiler/GoFirstDiceCourt.swift` · domain `gofirst` in `LatticeDomainIntegration.swift`.
