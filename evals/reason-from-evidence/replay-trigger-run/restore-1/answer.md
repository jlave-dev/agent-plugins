**No.** Tell the incident lead, “The restore tool reads manifest B, which omits `payroll`. Manifest A lists it for the same claimed snapshot and generation. Both signatures verify. Whether `payroll` was deleted is **Unknown:** we have conflicting records and no established deletion event.”

**Logically entailed:** A and B disagree about membership. If both refer to the same immutable state, scope, and object identity, at least one misstates membership. Signature verification alone cannot establish which one is accurate. The restore tool’s choice of B identifies its input. An omission in a restore driven by B would repeat the same evidence.

| Possible history | Status | Evidence that would distinguish it |
|---|---|---|
| `payroll` was present at the snapshot cutoff and B omitted it. | **Consistent with the facts:** A lists it. | An independently preserved snapshot index or committed root showing the exact object version as a member. |
| `payroll` was absent at the cutoff and A listed it in error. | **Consistent with the facts:** B omits it. Prior deletion and never having been present both fit. | Independent membership evidence at the cutoff. To establish deletion, trace the same object from prior presence through a committed removal. |
| A and B were generated from different roots, scopes, or naming rules under the same generation label. | **Consistent with the facts:** The shared label is a claim in the records. | Compare signed identifiers, source roots, writer inputs, and the exact key bytes used for `payroll`. |

**Preserve and inspect in this order.**

1. **Capture what restore actually selected.** Before retries, cache eviction, or regeneration, preserve the exact signed bytes of A and B, their signatures and verification material, and the resolver pointer, cache entry, and logs that identify B by digest. Record hashes, sources, and collection times. Preserve expiring commit, object-version, and deletion records for the relevant interval.
2. **Resolve snapshot membership independently.** Compare the signed snapshot identifiers, generation, scope, and roots. Check the exact `payroll` key and version against an independently retained commit record or snapshot index. A current object lookup answers a different question from membership at the snapshot cutoff.
3. **Establish the event before reporting deletion.** Look for a committed removal or tombstone tied to the previously present object in the relevant namespace, and place it relative to the cutoff. If the evidence establishes only absence at the cutoff, report that narrower finding.
