**Record a fail for the completed week.** The 168 shared selections contribute equally to both pickers’ totals. The incumbent found 14 defective parcels among its exclusive selections. Of the alternative’s 32 exclusive selections, 20 were confirmed sound, so at most 12 could have been defective. Even if all 12 resale parcels had defects, the alternative would finish two short of a tie.

[Replay proof](<./replay.lean>) verified with Lean 4.36.0 and its standard library. Run `lean replay.lean`. The bound uses `propext` and `Quot.sound`. The example attaining the two-parcel gap uses no axioms.
