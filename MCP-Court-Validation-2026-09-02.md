# MCP court validation — 2026-09-02

**What was measured, on the live nine, and what it found.** Every number below came from the live
apex, per cell, with SNI pinned to each of the nine A records — never through the apex round-robin,
which hides a 1-of-9 straggler behind eight healthy answers. Byte counts are checked before digests,
because a truncated read and a different artifact are indistinguishable by digest alone.

The surface is coherent and two of the three courts discriminate correctly on both directions of a
control. The defects are not the same kind, and the difference is the whole point of the page: two
were fixed at HEAD and waiting on a fleet roll, one is present at HEAD and on nobody's roll, and two
are wrong descriptions of a working tool. Only the third needs code.

---

## 1. The surface is coherent — 9/9, one digest

| measurement | result | how to re-measure |
|---|---|---|
| `tools/list` per cell | **49 tools, 9/9**, body 35,720 B on every cell | `curl --resolve affine.earth:443:<ip>` per IP |
| distinct response digests across the nine | **1** (`5ac22e3eeef3cec0`) | `shasum -a 256` over the nine bodies |
| `glama.json` declared vs live tool set | **exact match**, no declared-only, no live-only | set difference over `tools/list` names |
| `glama.json` served vs tree vs HEAD | **identical**, `e7de80824be89657`, 2,606 B | `curl` vs `git show HEAD:…` |
| the three `guides` URLs in the manifest | **all 200**, real markdown, not an SPA fallback | `curl -w '%{http_code} %{size_download}'` |

A readable file is more than a reachable URL, so the guide check reads the first bytes of each body beside the status code. All three return their own first heading.

**Control, so none of the above is an always-green reading.** `fluids.designer` posting the two fields
it publishes seals **CALORIE**. `verify_presented_pair` with `k=1` against the generator point returns
**CALORIE**, `detail: kG==Q`. The surface can say yes; the refusals below are specific, not a stuck
instrument.

---

## 2. FIXED AT HEAD, WAITING ON THE ROLL — the crucible cannot accept the brief the apex serves

**The wasm-return capability the connector advertises is unreachable on the live fleet.**
`glama.json` describes `execute_artifact_crucible` as taking "a prebuilt wasm.module returned
byte-exact as an MCP resource blob". Measured today:

- The live tool schema's `target_architecture` enum carries **three** values: `Swift 6.4 ~Copyable`,
  `AArch64 SIMD Assembler`, `ESP32 Xtensa Bare-Metal`.
- `court-client.brief.txt` — **served by the apex, 4,504 B, byte-identical to the committed file** —
  declares `Target Architecture: Rust no_std wasm32`.
- `court-client.js:353` fetches that exact file, and `:372` posts it to `execute_artifact_crucible`.

So the Court Client's headline flow — prompt → brief → crucible → module — is refused
`REFUSED_UNKNOWN_ARCHITECTURE` on all nine cells, every time. The cell serves a brief its own court
rejects. Two surfaces on one cell disagreeing about which architectures exist is the drift the
capability registry was built to end, and here it fell between a static resource and a generated
schema.

**HEAD already carries the repair** — `AffineCodingCourtBrief.swift:49` has
`case rustNoStdWasm32 = "Rust no_std wasm32"` and the schema enum at `AffineArtifactCrucible.swift:461`
lists all four. Both files are committed and clean. This was a stale fleet binary, not a missing fix,
and the pending roll delivers it.

**Re-measure after the roll:** the live enum must carry `rustNoStdWasm32`, and posting
`affine_wasm_ide.wasm` (4,946 B) base64 with the served brief must get past the architecture gate.

### What the ladder does when the architecture is one it accepts

Same brief, one field changed to `Swift 6.4 ~Copyable`, with a small `~Copyable` Swift source:

```
status      ARTIFACT_ASSEMBLED_NOT_DELIVERED   (rung 6)
qmt_verdict MISS
law_checked true
detail      toolchain_reachable: hasAssembler=false hasWasmRuntime=false
```

The ladder holds here: it assembled, it read the source line by line, and it says plainly why it stopped at rung 6. **No cell has swiftc, clang or ld** — that is measured and by design, which is why a
compiled module arrives base64 from the steward that built it rather than being built on the apex.

