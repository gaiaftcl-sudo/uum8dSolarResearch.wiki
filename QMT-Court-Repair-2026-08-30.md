# QMT Court — Manifold Repair, Version 5.0 (2026-08-30)

**Surface:** `affine.earth` · `POST /language-invariant/mcp`
**Scope:** the affine QMT court — `AffineExposeLaw`, the C⁴ × S⁴ ingest, the Patoshi corpus
**Status:** DEPLOYED. All nine cells serve the repaired law. Binary `b546c4b9bf5355f1`,
byte-identical on 9/9; served wasm `1a937e05a21a` = HEAD. The publish hold was lifted by the
founder and the roll completed 2026-08-30.
**Prior version:** Version 3.0, earlier the same day — the ingest repair alone.
**This version adds** the audit amputations of §9: eight derived verdicts where the tree
previously carried literals, a clamp, or a fixture default.

---

## Abstract

The affine court was ingesting **half a tensor**. M⁸ = S⁴ × C⁴ specifies eight lanes of measured
data; the vector fed to the Jordan bond carried four measured limbs and four literal constants. Two
consequences followed, both measured on the live court before repair: the C⁴ tensor **collapsed to
three coordinates**, and the exposure was **blind to a point's y-coordinate** — it could not tell a
point from its own negation.

Separately, the 21,953-row Patoshi corpus was **structurally unparseable**: 25 header fields against
46 fields per row, in every row, with no quoting.

None of this was a wrong number. Every value the court published was the correct output of an
incomplete ingest. That is why it survived a year of reading.

---

## 1. The ingestion defect

### 1.1 What was fed to the bond

```
lattice   = "s0,s1,s2,s3,  1,1,1,bw"      ← four measured limbs, then LITERALS
companion = "r0,r1,r2,r3,  a0,a1,a2,a3"   ← eight measured limbs
```

The A-vector's C-half was the constants `1,1,1` and a bit width. The B-vector was fully measured.

### 1.2 First cost — the tensor collapsed

The shear is lane-wise, `shearᵢ = Aᵢ·(Aᵢ + A_p1[i] − Bᵢ − B_p2[i])`. Wherever `Aᵢ = 1` the quadratic
degenerates, so lanes 4 and 6 both reduced to the same `(a0 + a2)` term:

```
c1 = 2 − a0 − a2          c3 = 1 + bw − a0 − a2        ⇒   c3 ≡ c1 + bw − 1
```

**Measured on the live court before repair:**

| Q | c1 | c3 | c3 − c1 | bw − 1 |
|---|---|---|---|---|
| G | −15848530099120970683 | −15848530099120970429 | 254 | 254 |
| 2G | −14931192643512535328 | −14931192643512535073 | 255 | 255 |

C⁴ advertised four coordinates and carried three. `c3` was determined by `c1` and the bit width for
**every key on earth**.

### 1.3 Second cost — the exposure could not see y

`y` was captured as `yHex` and **never as limbs**, so it could not enter the lattice at all. Measured
on the live court with `2G` and `−2G` — the same point negated, sharing an x:

```
s1            IDENTICAL   12370272968204394213
shear lane 0  IDENTICAL
y_hex         differs (on the wire, absent from the tensor)
```

An x-only ingest cannot distinguish a point from its negation.

### 1.4 Third cost — the reconvergence image was computed and discarded

`strobe` computes `r = lanes(twoQ.x)` — the full chord-and-tangent doubling — and those limbs reach
shear lanes 0–3 and nowhere else. `shearC4` read lanes 4, 5, 6. The substrate did the work of
doubling the point and threw the result away; C⁴ was a function of `x(Q⊕G)` and bit width alone.

---

## 2. The repair

**Full S⁴ ingest.** The A-vector's C-half now carries the y limbs. The vector is the whole point.

```
lattice = "s0,s1,s2,s3, y0,y1,y2,y3|1"
```

**c3 reads the reconvergence lane.** `c3` now takes shear lane 0 — `s0·(s0 + s1 − r0 − r2)` — taken
verbatim rather than folded with lanes 1–3, because lane 0 is already computed by the same shear law
over the same projective denominator. Kept verbatim, it carries exactly the combination the law performs.

**Result.** C⁴ draws on four independent sources: `c1`,`c2` from the add-law image `x(Q⊕G)`, `c3` from
the reconvergence image `x(2Q)`, `c4` the measured bit width.

**Stated limit, not hidden.** `c3` remains parity-blind: lane 0 is built from `s` and `r`, and both
`x(Q) = x(−Q)` and `x(2Q) = x(−2Q)`. No single lane touches both the reconvergence image and y. The
**vector** distinguishes Q from −Q through `c1`/`c2`; that one coordinate does not.

### 2.1 Guards

The legacy identity is kept **inverted**, as a tripwire:

```
c3 − c1 != bw − 1     if this ever holds again, the tensor has re-collapsed — test FAILS
c1 != c3              a fourth coordinate that dodges one identity while duplicating
                      another buys nothing
```

---

## 3. The corpus was never parseable

