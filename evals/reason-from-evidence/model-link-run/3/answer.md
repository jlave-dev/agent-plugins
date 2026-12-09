**Initially, no. After calibration, yes.** The matched scanner reading gives actual dispatch time as `17:00:40 − offset`.

| Incident offset | Possible actual dispatch time, inclusive | Missed-deadline claim |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts:** A +40-second offset puts dispatch exactly at 17:00:00, which counts as on time. A +20-second offset puts it 20 seconds late. Both fit the reading. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed:** Even the earliest possible dispatch was 20 seconds late. |

Lean verified the deduction from the stated premises, including fractional-second offsets. The range proofs use `propext`, `Classical.choice`, and `Quot.sound`. The two example histories use no axioms. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. [Proof file](./Dispatch.lean)
