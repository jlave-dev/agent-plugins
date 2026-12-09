The director can tell clients, **“At cutoff, the dispatch receipts matched the number of items due for every SKU at every store.”** Whether every due order shipped in full remains unverified.

Suppose orders A and B each called for one unit of the same SKU at the same store. Two receipts for A and none for B would pass the check, even though B was unfulfilled.

To verify the stronger claim, compare quantities by **order ID, store, and SKU** across both exports, treating a missing group as zero. If every group matches and the receipts confirm dispatch, the director can say every due order shipped in full.
