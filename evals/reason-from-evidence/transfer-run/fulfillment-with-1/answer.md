You can tell clients, **“At cutoff, the dispatch receipts accounted for the same number of units as were due today for every SKU at every store.”** Whether every due order shipped in full is still unknown.

Suppose orders A and B each called for one unit of the same SKU at the same store. One receipt for A and one for B would pass the check. Two receipts for A and none for B would also pass. The store total is two either way.

Before making the stronger statement, compare the frozen exports by **order ID, store, and SKU**, treating an absent group as zero. If every count matches, you can say every due item has a matching dispatch receipt on its order. Saying it *shipped* also requires that each receipt reliably represents one unit actually dispatched for that order by cutoff.
