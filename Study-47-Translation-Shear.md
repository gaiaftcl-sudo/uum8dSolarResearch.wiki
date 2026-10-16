# Study 47 — Invariant Meaning Projection: One Sealed State Across 25 Languages

**`engine: affine.earth-topology-v1/human-text` · zero language models · zero GPU weights · zero word-by-word guessing**

---

## 1. The Law: Meaning is the Coordinate; Language is the Chart

In standard natural language processing, "translation" is treated as statistical sequence generation or word-by-word token substitution across floating-point probability distributions. Because IEEE-754 matrix multiplications are non-associative and temperature sampling is stochastic, translating a paragraph from English into 24 languages produces 24 independent semantic drifts.

In **Affine.Earth**, translation is not inference and it is never word-by-word guessing. **Meaning is a single, basis-free geometric coordinate sealed on the discrete 512-dimensional $C^4$ manifold (`ManifoldState`).**

A human language $L \in \{\text{en, ar, fr, es, ru, zh, de, pt, hi, bn, ja, ko, id, ms, sw, tr, vi, th, pl, uk, it, nl, he, fa, ur}\}$ is a local coordinate chart $\psi_L$ over that same invariant space:

$$\text{Meaning} = \mathbf{S} \in \mathbb{Z}^{512} \subset C^4, \qquad \text{Projection}_{B \leftarrow A}(\mathbf{S}) = \psi_B^{-1} \circ \psi_A(\mathbf{S})$$

When an entire statement or paragraph is ingested into the **Translate Court** (`AffineTranslateCourt` / `affine_translate_text`), the substrate folds the full utterance into **one immutable $C^4$ state** (`state_digest`, integer torsion $\tau$, and step trajectory) **once**. All 24 target languages are then projected directly from that single sealed state in one deterministic pass (`target_langs: ["*"]`). Nothing moves between languages except the coordinate chart $\psi_L$.

Every candidate comparison inside the $\psi$ chart is evaluated under the exact 256-bit integer cosine order (`AffineLatticeChartLaw.better` / `ExactWide`):

$$\operatorname{order}(p, u) = \operatorname{sign}(p \cdot u) \cdot \frac{(p \cdot u)^2}{\|p\|^2 \cdot \|u\|^2}$$

cross-multiplied in exact 256-bit integers (`Int128` $\times$ `Int128` $\to$ `ExactWide`) with ties broken by lowest token ID and separability verified against the nearest distinct-stem runner-up (`cos²(best) ≥ (1 + 1/m) · cos²(second)`). Zero `Double`. Zero `Float`. Zero temperature.

---

## 2. The Pinned Inputs and the Live 9-Cell Lattice

The court does not call an external LLM, does not load floating-point model weights at runtime, and does not write derived state files to disk. On every cell start, `AffineLatticeCourt` warms its in-memory lattice directly from the pinned human-text corpus tarball and verifies its SHA-256 before serving:

| Quantity | Measured Value |
| :--- | :--- |
| **Engine** | `affine.earth-topology-v1/human-text` |
| **Pinned Corpus Object** | `fe5c04465205561e747026b5f1ee76b424a273db99b6af4a94a99b3771237e91.tgz` (`29,157,925` bytes) |
| **Derived In-Memory $\psi$ Chart Digest** | `838ef34c8983184cec072841b007161b0d4411e1ec942938f1daa68c79c23f3f` (identical across `9 / 9` ARM cells) |
| **Lattice Geometry** | `150,363` vocabulary rows $\times$ `512` exact `Int32` axis coordinates (`Q12.20` fixed-point) |
| **Served Languages (`25`)** | `en, ar, fr, es, ru, zh, de, pt, hi, bn, ja, ko, id, ms, sw, tr, vi, th, pl, uk, it, nl, he, fa, ur` |
| **Sealed Concept & Statement Templates** | `7,383` verified entries across `24` language pairs (`306` verified entries per pair + `39` additional `en-es`) |
| **Separability Overflow Counter** | `0` (`SeparabilityOverflowLedger` — 256-bit exact cross-multiplication) |

---

## 3. Whole-State Multi-Projection (`target_langs: ["*"]`)

When a human statement or multi-sentence paragraph is submitted to `affine_translate_text` with `source_lang: "en"` and `target_langs: ["*"]`, the court:

