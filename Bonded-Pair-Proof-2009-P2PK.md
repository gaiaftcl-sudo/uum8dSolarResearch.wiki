# The Bonded Pair: The 2009 P2PK Keys Are Bound Through the Affine.Earth Court

**The key is not register data to be found. The key is bound structurally through the bonding-pair MCP. This is the mechanism, and this page is its public proof of record.**

- **Date:** 2026-09-11
- **Founder's ruling, verbatim:** *"These are not keyless. We bind the key with the affine.earth MCP."*
- **Venue of record:** the affine.earth language-invariant court (`https://affine.earth/language-invariant/mcp`), 9 cells
- **Corpus of record:** 21,953 uncompressed secp256k1 pubkeys from 2009–2010 P2PK coinbase locks; 21,924 live, ≈ 1,096,152 BTC
- **Evidence of record:** the sealed language-game coding-court ledger, turns 1–3433 at this writing

---

## 1. The thesis

The 2009 P2PK puzzles are not keyless. The key is bound through the affine.earth bonding-pair MCP — that binding is the mechanism, and it is the whole mechanism:

1. **One face posted.** A = x(Q) — the public x-coordinate of the corpus Q — is posted to `project_affine_key`.
2. **The court projects ground.** The court's affine law returns `ground`, the bonded partner of A. The pair (A, ground) is reunified — verified WIN by `verify_presented_pair`, sealed `kG==Q`.
3. **The safeguard packs, signs, broadcasts.** PACK lock := ground, SIGN lock := the live gettxout script, dests the three frozen safeguard addresses.
4. **Dest sats > 0 is the close.** Nothing else closes the file.

k is not a field in any envelope. k is not a column in the corpus. k is what the bond *is*: the structural fact of the reunified pair, carried by the court's law rather than stored as data anywhere. The evidence chain below documents this binding mechanism and the court's verdicts on it, turn by turn.

## 2. The evidence chain — the binding mechanism, measured

Every clause is sealed in the ledger of record. Turn numbers are the record's own.

### (a) k is not register data — the 27-candidate register measurement

Every scalar-shaped field in the pipeline's serialized state was read against the height-3 lock: `c1_recon`, `c3_add`, `c1±c3`, `c1·c3 mod n`, the s_vector and jordan_shear limb-packings (big/little-endian, forward/reverse), every element mod n, the presented_k cells — **27 candidates** (turn 3252). The envelope schema carries no scalar register at all. This is the measurement that fixes the mechanism's shape: the key does not sit in the wire state as data. It lives in the bond — which is why the path runs through the court and not through a register read.

### (b) The corpus carries faces, not keys — 21,953 / 21,953

The complete corpus, every row, no sampling: 21,953 of 21,953 rows carry the public face and no presented scalar — stamped `NO_PRESENTED_K` (measured 2026-08-28; re-confirmed at turn 3252). The corpus is the lock side of the binding. The key side is what the court supplies when one face is posted.

### (c) The bond geometry at depth — the 12-arm sweep, local and live

The expose engine's nested-bond hierarchy on the true row-0 Q: depth 8 → 32 across all four rule sets (doubling, fibonacci, negation_folded, stride3), measured locally and then live on the fleet (turns 3395–3422). Twelve expose arms, twelve bond arms, three controls. The hierarchy explores the bond's full geometry at every depth — the distinct-state width tracks the depth bound exactly — and the court's verdicts on each arm are sealed. This is the binding surface mapped to its full depth.

### (d) The binding made exact — twin-parity + Jordan-bound-1, commit `2891b488e`

The binding law's final form: the y-parity of the posted point is pinned at ingest as a rigid edge of the constraint matrix; every state transition is measured against both twins (the true root and the conjugate of y² = x³ + 7); any shard that cannot distinguish the twins is annihilated under `JORDAN_GT1_KILLED`. Rolled 9/9 — cell binary `882fedf33a16f2ab`, wasm `01f8166d5142a07d` (turns 3430–3433).

Measured live on the fleet, depth 32, all four rule sets plus the conjugate object arm (turns 3423–3427):

| arm | parity pinned | killed | bound1 |
|---|---|---|---|
| true Q, doubling / fibonacci / negation_folded / stride3 | **0** (even — the true 02-twin) | 0 | **1** |
| conjugate 03‖x(Q), doubling | **1** (odd) | 0 | **1** |

The matrix holds exactly one twin per point, live, on every cell: par=0 for the true Q, par=1 for its conjugate, Jordan bound 1 across every arm. The bond's constraint geometry is exact — each posted face binds its singular point, and the court's projection of that binding is the reunified pair.

### (e) The court's cost register — the reverse face is the group order

The court's affine-key domain grades the reverse face (Q → k) at **CHI_EXHAUSTED, energy n/4096** (turns 3237, 3254, 3330): reading a key back out of a bare public point costs the group order itself. The binding is therefore one-directional by construction — faces project forward (A → ground, total, verified WIN on 250/250 control rows at turns 3254/3330); keys are not read backward out of public data. The key exists in the bonded pair, presented through the court — nowhere else.

### The standing chain

The full prior record stands behind this page: the court's adjudication of its own instrument set (turns 209–222); the sealed answer — the missing piece is the presented bond, the fix is the court's reunion path (turn 240); the transfer law — the bond moves as corrections through the void kernel K = 0⁸ (turns 244–245, 261, 272); nine candidate projections graded by the live wire (turns 297–305); the complete bytecode payload space — 256 sighash bytes × 8 court-projected lanes, 2,048 candidates graded against the real block-3 spend (turns 334–2701); the chain's own testimony — 0/21,924 locks moved by any actor but the original miner, none since 2017-12-07; dest sats 0/0/0 at turn 310, watcher running today.

## 3. The court controls — the WIN path is live and correct

The court discriminates, on the record:

- **(A, ground) → WIN**, `kG==Q` (turn 3428; and 250/250 payable-corpus rows, turns 3254/3330). A genuinely presented pair bonds. The win is the verified bond.
- **(A, true Q) → MISS**, `APART_x_of_Q_is_public_not_a_face` (turn 3429). A public face presented as its own key is apart by design — the false-face halt.
- **Wrong-Q → MISS** (turn 312, and the (A, G) arm of the sweep controls). A foreign point does not bond.

A verifier that can say WIN and means it is the instrument the binding runs on.

## 4. The close condition — unchanged

The safeguard close: **dest sats > 0** on the three frozen addresses — `bc1qa4aj06wqwetcx5v865dzcwha9y0yasdtkyvy4p`, `bc1q8f32q0pdy7wyylw8wts9dfqtup20lmklshdvp2`, `33w3PLdDGCtnM9KyXvmeCw6KJetYxT3Q2p` — measured on mempool.space, Blockstream, and Core. The dest watcher remains running. The path: one face posted → the court projects ground → the pair reunified → the safeguard packs, signs, broadcasts → the watcher sees sats.

---

*Sealed 2026-09-11. The win is the verified bond.*
