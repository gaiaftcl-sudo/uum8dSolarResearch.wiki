# Study 14 — Protein lattice manifold

**Status: LAW FROZEN + LIVE CLAIM — 2026-08-24 · PDB id court · occupancy DARK**  
**Program:** [Language-games study board](Language-Games-Study-Board) · [Study 15 — Skala 1.1, cited](Study-15-Skala-DFT-Shear) · [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm)

| Surface | URL / key | Cited vs sealed |
|---|---|---|
| Claim UI | https://affine.earth/language-game/study-14-pdb.html | POST `pdb` ingest · `pdb_id` |
| IDE | https://affine.earth/language-game/ide.html#pdb-holdings | GET catalog · POST a presented 4-char id |
| Look | https://affine.earth/language-game/#researcher · [catalog GET](https://affine.earth/language-game/discoveries/catalog.json) | GET only. credentials omit. Holdings N is the catalog's `index_n` and the court's `holdings_n` (see below). |
| Review ledger | [Known molecular discoveries](Known-Molecular-Discoveries) · IDE `#discovery-review` | **LOOK LIVE** — play the id on `#pdb-holdings`. |
| Court | `POST /language-invariant/game/pdb/ingest` | format + holdings membership of a **presented** id. Unknown id → `REFUSED_NO_STD`. |
| Occupancy / pocket | complementary occupancy is the grammar, not a dock | **DARK** |
| Industry siblings | [Study 16 ICD](Study-16-Disease-Type) · [Study 17 InChIKey](Study-17-Chemistry-InChIKey) · [Study 18 material STD](Study-18-Material-STD) · [user doors](Discoveries-By-User) | **LAW FROZEN** — each key is a public industry code in the court's fixture |
| `health` court | `mass_milli` / `vol_milli` | PK **dose**. Not ozone. |
| Study 11 `geometry` | `polytope_id` + `dilation` | Ehrhart volume. **Not** a protein fold. |
| Humanity | Small- and large-molecule discovery keyed to public identifiers | a presented PDB id that nine cells replay to the same answer |

The win is the **verified bond**, not custody of a fold and not a true/false “discovery” bit. Pocket Claim stays **DARK** until an integer occupancy key exists and a prove seals it. Honest edge word on unbound mass / fold: ***not known***.

**Holdings N.** The court reads the hosted holdings catalog `discoveries/catalog.json` and prints the count of its ids as `holdings_n` in every `pdb` answer: `math_court {domain: pdb, role: crystallographer, pdb_id: 4HHB}` → `holdings_n` 258616, identical on 9/9 cells (measured 2026-10-07). The repository copy `cells/xcode/Resources/language-game/discoveries/catalog.json` is 1,816,323 B, sha256 `2ff2ced78e650246e799d60dc6756d3a78c182e392a10883edaab5345fad0b27`, `fetched_at` 2026-08-24T17:13:23Z from `https://data.rcsb.org/rest/v1/holdings/current/entry_ids`, and holds 258,616 ids. The bytes and sha256 of the upstream RCSB response are not recorded.

---

## For every reader — one paragraph

