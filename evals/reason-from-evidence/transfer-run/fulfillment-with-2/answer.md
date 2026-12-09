You can tell clients, **“At cutoff, the dispatch receipts showed exactly as many units of each SKU as were due at each store.”** Whether every due order shipped in full is still unknown.

Suppose orders A and B at the same store each called for one unit of the same SKU. One receipt for A and one for B would pass the check. Two receipts for A and none for B would also pass, even if A received both units and B received nothing.

Use the frozen exports to compare item counts for every **order ID, store and SKU**, including keys present on only one side. If every count matches, you can say every due order was recorded as dispatched in full. Saying it *shipped* in full also requires that each receipt reliably identifies the order and represents a unit physically dispatched by cutoff.
