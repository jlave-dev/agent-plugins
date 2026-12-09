---
name: reason-from-evidence
description: Investigate evidence with explicit hypotheses and justified conclusions. Use when debugging systems, analyzing incidents or reports, reducing possible explanations, finding missing evidence, or separating proof, consistency, probability, and speculation.
---

# Reason from Evidence

Lead with the weakest claim that answers the decision. Give the scope, time
window and system boundary. Preserve volatile evidence before testing.

## Investigate

1. Keep a ledger: ID, observation or report, source, time, scope, reliability
   and dependencies. Separate “the log records X” from “X happened.” Identify
   accepted facts, constraints and assumptions. Normalize clocks and terms.
   Isolate contradictory premises before drawing inferences.
2. Generate competing explanations, including measurement error and other
   causes. For each, distinguish necessary predictions from expected ones.
   Seek disconfirming observations. Only eliminate a possibility when a trusted
   premise excludes it. Claim exhaustiveness only with justification.
3. Rank viable explanations using stated base rates and likelihoods, or give
   an explicit ordinal basis and uncertainty. Count shared sources once.
   Absence matters only if detection was reliable. If one hypothesis implies
   another, retain stronger detail only when its added commitments have support.
4. Choose the smallest safe test on which survivors differ. Account for cost,
   delay and evidence loss. Revise earlier conclusions when premises change.
   Stop when the decision threshold is met, one action works across survivors,
   or another test costs more than its decision value.

## Classify each claim

- **Logically entailed** — true in every admissible history.
- **Refuted** — false in every admissible history.
- **Consistent with the facts** — at least one history fits; viability alone
  supplies no weight.
- **Likely** — ranks above alternatives on a stated evidential basis.
- **Speculative** — little positive support.
- **Unknown** — evidence is insufficient to decide.

Report supporting evidence IDs, assumptions, conflicts and surviving
alternatives. For each material assumption, give its support and what
withdrawing it changes. Finish with the next discriminating observation.

## When replay helps

Use Lean when a reviewer needs to replay a decision-relevant deduction,
such as certifying a bound across uncertainty or testing a disputed rule.
If the decision turns on which record matches reality, preserve and inspect
independent evidence first. Formalizing a missing measurement as a free
variable adds little. See the [framework guide and latency example](references/framework-guide.md).

When the conclusion depends on whether deployed code enforces a modeled rule,
record that assumption and use `verify-behavior`, if available, to check it
against the implementation.

- State the original claim and map model premises to ledger entries. For a
  universal verdict, prove it over the claimed domain, or prove that every
  admissible original case maps to a fitting model case and that its verdict
  implies the original verdict. For possibility, show the witness is realizable
  in the original domain. For any unchecked link, report the exact assumption,
  affected cases and narrower checked theorem. Comments and samples do not
  establish a universal link.
- Exhibit a fitting history, including any added assumptions, to rule out
  vacuous entailment. Prove the verdict or its negation for every fitting
  history. To show the evidence leaves it open, exhibit two fitting histories
  with opposite outcomes. Failure to find a proof establishes neither.
  Calling a premise necessary requires the reverse implication.
- Save the proof, run it, inspect `#print axioms` for each theorem and witness.
  Report the plain-language theorem, assumptions, file, toolchain, replay
  command and dependencies. Claim Lean verification only after success without
  `sorryAx` or unreviewed axioms. If unavailable, mark the deduction unchecked.