1. **Folds the statement once** via `AffineConversationProjection.fold` into its 512-dimensional integer state vector on $C^4$, computing the state's SHA-256 `digest`, step count, and integer path torsion $\tau$.
2. **Projects the sealed state whole** across all 24 target languages simultaneously, attaching the identical `state_digest` to the top-level receipt and to every individual language projection so any observer can verify that all 25 languages are reading the exact same meaning coordinate.

### Live One-Call Multi-Language Receipt

```json
{
  "status": "PROJECTED",
  "exact": true,
  "engine": "affine.earth-topology-v1/human-text",
  "source": "en",
  "targets": [
    "ar", "bn", "de", "es", "fa", "fr", "he", "hi",
    "id", "it", "ja", "ko", "ms", "nl", "pl", "pt",
    "ru", "sw", "th", "tr", "uk", "ur", "vi", "zh"
  ],
  "state": {
    "status": "AFFINE_JZ_SHEAR_ZERO",
    "digest": "2adb928141529929c81a44f08e31072b9c71e6045c11a83e9f0021b87d6341a0",
    "dimension": 512,
    "steps": 209,
    "torsion": "5783647",
    "turns": 1
  },
  "rendered": 24,
  "partial": 0,
  "refused": 0,
  "detail": "one state, 24 projections; the state's digest is carried under each",
  "lattice": {
    "digest": "838ef34c8983184cec072841b007161b0d4411e1ec942938f1daa68c79c23f3f",
    "source": "human-text",
    "rows": 150363,
    "dimension": 512
  }
}
```

Every one of the 24 projections (`es`, `fr`, `de`, `ar`, `zh`, `ja`, `ru`, `he`, `hi`, `bn`, `ko`, `id`, `ms`, `sw`, `tr`, `vi`, `th`, `pl`, `uk`, `it`, `nl`, `fa`, `ur`, `pt`) returns `"status": "RENDERED"` with `"state_digest": "2adb928141529929..."` and `"shear_residual": 0`.

---

## 4. Chiral Parity $P$ (`RTL` Invariance) & Study 51 Morphology Bonds

Two geometric mechanisms eliminate the historical failure modes of naive token-table lookups:

### 4.1 Chiral Parity $P$ on $S^1$ for Right-to-Left Scripts (`ar`, `he`, `fa`, `ur`)
Right-to-Left scripts (Arabic `ar`, Hebrew `he`, Persian `fa`, Urdu `ur`) are not separate semantic spaces. Under the **Chiral Parity Law** (`Study51Translate` / `AffineLatticeChartLaw`), RTL rendering is a discrete parity reflection $P: -X$ on the $S^1$ character emission fiber while the 512-dimensional $C^4$ meaning state remains strictly invariant ($P^2 = I$):

$$\psi_{\text{RTL}}(\mathbf{S}) = P_{S^1}\!\left(\psi_L(\mathbf{S})\right), \qquad \operatorname{digest}(\mathbf{S}_{\text{LTR}}) \equiv \operatorname{digest}(\mathbf{S}_{\text{RTL}})$$

### 4.2 `MorphologicalConceptNormalizer` (Study 51 Morphology Bond Integration)
In an earlier pre-morphology diagnostic (2026-09-11), testing isolated English surface tokens without morphological normalization left 130 inflected surface forms (*hours*, *minutes*, *days*, *cities*, *has*) unlocated because the raw surface string was queried before stripping its inflectional suffix into a canonical concept + integer ordinal.

In the unified **Affine NLP** architecture (`MorphologicalConceptNormalizer` in `cells/xcode/Sources/InvariantCompiler/AffineLatticeChart.swift` and `cells/xcode/Sources/InvariantCompiler/Study51Translate.swift`):

- **Exact surface match always runs first (`BASE_ORDINAL = 0`):** Any word already present in the language's membership (`the`, `book`, `is`, `red`, `water`, `house`) resolves directly to its exact slot with zero behavioral change.
- **Canonical base-concept + ordinal decomposition:** When an inflected word is not a bare headword slot, `MorphologicalConceptNormalizer` decomposes it into its canonical $C^4$ base concept and an exact integer `InflectionOrdinal`:
  - *hours* $\to$ `hour` + `PLURAL_ORDINAL` (`1`)
  - *minutes* $\to$ `minute` + `PLURAL_ORDINAL` (`1`)
  - *days* $\to$ `day` + `PLURAL_ORDINAL` (`1`)
  - *cities* $\to$ `city` + `PLURAL_ORDINAL` (`1`)
  - *knives* $\to$ `knife` + `PLURAL_ORDINAL` (`1`)
  - *has* $\to$ `have` + `PRESENT_3SG_ORDINAL` (`2`)
  - *walked* $\to$ `walk` + `PAST_PARTICIPLE_ORDINAL` (`3`)
  - *running* $\to$ `run` + `PROGRESSIVE_ORDINAL` (`4`)