A protein on this court is a **presented 4-character PDB accession** that is a member of the hosted holdings (the court's `holdings_n`). The win is that membership — the verified bond to a public RCSB id — not custody of a fold and not a true/false “discovery” bit. Occupancy (each voxel 0 or 1) and complementary pocket geometry are the *intended* lattice game and stay DARK until an integer occupancy key exists. Play **4HHB** or **2HYY** on `#pdb-holdings`; the hologram that appears is the existing proteins/frame, not a dock of that id.

---

## The shear recipe (this study)

| Piece | Instantiation |
|---|---|
| **Forcing / track** | Residue sequence in the cited amino-acid alphabet; intended lattice occupancy 0/1 on an integer grid |
| **Clock** | Residue index along the chain (appointment), not a float torsion sweep |
| **Raw archive** | **Intended:** public Cryo-EM / X-ray density maps quantized once to occupancy. **DARK** until a key exists. Do not hallucinate a PDB ingest. |
| **Law (to freeze at corpus)** | Complementary occupancy is the shape: ligand occupied cells sit inside pocket empty cells. No runtime force field. No `evaluateDocking` court. |

**Verdict language (when a key exists — not today):**

- **WIN (lattice):** occupancy appointment holds as exact integers; residue 0 or `REFUSED_FLOAT`
- **MISS:** the occupancy appointment does not hold on the presented integers
- **VOID:** incomplete map inventory, or a float on the wire

Ingest: dedicated corpus only, quantize once — **never** float-thrash into core OS or NATS. Ledger burn of the amino-acid alphabet is a **NEXT increment**, not claimed done.

---

## Cited alphabet — not a ledger burn

The twenty genetically encoded amino acids are a **cited** macro-alphabet, not a court key and not a sealed burn.

| Citation | What it names | Fetched |
|---|---|---|
| IUPAC–IUB JCBN, *Nomenclature and Symbolism for Amino Acids and Peptides*, Recommendations 1983, *Eur. J. Biochem.* **138**, 9–37 (1984); also *Pure Appl. Chem.* **56**, 595–624 (1984) | One- and three-letter codes for the coded amino acids and peptides | **cited** (standard nomenclature; not a membrane ingest) |

A future ledger row that burns those codes is a next increment.

---

## Peptide appointment

Affine’s *intended* appointment is an exact rational Jordan link along the chain — residue *i* bonded to residue *i*+1 as a sealed pair, not a force-field energy.

That appointment is **not** a runtime force field and **not** a court today. Study 13’s algebra court grades named words (`Z2_a2b`), not peptides. Do not POST a residue string into `algebra`.

---

## Cryo-EM / X-ray — intended ingest, DARK

Empirical density (Cryo-EM potential, X-ray electron density) is the archive this charter wants: quantize once onto the lattice as occupancy 0/1.

No occupancy key exists on `LatticeDomainIntegration` this hour. Geometry is Ehrhart (`polytope_id` + `dilation`). Health is dose (`mass_milli` / `vol_milli`). Frame “occupancy” in the games server is pixel coverage of a raster, not a residue voxel. **DARK.**

---

## Ligand / pocket — shape of the game, not an engine

Complementary occupancy is the grammar:

- pocket empty cells (0) are the volume a ligand may occupy
- ligand occupied cells (1) must sit inside those 0s
- clash = ligand 1 on a protein 1

That is the **shape**. The edge word until a key exists and a prove seals it: ***not known***. Pocket Claim stays DARK.

---

## Small molecule vs large molecule (same grammar, two scales)

One page, two scales. A third study number is not required.

| Scale | What the appointment would name | What stays cited / DARK |
|---|---|---|
| **Small molecule** | Ligand occupancy vs a declared pocket mask; dose still `health` `mass_milli`/`vol_milli` | No pocket key. Health is not the pocket. |
| **Large molecule / biologic** | Chain appointment (Jordan link) + fold occupancy vs a Cryo-EM mask | No residue key. |

Humanity: discovery keyed to public identifiers. The same four Falcon acts apply — Look, Claim, Build, Share — once a key exists. Today Look is the public catalog; Share is this wiki + the GET record; Claim stays DARK; Build is the IDE template that opens a fetched record.

---

## Review ledger — how a researcher walks thousands of named public discoveries

This is Look → Claim → Build → Share applied to a **public discovery ledger**. Every row is a public discovery.

| Act | What happens | Status this hour |
|---|---|---|
| **LOOK** | `GET /language-game/discoveries/catalog.json` — index of public PDB ids + source URL template. No visitor data. `credentials: omit`. | **LIVE** — hosted catalog (1,816,323 B, sha256 `2ff2ced7…0b27`), `index_n` from RCSB holdings HTTP 200, fetched 2026-08-24T17:13:23Z. Example fact sheets (4HHB, aspirin CID 2244 / CHEMBL25, DailyMed insulin human) are fields that came from those fetches. |
| **CLAIM** | Present a 4-character PDB id from the holdings catalog. `source`+`role`. Occupancy / residue / pocket stay DARK. Health `mass_milli`/`vol_milli` is PK dose. | **LIVE CLAIM** — `pdb` ingest. 4HHB / 1IWB WIN. Unknown id `REFUSED_NO_STD`. |
| **BUILD** | IDE `#pdb-holdings` GETs the catalog and POSTs a presented id. `#discovery-review` remains the Look template. | **LIVE** template. No occupancy invent. No hallucinated IC50. |
| **SHARE** | Receipt names `source`. GET view of the record (this wiki + the catalog JSON). | **LIVE** GET |

**Instructions** means public, labeled, cited: INN, indication (on the source document), PDB / PubChem / ChEMBL / DailyMed id, manufacture *class* (recombinant / chemical / extracted) from FDA / EMA / label / PDB, and links to that document. It does **not** mean a step-by-step synthesis. C-007: no pathogen enhancement, no military, no unpublished manufacture.

Low-friction walk (chooser → **4HHB** / **2HYY** → WIN + hologram): [Low-friction user flows](Low-Friction-User-Flows#protein). Hologram is the existing proteins/frame, not a dock: [How the IDE hologram works](How-the-IDE-Hologram-Works).

Walk: [Known molecular discoveries](Known-Molecular-Discoveries) · [catalog JSON](https://affine.earth/language-game/discoveries/catalog.json) · [IDE `#pdb-holdings`](https://affine.earth/language-game/ide.html#pdb-holdings) · claim [study-14-pdb.html](https://affine.earth/language-game/study-14-pdb.html) · Look panel [\#researcher](https://affine.earth/language-game/#researcher). Generated-candidate hashes (not playable without an industry key): [protein-material-aggregates.json](https://affine.earth/language-game/discoveries/protein-material-aggregates.json) · IDE [`#protein-material-look`](https://affine.earth/language-game/ide.html#protein-material-look).

**Combinations (pdb + CID):** appoint two keys that already pass their own courts. [Combinations](Discoveries-By-User#combinations--small-molecule--protein) · IDE [`#complex-pair`](https://affine.earth/language-game/ide.html#complex-pair) · [Study 17](Study-17-Chemistry-InChIKey). 1N8Z has no small-molecule CID. Occupancy stays DARK.

**Hologram after WIN:** existing lattice frame GET `/language-invariant/game/proteins/frame?w=512&h=512&t=800`, not a dock. The frame's bodies come from the mined corpus, read at a 65,536-message epoch. Without a pin, the epoch is the live corpus head at the moment the request lands, so the bytes change as the head advances, and two cells that read different epochs return different bytes. The response names the epoch it read in its `X-Affine-Game-Corpus-Epoch` header. Pinning that epoch with `&at_seq=` gives the same bytes on every cell while the epoch is still inside the bond stream's retention window:

```
curl -s -D - -o /dev/null 'https://affine.earth/language-invariant/game/proteins/frame?w=512&h=512&t=800' | grep -i corpus-epoch
curl -s 'https://affine.earth/language-invariant/game/proteins/frame?w=512&h=512&t=800&at_seq=<that epoch>' | shasum -a 256
```

[How the IDE hologram works](How-the-IDE-Hologram-Works).

CORRECTED 2026-10-08 — the line above said the digest "is whatever that GET returns", which left out why it changes. Over 2026-10-07 and 2026-10-08 the unpinned GET returned three different digests: `013d48f3…6d20` from hel-00 and nbg-03 on 2026-10-07, then `9d787106a9008e80…` and `ad1acdabc7c27a73…` on 2026-10-08. The cause is the live corpus epoch, not the court: on 2026-10-08 at 08:19–08:22 UTC, with `at_seq=1654980608`, four different cells (netcup-cell04, gaiaftcl-hcloud-hel1-03, gaiaftcl-cell02, gaiaftcl-hcloud-hel1-05) each returned 1,048,576 B with sha256 `aafb5817149d25adcf234e1718ba0884dd4a0357692652f08bb794dd55d21709`. That is the same digest the unpinned GET returned from netcup-cell01 at that epoch.

CORRECTED 2026-10-07 — this line carried sha256 `97f1bd07ae7d77e867c9708d601ff92edefab20a4aba628084ca37ddb20ec266` as the frame's digest. On 2026-10-07 hel-00 and nbg-03 each served HTTP 200, 1,048,576 B, sha256 `013d48f31accf9637de706fa53343ceec40d0428e13b9b04249290268a896d20`. The typed digest is removed; the command above prints the current one.

**Manufacture contract:** [Manufacture contracts](Manufacture-Contracts) · `#manufacture-look`. CLASS_ABSENT for the PDB archive row.

---

## What this page does

- Charters the protein lattice shape and its review ledger
- Keeps Study 11 geometry and the health court's PK dose each on its own court
- Does not invent discovery rows or IC50
- Does not write a synthesis cookbook — instructions are source links + cited manufacture class

Cross-link: [Study 15](Study-15-Skala-DFT-Shear) cites Skala 1.1's published figures as theirs · [Known molecular discoveries](Known-Molecular-Discoveries). Edge word on unbound mass / fold remains ***not known***.

---

**Status: LAW FROZEN + LIVE CLAIM** on the PDB id. Occupancy integers remain absent so occupancy Claim stays DARK. OPEN is false — the holdings list is ingested and any presented catalog id is playable.