**A posted module needs no toolchain, and the court is careful about what that does and does not
buy.** It verifies the bytes ARE a wasm module by walking magic, version and the section table before
calling them one — an `artifact_kind` is an assertion, four magic bytes are a fact. But the two law
checks that are the court's reason to exist cannot read a binary, so for a posted module they are
reported **UNDECIDED and the rung is capped**, rather than passed. A caller who needs the law decided
submits the source. Sealing bytes and satisfying a win condition are different claims.

### One documentation inaccuracy, unrelated to the roll

The `brief` parameter's own description says "The blank template is refused as
`REFUSED_UNFILLED_PLACEHOLDER`." Measured: the blank template **is** refused, but as
`REFUSED_UNKNOWN_ARCHITECTURE` — the architecture check fires first, on the `<Select ONE: …>`
placeholder line. Refused either way; the name in the public schema is wrong.

---

## 3. FIXED AT HEAD, WAITING ON THE ROLL — `math_court` drops operands

Two layers, and they fail differently.

**The declared wire schema is short by 81 fields.** Live, `math_court` declares **54** properties.
The catalogue the same cell publishes lists **258 `may_ingest` field-slots**, of which **81 distinct
field names are not declared at all** — affecting **24 of the 49 domains**. A permissive client
(curl) can still send them; a schema-strict MCP client cannot, so those domains are undrivable from a
conforming host.

**The forwarder drops some of them outright.** `AffineMathCourt.courtBodyKeys` is the only door from
`tools/call` into the court body. Measured live, with the fields present in the request:

| call | live result |
|---|---|
| `cs.compiler` with `num, den, num2, den2` | `REFUSED_NO_INSTANCE` — "missing den2, num2" |
| `health.trialist` with `arm_counts, clock` | `REFUSED_NO_INSTANCE` — "missing arm_counts, mass_milli, vol_milli" |

The graders were right; the fields never reached them. HEAD's `courtBodyKeys` now carries
`arm_counts, num2, den2, jet_counts, label_int, score_num, score_den, payload_sha256d, y` and the
rest of the catalogue, and `AffineMathCourtBodyKeysTests` refuses a catalogue field the list does not
carry **or** the wire does not declare. The roll delivers both halves.

**Re-measure after the roll:** `math_court`'s declared property count must stop being 54.

---

## 4. PRESENT AT HEAD — a role's published contract its own grader refuses

**This one is not waiting on a roll.** The table is byte-identical at HEAD, and the roll does not
touch it.

`LatticeDomainIntegration.integrate` guards every call on

```swift
let graderReads: [String: [String]] = [ … ]
if let need = graderReads[d.id] { … }        // keyed by DOMAIN
```

while `may_ingest` is published **per role**, as a subset. `health` has four roles and one grader.
The grader reads `arm_counts, mass_milli, vol_milli`. `health.trialist` publishes `arm_counts, clock`.
A trialist who posts exactly what its contract advertises is refused for `mass_milli` — a field its
contract never mentions — and no correct client behaviour closes that.

**Sixteen of the ninety-three roles publish a contract their own grader refuses:**

| domain | roles affected | grader requires, unpublished |
|---|---|---|
| `cs` | compiler, consensus, ml_engineer | `num2, den2` — and for consensus/ml_engineer, `num, den` too |
| `health` | clinician, pharmacist, trialist, regulator | `arm_counts` / `mass_milli, vol_milli` |
| `eht` | detector, theorist | the other three of the six |
| `eclipse` | ionosonde, steward | `confinement_ppm`, `lag_s` |
| `qcd` | jet_analyst, phenomenologist | `dilation_t` / `color_isolated` |
| `finance` | risk | `lots, ticks` |
| `fluids` | operator | `phi_in, phi_out` |
| `seismic` | station | `pn_pred_s` |

**And thirteen roles publish a field no grader in their domain reads** — `geometry.cad_engineer`'s
`vertices` (the case already written up in that file's own comment, where posting it was graded WIN
about a unit square at dilation 12 that nobody submitted), `cs.consensus`'s `payload_sha256d`,
`cs.ml_engineer`'s `label_int, score_num, score_den`, `finance.risk`'s `loss_ticks, threshold_ticks`,
`health`'s `tau_s` and `clock`, `fluids.operator`'s `origin_s, arrival_min`, and others. A caller
posts them believing they were weighed.