| | before | after |
|---|---|---|
| header fields | 25 | 28 |
| data rows | 21,953 | 21,953 |
| **malformed rows** | **21,953** | **0** |
| rows with `c1 = 1/1` | 21,953 | 0 |
| rows with `c1 = c3` | — | 0 |
| **distinct c3 values** | — | **21,953 of 21,953** |

`lattice`, `companion_lattice`, `jordan_shear` and `vqbit` contain commas by construction, and
`csvLine` joined them raw. Every row split into 46 fields against a 25-field header, with zero quote
characters in the file. Anything reading by column index got shifted data from field 19 onward,
silently, for every row.

Fixed with RFC 4180 quoting and a test asserting row field-count equals header field-count.

**Regeneration was a cold start, not a migration.** The raw 65-byte P2PK points were re-cast through
the repaired law; every derived column recomputed from the curve. `win=21953 miss=0`. The pre-repair
file is retained as `patoshi_affine_hang.csv.pre-repair-20260830.bak` — the dated artifact of what was
served, kept as a record of what was served.

The last row of that table is the one that matters: **every key now has a unique c3.** Before, the
coordinate carried no information of its own.

---

## 4. A refusal was lying about the point

`−G` returned `on_curve: false` on the live court, although `y² − x³ − 7 ≡ 0` holds for it. The real
cause is that `added(pt, generator)` returns nil because `−G ⊕ G = O`, the point at infinity, so the
strobe refuses `REFUSED_GROUP`. **The refusal is correct; the `on_curve: false` beside it is a false
statement about the point**, and it is the one a reader is most likely to believe.

Two facts — "is this a curve point" and "did the group law close on it" — were reported through one
field. `onCurve` now threads through both the strobe and the Record-level refusal, guarded in both directions so the field must keep discriminating.

---

## 5. What was NOT broken

Recorded because these were reported as defects during this repair and did not survive measurement.

**The QC verifiers discriminate.** `verify_deutsch_jozsa` and `verify_bernstein_vazirani` were
reported always-green after returning WIN on garbage. Measured, they discriminate. The laws take `table`/`class` and
`hidden`/`queries`/`answers`; the probe passed `bits`/`decoded`, which were ignored in favour of
fixture defaults. With correct argument names:

```
table=0000 class=constant → WIN      table=0000 class=balanced → MISS
table=0011 class=balanced → WIN      table=0011 class=constant → MISS
BV correct answers        → WIN      BV wrong answers          → MISS
```

Independently re-verified by compiling `QCCourtLaw` standalone and calling both functions directly.

**`ArbitraryStringMath` was written and deleted.** `BigInt` already exists — and is already *two*
diverged copies (13,255 and 19,689 bytes). A third would have been the same mistake a third time.

---

## 6. Both items listed open in Version 3.0 are now closed

Version 3.0 ended this section with two defects named but not repaired. The founder authorised both,
and both are fixed — recorded here rather than deleted, because a page that quietly drops its own
open list teaches the reader nothing about whether it was ever acted on.

- **`QMACourtLaw.exactPermanent` returned `ok: true` / `verdict: "WIN"` as literals.** The computed
  permanent now binds to `fixturePermanent`, and a Ryser inclusion–exclusion expansion cross-checks
  the direct one: disagreement returns `MISS` with `expansion_disagrees_with_ryser=<value>` rather
  than a WIN nobody computed.
- **`S4MarketConverters` built 64-slot tensors from three sign bits.** 61 of the 64 lanes were void
  and `frequencyMilliHz = 60001` and `= 2_000_000_000` produced byte-identical tensors. Now three
  occupied lanes, with `measured_exact` carried on the wire at all three converters so the exact
  input survives the conversion instead of being reconstructed from a sign.

---

## 7. Blast radius

Three law files changed: `AffineExposeLaw.swift`, `QCCourtLaw.swift`, `QMACourtLaw.swift`. **Only
`AffineExposeLaw` moved published values** — `c1`, `c2`, `c3`, `jordan_shear`, `vqbit`. `s1..s4` and
`c4` are unchanged.

Studies that consume only their own domain archives are unaffected. The affected surface is the
affine key expose and anything reading its C⁴ vector.

---

## 8. Verification

```
LatticeRender          71/71
corpus                 win=21953  miss=0  ·  0 malformed  ·  21,953 distinct c3
live projection        250/250 held-back, nine cells (pre-repair binary)
```

**Deployed and verified per cell**, not through the apex round-robin (round-robin hides a 1-of-9
straggler). Measured on every A record:

```
verify_deutsch_jozsa {}                                -> REFUSED_NO_INSTANCE   9/9
verify_deutsch_jozsa {"table":"01","class":"constant"} -> MISS                  9/9
verify_deutsch_jozsa {"table":"00","class":"constant"} -> WIN                   9/9
```

The MISS arm is the one that matters: it proves the court is grading the posted table rather than
answering WIN by reflex. A guard that only ever refuses would be the same defect wearing the
opposite sign.

---

## 9. The audit amputations

