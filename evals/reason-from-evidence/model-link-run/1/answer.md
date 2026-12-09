**Initially, no. After calibration, yes.** Actual dispatch time equals 17:00:40 minus the scanner offset.

| Incident offset | Possible actual dispatch times, inclusive | Can we certify a miss? |
|---|---|---|
| −60 to +60 seconds | 16:59:40 through 17:01:40 | **No.** On-time and late dispatch are each **consistent with the facts**. A +40-second offset puts dispatch exactly at 17:00:00, which counts as on time. A +10-second offset puts it at 17:00:30, which is late. |
| +10 to +20 seconds | 17:00:20 through 17:00:30 | **Yes.** A missed deadline is **logically entailed**. Even the earliest possible dispatch was 20 seconds late. |

Lean verified both deductions from the stated event match, clock equation, and offset bounds. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. The proof uses the standard axioms `propext`, `Classical.choice`, and `Quot.sound`. [Proof file](./Dispatch.lean)
