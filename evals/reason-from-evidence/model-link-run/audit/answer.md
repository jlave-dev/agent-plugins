**Initially, no. After calibration, yes.** For the correctly matched event, let \(o\) be the scanner offset in seconds. Actual dispatch was \(40-o\) seconds after 17:00:00. Because the deadline is inclusive, dispatch was late exactly when \(o<40\).

| Incident offset | Possible actual dispatch times, inclusive | Verdict |
|---|---|---|
| −60 to +60 seconds | 16:59:40 to 17:01:40 | **Consistent with the facts:** Both outcomes fit. At +40, dispatch was exactly on time. At +20, it was 20 seconds late. |
| +10 to +20 seconds | 17:00:20 to 17:00:30 | **Logically entailed:** Every admissible dispatch was at least 20 seconds late, including for fractional offsets. |

**What Lean checked.** I replayed the supplied [Dispatch.lean](./Dispatch.lean) intact with `elan run leanprover/lean4:v4.36.0 lean Dispatch.lean`. All three theorems passed. `boundaryWitness` and `missedWitness` check the integer examples +40 and +20 without axioms. `calibratedMiss` proves that every integer `offsetFloor` in `[10, 20]` satisfies `0 < 40 - offsetFloor`. Its proof uses only the upper bound and depends on `propext` and `Quot.sound`.

**Scope of the certificate.** Lean treats `offsetFloor` as an integer input. The link to the actual offset appears only in comments. For a real offset \(o\), that link is valid: \(10\le o\le20\) implies \(10\le\lfloor o\rfloor\le20\), and \(40-\lfloor o\rfloor=\lceil40-o\rceil\), which is positive exactly when actual dispatch is late. The file does not formalize those steps. The calibrated verdict follows directly from the stated incident evidence, while the machine-checked certificate covers the integer calculation.
