**Initially, no.** Actual dispatch time equals 17:00:40 minus the offset. With an offset from −60 to +60 seconds, dispatch could have occurred anywhere from **16:59:40 through 17:01:40**. An offset of +40 seconds puts dispatch exactly at 17:00:00, which counts as on time. An offset of zero puts it 40 seconds late. Both outcomes are **Consistent with the facts**.

**After calibration, yes.** An offset of +20 seconds gives the earliest possible dispatch, **17:00:20**. An offset of +10 seconds gives the latest, **17:00:30**. Dispatch was therefore **20 to 30 seconds late**. Given the matched reading and the calibration’s stated incident bound, a missed deadline is **Logically entailed**.

Lean checked the arithmetic model over rational seconds using `propext`, `Classical.choice`, and `Quot.sound`. Replay with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. [Proof file](./Dispatch.lean)
