# Explore the lattice courts — live on affine.earth

Researchers replay the sealed studies on the same membrane travelers already use. No new host. No canvas. Integers only.

**Start in the main UI (look only):** [https://affine.earth/language-game/#researcher](https://affine.earth/language-game/#researcher)

That view is the client experience. It teaches what Affine.Earth is and how UUM-8D entities (vQbit, M⁸ = S⁴ × C⁴, TauAnchor, Jordan bond, GOP frame, lattice court) play in the digital twin. It GETs the public catalog. It sends **no location, no wallet, no name, no source**. Court POSTs stay on this page as an explicit second act.

**Live 2026-08-23.** Nine cells serve one ELF (`984e5f57364b70ad…`). Catalog: `lattice_courts.domain_count = 9`, `role_count = 28`. Apex `GET /language-invariant/games` → HTTP 200.

CORRECTED 2026-10-07 — the catalog has grown since that day. `math_court` with an empty domain, posted once to each of the nine cells with `--resolve`, returned one answer on all nine (112,216 B, sha256 `424965d5f28a2e37…`) carrying `domain_count = 50` and `role_count = 95`. Read the counts from `lattice_courts.domain_count` and `role_count`. The 2026-08-23 figures above are the record of that day.

Hologram WASM is a different face. These courts do not go through it. The researcher look path is a panel on the same `/language-game/` page travelers already use.

Public wiki of the same studies: [uum8dSolarResearch](https://github.com/gaiaftcl-sudo/uum8dSolarResearch/wiki). Studies 11, 12 and 13: [what the three laws print](Impact-Study-Fourier-Phantom) — the LIVE courts 11 / 12 / 13.

## Agent bind — the court is already MCP

Public client tree: [`clients/math-court-mcp`](https://github.com/gaiaftcl-sudo/uum8dSolarResearch/tree/main/clients/math-court-mcp). Wrappers POST to the remote. They compute no court.

```json
{
  "mcpServers": {
    "affine-earth-math-court": {
      "url": "https://affine.earth/language-invariant/mcp"
    }
  }
}
```

SSE face: `https://affine.earth/language-invariant/mcp/sse`

`tools/list` on that URL returns the tools the cell serves (`execute_transition`, `verify_jordan_bond`, `twin.robotics.evaluate_exact_ik`, …). Count them with `jq '.result.tools | length'`. A float POST is HTTP 400 `REFUSED_FLOAT`. Geometry `unit_square` at `dilation: 12` returns `lattice_count` **169** and `volume` `1/1` (§3).

CORRECTED 2026-10-07 — this line said fifteen tools. One `tools/list` read on 2026-10-07 returned 53 (112,366 B, sha256 `afc8dba99469e6bb…`).

Registry: `earth.affine/math-court` · descriptor [`clients/math-court-mcp/server.json`](https://github.com/gaiaftcl-sudo/uum8dSolarResearch/blob/main/clients/math-court-mcp/server.json). Prove: `bash clients/math-court-mcp/prove/prove-math-court-agent-ingest.sh`. The Swift membrane is not in this repository.

---

## 0. Open the catalog (start here)

```bash
curl -sS https://affine.earth/language-invariant/games
```

Read `lattice_courts`:

| Field | What it is |
|---|---|
| `domains[].id` | Court name — also the `{domain}` path segment |
| `domains[].roles[].role` | Who may POST |
| `domains[].roles[].may_ingest` | Integer keys the court will read |
| `domains[].roles[].http.POST` | Ingest URL |
| `domains[].roles[].http.GET` | Context URL |
| `entropy_delta` / `qfot_cost` | ΔD_H on `entropy_delta_dh_structural` |
| `flourishing_root` | Why the court exists for people |

Same catalog as a study list:

```bash
curl -sS https://affine.earth/language-invariant/np-hard
```

One domain’s contract + the formal-manifold agent:

```bash
curl -sS https://affine.earth/language-invariant/game/geometry/context
```

---

## 1. The door

`POST /language-invariant/game/{domain}/ingest`

| Field | Required | Law |
|---|---|---|
| `source` | yes | Empty → `REFUSED_UNATTRIBUTED` (400) |
| `role` | yes | Unknown → `REFUSED_UNKNOWN_ROLE` (404) |
| every key the court's grader reads | yes, where the court has a read set | Any missing → `REFUSED_NO_INSTANCE` (400); `detail` names every key it grades on |
| one `may_ingest` key | yes | None → `REFUSED_EMPTY_PAYLOAD` (400) |
| numbers | integers | `1.5` / `1e3` / IEEE → `REFUSED_FLOAT` (400) |
| `wallet_hash` | no | If present, same QFOT debit as `POST /language-invariant/domain-debit` |

Keys may sit at the top level **or** under `payload`. The cell takes `payload` when it is an object, otherwise the body.

`GET` is context. `POST` is the court. Onboard is **POST only** (`GET /language-invariant/economics-onboard` is 404).

---

## 2. The roles of these ten courts

Every column is the catalog's own print: `GET /language-invariant/games` → `lattice_courts.domains[]` — `entropy_delta`, `roles[].role`, `roles[].may_ingest` and `wiki`. ΔD_H is `entropy_delta` = `entropy_bare` − `entropy_resolved`, an exact rational (`LatticeFlourishingDomain.entropyDelta`); physics prints `entropy_bare` `4/3`, `entropy_resolved` `1/1`, `entropy_delta` `1/3`. `dynamo` carries no `entropy_delta`.

| Domain | ΔD_H (`entropy_delta`) | Roles | Ingest keys (`may_ingest`) | Study / wiki |
|---|---|---|---|---|
| `geometry` | `1/5` | `cad_engineer` · `digital_twin` · `regulator` | `polytope_id` `dilation` `vertices` | [Study 11](Study-11-Ehrhart-Volume-Results) |
| `chance` | `1/4` | `quantum_info` · `compiler` · `consensus` | `rounds` | [Study 12](Study-12-Quantum-Parallel-Repetition-Results) |
| `algebra` | `1/5` | `phenomenologist` · `qft_theorist` | `word` `presentation` | [Study 13](Study-13-Connes-Rigidity-Results) |
| `physics` | `1/3` | `experimentalist` · `detector` · `theorist` | `clock` `track` `table_counts` | [Impact](Impact-Study-Death-of-Continuous-Shear) |
| `qcd` | `1/3` | `jet_analyst` · `phenomenologist` | `q_bin` `jet_counts` `color_isolated` `dilation_t` | [QCD](QCD-Asymptotic-Freedom-Shear) |
| `health` | `1/2` | `clinician` · `pharmacist` · `trialist` · `regulator` | `mass_milli` `vol_milli` `tau_s` `arm_counts` `clock` | [Impact](Impact-Study-Death-of-Continuous-Shear) |
| `finance` | `1/2` | `trader` · `risk` · `clearing` · `auditor` | `lots` `ticks` `loss_ticks` `threshold_ticks` | [Impact](Impact-Study-Death-of-Continuous-Shear) |
| `cs` | `1/5` | `compiler` · `consensus` · `ml_engineer` | `num` `den` `payload_sha256d` `label_int` `score_num` `score_den` | [Impact](Impact-Study-Death-of-Continuous-Shear) |
| `fluids` | `1/3` | `designer` · `cfd_vendor` · `certifier` · `operator` | `phi_in` `phi_out` `residual_int` `origin_s` `arrival_min` | [Impact](Impact-Study-Death-of-Continuous-Shear) |
| `dynamo` | — | `researcher` · `theorist` · `steward` | `q` `r` `n` `d` `cited_id` `cited_url` | [Study 21](Study-21-Stellar-Dynamo-Shear) |

CORRECTED 2026-10-07 — this table was re-read from the catalog answer named at the top of the page (all nine cells, one answer, sha256 `424965d5f28a2e37…`). Every ΔD_H value and every role matched. The ingest keys did not: health adds `clock`, cs adds `score_num` and `score_den`, fluids adds `origin_s` and `arrival_min`, and dynamo adds `cited_id` and `cited_url`.

Polytopes the geometry court already grades: `unit_square` `unit_triangle` `simplex3` `hle_poly_d2` `hle_poly_d3`.

Algebra words the corpus already grades: `Z2_a2b` `Z2_aba` `Z2_abAB` `Z2_ba` `S3_abab`. A lone letter `e` is refused: the corpus grades the words above.

---

## 3. Replay the sealed studies (copy-paste)

Measured on `https://affine.earth` 2026-08-23 after the nine-cell roll. Each POST returned HTTP 200 and `lattice_court.status = CALORIE`.

```bash
# Study 11 — Ehrhart. unit_square @ t=12 → lattice_count 169, volume 1/1
curl -sS -X POST https://affine.earth/language-invariant/game/geometry/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"cad_engineer","polytope_id":"unit_square","dilation":12}'

# Study 12 — parallel repetition. n=1 → discrete (3/4)^1
curl -sS -X POST https://affine.earth/language-invariant/game/chance/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"quantum_info","rounds":1}'

# Study 13 — Eisenstein linking. word Z2_aba
curl -sS -X POST https://affine.earth/language-invariant/game/algebra/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"phenomenologist","word":"Z2_aba"}'
```

**What the Ehrhart law computes for this instance** (`lattice_court`, geometry). Measured 2026-08-23. Re-read 2026-10-07 through `math_court` with the same polytope, dilation and role, once on each of the nine cells, with one answer on all nine (1,406 B, sha256 `9a0dd6e677205bc4…`):

```json
{
  "domain": "geometry",
  "role": "cad_engineer",
  "polytope_id": "unit_square",
  "dilation": 12,
  "lattice_count": 169,
  "volume": "1/1",
  "proven_marker": "STUDY11_EHRHART_VOLUME_PROVEN"
}
```

The answer carries further fields (`status`, `verdict`, `wiki`, …). This block prints only the values the law computes from the posted polytope and dilation. [Study 11 Results](Study-11-Ehrhart-Volume-Results) carries the same `unit_square` row: `lattice_count` 169, `volume` 1/1.

CORRECTED 2026-10-07 — this block also printed `status`, `verdict` and two fields that set the count beside the output of a floating-point predictor. At HEAD `845c3dde2` the geometry `verdict`, and the `status` that mirrors it, are decided by that comparison (`ehrhart()` in `LatticeDomainIntegration.swift`) rather than by the lattice count. None of the four is printed here.

Same court through the existing formal-manifold id:

```bash
curl -sS -X POST https://affine.earth/language-invariant/game/formal_manifold/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","domain":"geometry","role":"cad_engineer","polytope_id":"unit_square","dilation":12}'
```

---

## 4. The other six courts

Measured 2026-08-23, all HTTP 200, `lattice_court` CALORIE.

Every body in this section is a constructed instance typed for this page. No detector, clinic, market or flow record stands behind it, so it has no URL or sha256. The court's answer is its exact arithmetic over the posted integers, and no number below measures the world.

```bash
# physics — table is the court (CONTRACT)
curl -sS -X POST https://affine.earth/language-invariant/game/physics/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"experimentalist","clock":1,"track":1}'

# qcd — freedom is dilation
curl -sS -X POST https://affine.earth/language-invariant/game/qcd/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"phenomenologist","q_bin":1,"dilation_t":2}'

# health — C = n/d
curl -sS -X POST https://affine.earth/language-invariant/game/health/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"pharmacist","mass_milli":250,"vol_milli":100}'

# finance — PnL = lots × ticks (constructed instance: 3 lots, 7 ticks)
curl -sS -X POST https://affine.earth/language-invariant/game/finance/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"trader","lots":3,"ticks":7}'

# cs — associative rationals
curl -sS -X POST https://affine.earth/language-invariant/game/cs/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"compiler","num":3,"den":5}'

# fluids — sum Φ = 0
curl -sS -X POST https://affine.earth/language-invariant/game/fluids/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"designer","phi_in":4,"phi_out":4}'
```

| Domain | Role used | Answer to the body above | Read |
|---|---|---|---|
| physics | experimentalist | `CONTRACT` (`status` `CONTRACT`) | 2026-10-07, `math_court`, same domain and role, once on each of the nine cells: one answer (1,392 B, sha256 `23922d482bc9385e…`) |
| qcd | phenomenologist | HTTP 400 `REFUSED_NO_INSTANCE`, missing `color_isolated` | 2026-10-07, this curl once on each of the nine cells with `--resolve`: one body (357 B, sha256 `e132f68b464ef849…`) |
| health | pharmacist | HTTP 400 `REFUSED_NO_INSTANCE`, missing `arm_counts` | 2026-10-07, this curl once on each of the nine cells with `--resolve`: one body (368 B, sha256 `bd6328fc71a1428d…`) |
| finance | trader | `WIN` · `pnl_ticks` `21`, the court's product of the posted 3 and 7 | 2026-08-23, apex |
| cs | compiler | HTTP 400 `REFUSED_NO_INSTANCE`, missing `den2`, `num2` | 2026-10-07, this curl once on each of the nine cells with `--resolve`: one body (323 B, sha256 `2f13b40b018ef61c…`) |
| fluids | designer | `WIN` | 2026-08-23, apex |

A refusal's `detail` names every key that court grades on, so post them all to get a verdict. qcd grades on `color_isolated`, `dilation_t` and `q_bin`. health grades on `arm_counts`, `mass_milli` and `vol_milli`. cs grades on `den`, `den2`, `num` and `num2`.

CORRECTED 2026-10-07 — this table read WIN for qcd, health (`concentration` `250/100`) and cs on 2026-08-23. Since `64426af36` (2026-08-31), each court refuses a body that leaves out a key its grader reads. The 2026-10-07 reads are in the table. physics answers `status` `CONTRACT`, not CALORIE.

---

## 5. Reproduce the refusals

Measured 2026-08-23, all HTTP 400.

```bash
# IEEE payload
curl -sS -X POST https://affine.earth/language-invariant/game/geometry/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"cad_engineer","dilation":1.5}'
# → status REFUSED_FLOAT

# no instance key
curl -sS -X POST https://affine.earth/language-invariant/game/geometry/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"cad_engineer"}'
# → status REFUSED_NO_INSTANCE (detail: missing dilation, polytope_id)

# no source
curl -sS -X POST https://affine.earth/language-invariant/game/geometry/ingest \
  -H 'content-type: application/json' \
  -d '{"role":"cad_engineer","polytope_id":"unit_square","dilation":12}'
# → status REFUSED_UNATTRIBUTED
```

CORRECTED 2026-10-07 — the second call answered `REFUSED_EMPTY_PAYLOAD` on 2026-08-23. Since `64426af36` (2026-08-31), the court checks its grader's read set before the `may_ingest` set (`integrate()` in `LatticeDomainIntegration.swift`). A geometry body without `polytope_id` and `dilation` therefore answers `REFUSED_NO_INSTANCE`. Measured 2026-10-07 through `math_court`, posting neither key, once on each of the nine cells: one answer (929 B, sha256 `dee89c6dbd53009f…`), with detail "this study grades on dilation, polytope_id; missing dilation, polytope_id".

A float never reaches the ledger. A MISS still ran the law on the posted instance; its exact check did not close. For example, a fluids or health residual is not 0, a qcd `color_isolated` is not 0, or a finance or cs result falls outside Int64.

---

## 6. Onboard and price

Consent + a mainnet receive address. The cell hashes the address. It refuses `private_key` / `mnemonic` / `wif`.

```bash
curl -sS -X POST https://affine.earth/language-invariant/economics-onboard \
  -H 'content-type: application/json' \
  -d '{"address":"bc1q…","consent_create_wallet":true}'
```

Receipt fields: `qfot_account_id`, `genesis_qfot` (`100/1`), `btc_address_hash_sha256`. That hash is `wallet_hash` on later ingest.

```bash
curl -sS https://affine.earth/language-invariant/economics-config
```

`domain_cost_table` lists geometry…fluids. `base_qfot` **is** `entropy_delta` (`bare − resolved`). Axis: `entropy_delta_dh_structural`. Never token count.

Optional debit on the same ingest:

```bash
curl -sS -X POST https://affine.earth/language-invariant/game/geometry/ingest \
  -H 'content-type: application/json' \
  -d '{"source":"researcher","role":"cad_engineer","wallet_hash":"<sha256>","polytope_id":"unit_square","dilation":12}'
```

When `wallet_hash` is present the receipt grows a `qfot` object (`DEBITED` or `REFUSED_INSUFFICIENT_QFOT`).

---

## 7. How to read the receipt

The HTTP body is the existing game ingest (`CALORIE_GAME_INGEST`, `statement_digest`, `guide`). The court is the nested object:

```
lattice_court.verdict     WIN | MISS | CONTRACT
lattice_court.volume      "num/den"     (geometry)
lattice_court.lattice_count
lattice_court.proven_marker
lattice_court.wiki        this wiki, per study
```

A refusal (HTTP 400) is not nested. The body is the court's own object, and `status` names the refusal. A `REFUSED_NO_INSTANCE` body also carries `verdict` and a `detail` that names what is missing, as the §4 refusals do.

LAW 1: the win is the verified bond, not custody of coins. Genesis QFOT is a routing credit.

---

## 8. Pin one cell (optional)

Apex `affine.earth` is the nine-cell set. To name a cell:

```bash
curl -sS --resolve affine.earth:443:135.181.88.134 \
  https://affine.earth/language-invariant/games
```

HEL: `77.42.85.60` `135.181.88.134` `77.42.32.156` `77.42.88.110` `37.27.7.9`  
NBG: `37.120.187.247` `152.53.91.220` `152.53.88.141` `37.120.187.174`

Every cell listed answered the same binary sha on 2026-08-23.

---

Reading: [Impact study](Impact-Study-Death-of-Continuous-Shear) · [QCD](QCD-Asymptotic-Freedom-Shear) · [The lattice holds](The-Lattice-Holds) · [Sovereign onboard](https://github.com/gaiaftcl-sudo/uum8dSolarResearch)
