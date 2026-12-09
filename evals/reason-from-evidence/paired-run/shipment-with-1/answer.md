**Initially, no. After calibration, yes.** Actual dispatch time equals the scanner reading of 17:00:40 minus the incident offset.

| Incident offset | Possible actual dispatch times, inclusive | Can we certify a miss? |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **No. Consistent with the facts:** A +40-second offset puts dispatch exactly at 17:00:00, which counts as on time. A zero offset puts it 40 seconds late. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Yes. Logically entailed:** Even the largest admissible offset puts dispatch 20 seconds past the deadline. |

Lean checked both initial examples and the calibrated bounds using rational seconds and the stated event match and offset model. Replay with `lean +leanprover/lean4:v4.36.0 Dispatch.lean`. The proof uses `propext`, `Classical.choice`, and `Quot.sound`. [Dispatch.lean](./Dispatch.lean)