**The guard is correct and must not be scoped down to the role.** It exists because every one of the
eleven local graders defaults every key it reads, so a role that posted nothing was graded WIN about
a fixture. Filtering `need` by the role's `may_ingest` would let the omitted field fall back to its
fixture and answer a question the caller never asked — the defaulted-parameter defect, restored. **The
repair belongs on the contract side: publish what the grader actually requires.**

**Why the existing gate cannot see this.** `AffineMathCourtBodyKeysTests` grades
`may_ingest ⊆ courtBodyKeys` — whether a published field can be *carried*. A field can be declared,
carried, and still leave the role unwinnable, because the grader requires a field the role never
published. **Carried and sufficient are two different words**, and only the second is a contract.

**The gate for it:** `cells/xcode/Tests/LanguageLedgerTests/LatticeGraderContractTests.swift`. It
drives `integrate` and reads the grader's own refusal rather than restating `graderReads` — a copy of
the table would agree with it by construction and keep agreeing after the grader changed. Four
control arms: the detector fires on an empty post, it passes a known-good role (`fluids.designer`,
measured CALORIE live), and an empty catalogue cannot pass the loops vacuously.

---

## 5. `code_ir_equiv` is sound — and its schema invites an input outside its reach

**The instrument discriminates, on all three arms.** Posted as LLVM IR carrying vector constant pools:

| input | verdict |
|---|---|
| a module against itself | `CALORIE_CODE_IR_EQUIV`, "constant pools identical over 4 distinct exact values" |
| same pool, globals reordered | `CALORIE_CODE_IR_EQUIV` — order-independent, correctly |
| one constant `13` → `99` | `CODE_IR_DIVERGED`, naming it: "left has 13/1×1 not matched on right; right has 99/1×1 not matched on left" |

A diverged verdict a reviewer cannot locate is a turn counter; this one points at the exact value
that moved. And the court refuses to call two empty pools equal — `NOT_KNOWN`, never a WIN, with
`digest e3b0c442…`, the sha256 of nothing.

**The gap is on the invitation, not the verdict.** `canonicalize` mines through
`LLVMIRVectorMiner.mine64`, which lifts **vector** literals — `<2 x i64> <i64 4294967296, i64 1>`.
Scalar operands are not mined. But the schema's own parameter descriptions read "Whole source file of
the first implementation. The payload IS the file", which invites Swift or C source, and the tool's
description says "constant-pool equivalence" without saying over what.

Measured: Swift source with plain constants, and hand-written LLVM IR using only scalar operands,
both return `NOT_KNOWN` with `left_distinct_constants: 0` — for identical files, for renamed
bindings, and for a pair whose arithmetic genuinely differs (`a + b` against `a - b`). **The court is
honest in every one of those** — nothing was mined, so nothing was graded, and it says exactly that
rather than calling two ungraded files equivalent. The defect is that a caller following the schema's
wording will post source, receive `NOT_KNOWN` forever, and have no way to learn from the schema that
vector IR is the readable shape.

Callers should post LLVM IR. A pair of files whose only constants are scalars answers `NOT_KNOWN`, and the parameter description is the place to say so.

---

## 6. Confirmed: the grant-class note the guides were waiting to publish

The served `Affine-Earth-MCP-User-Guide.md` was **208 bytes behind HEAD**; the pending hunk is the
identity requirement on `umc_direct` / `umc_resume`. Measured live: an anonymous `umc_direct` is
refused, `basis: VisibilityGrantLaw.decide refused for grant class mesh`. The correction is accurate
and ships with the UI roll.

---

## How to re-run this

Per cell, never through the apex:

```bash
for ip in $(dig +short affine.earth | sort); do
  curl -s --resolve "affine.earth:443:$ip" -X POST https://affine.earth/language-invariant/mcp \
    -H 'Content-Type: application/json' -H 'Accept: application/json, text/event-stream' \
    -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
done
```

Check the byte count before the digest. Two sweeps on 2026-09-01 truncated a *different* pair of
cells under `--max-time`, and each read as a fractured fleet that did not exist.

---

*Measured 2026-09-02 against the nine apex cells. Sections 2 and 3 are fixed at HEAD and were
pending a fleet roll — re-measure them at 9/9 rather than assuming the roll closed them. Section 4 is
present at HEAD and is open.*
