# Peer-review conjecture bundle — Studies 11–13

**Status: THE BUNDLE IS THE PROVER.**  
Git history has **no** prior `Peer-Review-Conjecture-Bundle.md` (deleted-file search empty). The press sidebar linked this title anyway. This page is the honest home.

---

## What you re-run

```bash
gaiaftcl prove conjecture-workload
```

| Study | Engine | Results page | Marker |
|---|---|---|---|
| 11 Ehrhart | `EhrhartVolumePipeline` | [Study 11 Results](Study-11-Ehrhart-Volume-Results) | `STUDY11_EHRHART_VOLUME_PROVEN` |
| 12 QPR | `QuantumParallelRepetitionEngine` | [Study 12 Results](Study-12-Quantum-Parallel-Repetition-Results) | `STUDY12_QPR_PROVEN` |
| 13 Connes | `ConnesRigidityEngine` | [Study 13 Results](Study-13-Connes-Rigidity-Results) | `STUDY13_CONNES_RIGIDITY_PROVEN` |

Source: `cells/xcode/Sources/InvariantCompiler/ConjectureWorkloadProver.swift`  
CLI: `cells/xcode/Sources/GaiaFTCLCLI/Commands/ProveConjectureWorkloadCommand.swift`  
Catalog copy: `NPHardCatalog` rows `ehrhart-volume`, `qpr-repetition`, `connes-rigidity`.

`allPass` requires every Study 11 corpus row WIN plus the shard partition summing to the whole count, every Study 12 round count WIN, and every Study 13 corpus word WIN (`ConjectureWorkloadProver.swift:56-65`).

CORRECTED 2026-10-08 — this line read “Study 11 primary+adversary+shard OK, Study 12 all WIN, Study 13 at least 4 WIN”, and the list below said Studies 12/13 carried planted-miss adversaries and Study 11 a float triangulation adversary. Those comparisons were removed from the engines on 2026-10-07 and Study 13 now requires every word (the prover's own CORRECTED header); this page now states the condition the code evaluates.

---

## What this bundle is not

- Not a third-party journal referee report.
- Not a recovered PDF.
- Raz and Connes stand as they are in their original languages.
- Not a comparison against another method: each verdict reads only that engine's own law arms.

Public ingest faces: `math_court` domains `geometry`, `chance`, `algebra`.
