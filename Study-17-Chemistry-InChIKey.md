# Study 17 — Chemistry (InChIKey / CID)

**Status: LAW FROZEN + LIVE CLAIM — 2026-08-24 · CID 2244 CALORIE**  
**Program:** [Language-games study board](Language-Games-Study-Board) · [Study 16](Study-16-Disease-Type) · [Study 18](Study-18-Material-STD) · [Known molecular discoveries](Known-Molecular-Discoveries)

| Surface | URL / key | Grade |
|---|---|---|
| Claim UI | https://affine.earth/language-game/study-17-chemistry.html | POST `chemistry` ingest |
| IDE | https://affine.earth/language-game/ide.html#chemistry-inchi | hash loads the fixture and POSTs |
| Look | https://affine.earth/language-game/#researcher · catalog already names CID 2244 | GET only |
| Court | `POST /language-invariant/game/chemistry/ingest` | `inchikey` + `cid` · optional `hbd`/`hba`/`lipinski_violations` |
| Affine story | https://affine.earth/language-game/#story/Study-17-Chemistry-InChIKey | this charter |
| GitHub | https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki/Study-17-Chemistry-InChIKey | door |

The win is the **verified bond** to a public compound identity. The court's keys are `inchikey` and `cid`; a `smiles` field answers `REFUSED_COOKBOOK`, and a decimal MW / logP field answers `REFUSED_FLOAT` on the ingest path.

Chemist door: [Discoveries by user](Discoveries-By-User) · IDE [`#chemistry-inchi`](https://affine.earth/language-game/ide.html#chemistry-inchi). Walk: tap **CID 2244** — [Low-friction user flows](Low-Friction-User-Flows#chemist--claim). Chemistry uses lattice frame proteins/frame: [How the IDE hologram works](How-the-IDE-Hologram-Works).

Fixture this hour (PubChem PUG): CID **2244** aspirin · **962** water · **702** ethanol · **5291** imatinib · **123631** gefitinib · **176870** erlotinib.

**Combinations** with a PDB id: [Combinations](Discoveries-By-User#combinations--small-molecule--protein) · [`#complex-pair`](https://affine.earth/language-game/ide.html#complex-pair) · [Study 14](Study-14-Protein-Lattice-Manifold). Two keys, not a dock.

**Manufacture contract:** CLASS `chemical` for CID 2244. [Manufacture contracts](Manufacture-Contracts).

---

## Goal

Name a molecule the way PubChem already names it: **InChIKey** (27-char standard) and **PubChem CID** as an integer. Optional sanctioned integers: `hbd`, `hba`, `lipinski_violations`. SOP-as-contract is this token. The recipe stays on disk.

---

## Integer / token keys

| Key | Kind | Rule |
|---|---|---|
| `inchikey` | exact token | `^[A-Z]{14}-[A-Z]{10}-[A-Z]$` |
| `cid` | Int64 | positive integer in the authored fixture |
| `hbd` `hba` `lipinski_violations` | Int64 | optional; `>= 0` |
| `source` + `role` | required | empty source → `REFUSED_UNATTRIBUTED` |

`logp`, `molecular_weight`, `combined_score` → HTTP 400 `REFUSED_FLOAT`. `smiles` → `REFUSED_COOKBOOK`. Both refusals are on the ingest path (`POST /language-invariant/game/chemistry/ingest`).

CORRECTED 2026-10-07 — this line did not name the door. On the MCP door, `math_court` copies only its listed argument keys into the court and drops the rest without a refusal: extra decimal fields sent to `math_court` chemistry answered CALORIE WIN on 18/18 calls across the nine cells, and the same tool dropped `smiles`, `logp`, `tpsa` and `confidence` before the court on the `rife` domain. Those measurements are of the binary served on 2026-10-07. A pending change hands `math_court` the whole arguments object as the court body, so the same extra decimal fields reach the float refusal on the MCP door as well; it reaches the cells with the next roll and is re-measured there.

---

## Authored fixture (6 rows, PubChem PUG)

| cid | inchikey | formula | fetch |
|---:|---|---|---|
| 2244 | BSYNRYMUTXBXSQ-UHFFFAOYSA-N | C9H8O4 | PUG cid/2244 (2026-08-24) |
| 962 | XLYOFNOQVPJJNP-UHFFFAOYSA-N | H2O | PUG cid/962 |
| 702 | LFQSCWFLJHTTHZ-UHFFFAOYSA-N | C2H6O | PUG cid/702 |
| 5291 | KTUFNOKKBVMGRW-UHFFFAOYSA-N | C29H31N7O | PUG cid/5291 Title=Imatinib (2026-08-25) |
| 123631 | XGALLCVXEZPNRQ-UHFFFAOYSA-N | C22H24ClFN4O3 | PUG cid/123631 Title=Gefitinib (2026-08-25) |
| 176870 | AAKJLRGGTJKAMG-UHFFFAOYSA-N | C22H23N3O4 | PUG cid/176870 Title=Erlotinib (2026-08-25) |

Affine already LOOKS CID 2244 on the molecular ledger. This court CLAIMS it.

Provenance: the 2026-08-24/25 PubChem PUG response bytes were not kept. Each row now carries a source pin — the PUG URL, its byte count and its sha256, from two identical fetches on 2026-10-07 — beside the row in `IndustryStandardCourts.swift` (`chemistryFixture`), and a WIN returns it as `cited_source_url` / `_bytes` / `_sha256` / `_fetched`.

---

## Example POSTs

**WIN**

```json
{"source":"researcher","role":"chemist","cid":2244,"inchikey":"BSYNRYMUTXBXSQ-UHFFFAOYSA-N","hbd":1,"hba":4,"lipinski_violations":0}
```

**REFUSED_FLOAT**

```json
{"source":"researcher","role":"chemist","cid":2244,"logp":2.9}
```

**REFUSED_UNATTRIBUTED**

```json
{"source":"","role":"chemist","cid":2244}
```

**REFUSED_NO_STD**

```json
{"source":"researcher","role":"chemist","cid":99999999}
```

---

## What this page does

- Grades InChIKey + CID with integer hbd / hba / lipinski
- Refuses a float MW / logP with REFUSED_FLOAT

Swift: `IndustryStandardCourts.swift` · domain `chemistry`.
