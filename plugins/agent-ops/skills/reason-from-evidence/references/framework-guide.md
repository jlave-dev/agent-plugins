# Framework guide

Use abduction to generate explanations, deduction to eliminate impossible
histories, and induction or Bayesian updating to rank survivors. For hard
constraints use a timeline, truth table, CSP or SMT solver. Use temporal logic
for claims about event order. For causal claims specify the intervention and
which background conditions stay fixed. When records conflict, trace their
dependencies and test each disputed premise separately.

## Example: API latency incident

Version B finished rolling out at 14:03. At 14:05 latency rose, requests
reported pool timeouts, and the pool filled while database CPU stayed normal.
Assume clock skew below one minute. Slow queries, connection leaks, reduced
capacity and other causes remain possible. Suppose a rollback test adds the
first three observations below.

| Measurement | Version-driven history | Transient lock on the affected workload |
|---|---|---|
| Other canary on A, during incident | No retention | No retention |
| Affected canary on B, during incident | Retention | Retention |
| Affected canary on A, after rollback | No retention | No retention |
| Affected canary **had it run A during the incident** | No retention | Retention |

**Evidence and assumptions.** E1 is the reported telemetry, E2 the hypothetical
canary observations, and A1 the clock bound. `Fits` accepts these as inputs.
`ButForB` compares versions on the same canary during the incident.
`versionWitness` and `lockWitness` each prove that their history fits and give
opposite answers to the claim. The lock is a possible explanation.

**Conditional result.** A2 (`PersistenceUnderA`) says that if the affected
canary would have retained on A during the incident, it would still retain on A
after rollback. Under E1, E2 and A1, `causalIffPersistence` proves that A2 is
necessary and sufficient for `ButForB`. The version-driven witness satisfies A2
by that equivalence. A2 has no independent support in the reported measurements.
With A2 the canary claim is **logically entailed**. With A2 withdrawn both
histories remain **consistent with the facts**. A comparison of versions under
matched workload and lock conditions would target the missing outcome. The
mechanism and the cause of overall latency remain **unknown**.

**Replay.** The [Lean source](latency-pilot.lean) uses only Lean core. From the
directory containing the file, run the following with [Elan installed](https://lean-lang.org/install/).
The first command provisions the pinned toolchain if needed.

```text
elan toolchain install leanprover/lean4:v4.36.0
elan run leanprover/lean4:v4.36.0 lean latency-pilot.lean
```

Expected audit output lists only `propext` (propositional extensionality) for the
two witnesses and no axioms for the equivalence.

## Survey example

If completion falls after both a redesign and an audience change, page-level
abandonment can locate the drop. Neither change alone is identified as its
cause. Reproducing a disabled button supports a defect for the tested browser.
A randomized comparison estimates the redesign effect for the tested population.

## Investigation worksheet

Decision and scope → evidence IDs and dependencies → constraints and assumptions
→ competing histories and predictions → conflicts and ranking → weakest
decision-sufficient claim → next test and stop rule.