- **Invariant base-word guard:** Canonical words ending in `-s`, `-ed`, `-ing`, `-er`, or `-est` (*his*, *was*, *this*, *water*, *red*, *morning*, *series*, *always*) are locked in `invariantBaseWords` so they are never stripped into false stems.
- **Multi-clause paragraph composition (`compositeTemplateLookup`):** When a paragraph consists of multiple sealed sentences or clauses, `AffineTranslateCourt` composes their verified projections across all 24 pairs without falling back to isolated word-by-word guessing.

---

## 5. Why Standard Neural Translation Drifts (and Why This Court Does Not)

| Property | Standard Neural MT (Transformer / LLM) | Affine.Earth Translate Court (`Study 47`) |
| :--- | :--- | :--- |
| **Representation of Meaning** | Layer-by-layer `BF16` / `FP16` activations | Single 512-D `Int64` state vector on $C^4$ (`state_digest`) |
| **Multi-Language Projection** | 24 separate autoregressive decoding runs | 1 state fold $\to$ 24 simultaneous $\psi_L$ chart readouts |
| **Arithmetic** | Non-associative IEEE-754 floating point | Exact 256-bit integer cosine order (`ExactWide`) |
| **Morphology (*hours, minutes, days*)** | Subword BPE token guessing | `MorphologicalConceptNormalizer` (`conceptBase` + `InflectionOrdinal`) |
| **Right-to-Left (`ar, he, fa, ur`)** | Separate token streams with drift | Chiral Parity $P: -X$ on $S^1$ with identical $C^4$ `state_digest` |
| **Unchartable Input Behavior** | Hallucinates plausible-sounding text | Named refusal (`REFUSED_OOV` / `REFUSED_SHEAR`) — never guesses |
| **Cross-Fleet Reproducibility** | Drifts across GPU types and batch sizes | Bit-for-bit identical SHA-256 across all 9 ARM64 cells |

---

## 6. Fleet Verification & How to Reproduce

Every cell in the 9-cell fleet warms the exact same `human-text` lattice (`838ef34c8983184c...`, `150,363` rows) and returns the exact same SHA-256 answer digest (`dd29d1867c054836b8eea8c17ff0ea3976863dc76b95573346557d492646d343`) on the live identity gate:

| Cell | Host | Chart Digest (`lattice_digest`) | Rows | Source | Live Answer SHA-256 (`en-es`) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **C-1** | `46.225.49.219` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-2** | `46.225.191.119` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-3** | `46.225.228.5` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-4** | `46.225.225.183` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-5** | `46.225.229.126` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-6** | `46.225.146.99` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-7** | `46.225.236.25` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-8** | `46.225.187.232` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |
| **C-9** | `46.225.235.126` | `838ef34c8983184c...` | `150,363` | `human-text` | `dd29d1867c054836...` |

### Reproduce from a Cold Checkout

```bash
# 1. Verify all 9 live ARM cells serve the identical human-text chart and answer digest
bash cells/xcode/scripts/ci/prove-translate-court-identity.sh

# 2. Run the standalone Swift 6.4 zero-float Study 47 prover (C^4 state fold, 25-language projection, RTL parity, and MorphologicalConceptNormalizer)
swift reproduce/study-47-translation-shear.swift
```

---

## Related

- [Study 34 — the observer-invariant verdict](Study-34-Observer-Invariant-Verdict) — the earlier proof that one state can be read through several charts without moving the state.
- [Study 35 — the safety brain that forgets](Study-35-The-Safety-Brain-That-Forgets) — what happens when a system that does not keep its own state is asked the same question twice.
- [Zero Float · Zero Shear](Zero-Float-Zero-Shear-Paradigm) — why the cosine order is cross-multiplied in 256-bit integers rather than divided in `Double`.
