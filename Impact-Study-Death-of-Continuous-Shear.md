# Impact study — Integer courts across domains

**Status: PUBLIC SYNTHESIS — 2026-08-23 · rewritten 2026-10-07 to report only what the substrate computes**  
**Anchors:** [The lattice holds](The-Lattice-Holds) · Studies [11](Study-11-Ehrhart-Volume-Results) · [12](Study-12-Quantum-Parallel-Repetition-Results) · [13](Study-13-Connes-Rigidity-Results) · [21](Study-21-Stellar-Dynamo-Shear) · court endpoints: [Affine.Earth lattice endpoints](Affine-Earth-Lattice-Endpoints)

RENAMED 2026-10-14 — this page was titled "Impact Study — Integer courts across domains". Every impact page leads with "Impact study —".

**Live courts:** [explore every role on affine.earth](Affine-Earth-Lattice-Endpoints) — `GET /language-invariant/games` → `lattice_courts` lists every domain and role the running membrane serves. Physics / health / finance / cs / fluids ingest on the same membrane.

**Door:** [Integer courts across domains](Death-of-Continuous-Shear) · [Impact study — Studies 11, 12, 13](Impact-Study-Fourier-Phantom) · [Stellar dynamo](Impact-Study-Stellar-Dynamo-Kill-Shot) — Study 21 integer step court

CORRECTED 2026-10-07 — this page declared the continuous equations of physics, health, finance, computer science and fluid engineering "dead as seals", graded each against Studies 11–13, and printed "5/5 WIN · 5/5 float MISS", "4/4 WIN · 4/4 float MISS" and "5/5 WIN · 5/5 float MISS" as sealed scores. No float method was run for any of them. Study 11's float column came from an integer predictor that summed \(\lvert\det\rvert\) over every vertex-0 simplex of the vertex list (three triangles for the unit square, so 216 at \(t=12\) against the counted 169; the page's error column +47, −19, −167, +47, +835 came from the earlier Python grader's rounding of the same sum), Study 12's from the constant `751/1000`, and Study 13's from \(|q|+|r|+1\); no ledger or grader for Studies 12 or 13 exists in the tree. The reproduce block named three Python graders, two of which do not exist, and a "SHA256d lock" `9921436c…69b5` that names no payload. The judgments, scores, error column and reproduce block are removed; git keeps the 2026-08-23 text.

---

## 1. The arithmetic the courts use

\[
x \;=\; \frac{n}{d}\in\mathbb{Q},\quad n,d\in\mathbb{Z},\quad d>0,\qquad
\frac{a}{b} < \frac{c}{d} \iff a\cdot d < c\cdot b,\qquad
\frac{a}{b}+\frac{c}{d}=\frac{ad+bc}{bd}
\]

Values are exact `Int64` integers and rationals; quantities on the wire are milli- and micro-unit integers. In the Study 11 and Study 12 laws a value that leaves `Int64` is refused, never wrapped. A vQbit stays on the manifold by construction:

\[
\mathrm{phase}^2 + \mathrm{amplitude}^2 = 1 \quad\text{(exact rationals).}
\]

The check is `vQbit.isUnitNorm` in `cells/xcode/Sources/GaiaFTCLCore/VQbitPrimitive.swift`: `vQbit.init` traps unless \(p_n^2 a_d^2 + a_n^2 p_d^2 = p_d^2 a_d^2\). It multiplies with Swift's wrapping `&*`, so the check is exact only while those products stay inside `Int64`.

The Study 11, 12 and 13 court calls named in section 4 each returned one structuredContent on all nine cells (measured 2026-10-07).

---

## 2. The three conjecture courts — what the law prints

| Court | Law | Print (`gaiaftcl prove conjecture-workload`) |
|---|---|---|
| Study 11 `geometry` | \(L_P(t)=\lvert tP\cap\mathbb{Z}^d\rvert\); \(\mathrm{vol}=\Delta^d L(0)/d!\) | five corpus polytopes WIN on the polynomial, reference and volume arms; `unit_square` \(L(12)=169\), \(L(t)=t^2+2t+1\), volume `1/1`; `hle_poly_d3` \(L(12)=1469\), \(L(t)=\tfrac23t^3+2t^2+\tfrac73t+1\), volume `2/3` |
| Study 12 `chance` | per-round CHSH classical value enumerated exactly; discrete rate \(W_n=(3/4)^n\in\mathbb{Q}\) | per-round `3/4`; `9/16`, `81/256`, `6561/65536` at \(n=2,4,8\); four rows WIN |
| Study 13 `algebra` | relator-reduced word → \(L(w)=(q,r)\in\mathbb{Z}^2\) and its rigid class | `Z2_a2b` `(0,1)` `RIGID_CYCLE` … `S3_abab` `(2,2)` `RIGID_BOUNDED`; five words WIN |

Full tables: [Study 11 Results](Study-11-Ehrhart-Volume-Results) · [Study 12 Results](Study-12-Quantum-Parallel-Repetition-Results) · [Study 13 Results](Study-13-Connes-Rigidity-Results).

---

## 3. Domain courts on the same membrane

Each court reads named integer keys for a role and answers with its marker. The law string each one applies is printed in its catalog entry: `math_court` with an empty `domain` returns the catalog, and `GET /language-invariant/games` → `lattice_courts` lists the same entries.

| Domain | Marker | Role keys (role: keys) |
|---|---|---|
| `physics` | `PHYSICS_TABLE_IS_THE_COURT` | experimentalist, detector: `clock`, `track`, `table_counts` · theorist: `clock`, `track` |
| `health` | `HEALTH_DOSE_IS_RATIONAL` | clinician: `mass_milli`, `vol_milli`, `tau_s` · pharmacist: `mass_milli`, `vol_milli` · trialist, regulator: `arm_counts`, `clock` |
| `finance` | `FINANCE_TICK_IS_THE_COURT` | trader, clearing: `lots`, `ticks` · risk: `loss_ticks`, `threshold_ticks` · auditor: `lots`, `ticks`, `loss_ticks` |
| `cs` | `CS_NO_FLOAT_SEAL` | compiler: `num`, `den` · consensus: `payload_sha256d` · ml_engineer: `label_int`, `score_num`, `score_den` |
| `fluids` | `FLUID_INTEGER_FLUX` | designer, certifier: `phi_in`, `phi_out` · cfd_vendor: `phi_in`, `phi_out`, `residual_int` · operator: `origin_s`, `arrival_min` |

A decimal-point value in a read key is refused as `REFUSED_FLOAT`; an empty `source` is refused as `REFUSED_UNATTRIBUTED`. With no instance posted, the `health`, `finance`, `cs` and `fluids` courts answer `REFUSED_NO_INSTANCE`, byte-identical on 9/9 cells (measured 2026-10-07).

---

## 4. Reproduce

```bash
gaiaftcl prove conjecture-workload
```

Public court: `POST https://affine.earth/language-invariant/mcp`, tool `math_court`, with `domain` `geometry` (`polytope_id=unit_square`, `dilation=12`), `chance` (`rounds=3`) or `algebra` (`word=Z2_a2b`).

[Peer-review bundle](Peer-Review-Conjecture-Bundle) · [The lattice holds](The-Lattice-Holds)

---

## 5. What this page does

- Shows what each court prints, and only that
- Points to Study 21, which reads four integers (see its page)