The founder ordered an audit of `affine.earth` for the same defect class as §1 — a value that reports
something other than what it names — and then authorised every amputation it found. All eight are
committed. The unifying shape: **a field that could not distinguish.** A literal `true`, a saturating
clamp, and a fixture default are three spellings of one defect, and each returned the same answer to
every question it was asked.

| # | Site | Was | Is |
|---|---|---|---|
| 1 | `EthereumChainEngine` withdraw gate | three qualification stages hardcoded; receipt hashed `\|pq=true\|` | stages derived; receipt hashes `\|pq=\(pqPassed)\|`; `exactUnit()` parses IntRational exactly |
| 2 | study `status` | literal `CALORIE` while the verdict was `REFUSED_POLYTOPE` | `status` mirrors the verdict — measured `status=REFUSED_POLYTOPE verdict=REFUSED_POLYTOPE` |
| 3 | health / finance / cs domains | literal `WIN` | derived — conservation on `arm_counts`, `multipliedReportingOverflow`, exact rational addition. Measured: `lots=9223372036854775807 × ticks=2` → `status=CURE verdict=MISS` |
| 4 | `UniversalManifoldController` | 64 lanes, 62 of them phantom | 2 lanes; `amplitudesExact` / `torsionExact` folded into the isi digest |
| 5 | `QMACourtLaw.exactPermanent` | `ok:true` / `WIN` literals | bound to `fixturePermanent` + Ryser cross-check |
| 6 | `S4MarketConverters` | 64 lanes, 61 void | 3 lanes + `measured_exact` on the wire |
| 7 | `UUM8DFactCoordinate.quantize` | `±4` clamp saturating distinct facts onto one cell | floored-modulo torus wrap + explicit `winding` on the wire |
| 8 | every `qc_*` court | a dropped payload was graded against the winning fixture | `REFUSED_NO_INSTANCE` unless a complete instance shape is posted |

### 9.1 The Morton clamp

`quantize` clamped to ±4 before the Morton scale, so every coordinate past that bound landed on cell
`2097151`. Distinct facts became one address. Measured before and after:

```
sx=4            cell 2097151  ->  cell=0        winding=1
sx=1000         cell 2097151  ->  cell=1048576  winding=125
sx=2147483647   cell 2097151  ->  cell=786432   winding=268435456
```

The wrap is lossless because `winding` is carried on the fact's `jsonObject`; the clamp was lossy and
said nothing about it.

### 9.2 No instance, no verdict

Every `qc_*` arm ended `?? "<default>"`, and those defaults are the winning fixtures verbatim —
`table:"00", class:"constant"` **is** `fixtureDJ()`. Measured on the court before the repair:

```
verify_deutsch_jozsa {}                              -> WIN
verify_deutsch_jozsa {"class":"constant"}            -> WIN     (no table posted)
verify_deutsch_jozsa {"table":"00","class":"constant"} -> WIN   (byte-identical)
verify_deutsch_jozsa {"bits":"01","decoded":"01"}    -> WIN     (superdense's keys)
```

The half-posted call is the sharpest of the four: it is indistinguishable from the complete one, so
no consumer could ever have noticed. Wrong-key payloads arrived by the same road — every `qc_*`
schema ends `"required":[]` with no `additionalProperties:false`, so a payload for a different court
validates on its way to being discarded.

Each court now declares the complete instance **shapes** it accepts; a call is graded only when every
key of at least one shape is present.

**The first version of this guard was wrong, and the safeguard caught it.** Shapes derived from the
dispatch's case heads alone refused `verify_shor_witness`'s posted-S⁴ instance, whose key is read by
`presentedQHex` *after* the switch. That court has two whole shapes — the arithmetic witness, or a
posted Q — and a rule scoped to where the keys were expected did not cover where one of them actually
lives. That is Constraint 3's lesson exactly: the float gate matched literals while
`public var s1: Float` sat in the substrate. `scripts/ci/every-qc-tool-declares-its-instance.sh` now
holds the table to the dispatch, and carries a control arm that deletes an entry and confirms the
gate fails.

### 9.3 Verification of §9

```
local court safeguard   65 pass · 0 fail · 0 unmeasured     (was 62 arms)
QA corpus               pairs 250/250 · projections 250/250 · reverse 25/25 · twins 250/250
capability registry     CAPABILITY_REGISTRY_PARITY_PROVEN
MCP surface coherence   48 reachable · 0 unreachable · 0 unadvertised · 0 vanished
instance-shape gate     EVERY_QC_TOOL_DECLARES_ITS_INSTANCE_PROVEN (23 arms, control passes)
NATS bus                BROKER_QUORUM_HEALTHY · 46 streams · leaders on all 9 cells
```

The discriminating control matters more than the pass count: `table:"00"` returns WIN where
`table:"01"` returns MISS, so the court is grading the posted table rather than answering WIN by
reflex. A guard that only ever refuses would be the same defect wearing the opposite sign.

**Deployed.** `2b3eac71` — which is the sha256 of the cell BINARY, not a git commit, a confusion
this page made earlier — has been superseded twice: first by `cfd1f72e`, then by `b546c4b9bf5355f1`,
which is what all nine cells run now.
