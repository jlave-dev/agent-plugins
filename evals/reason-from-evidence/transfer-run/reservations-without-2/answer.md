The checker proved that the total stays at or below 10 when each reservation is checked and added in one atomic step. The launch review cannot make that guarantee for production. **Overbooking is possible.**

Suppose 8 bays are booked. Two dispatchers each read 8 and accept a request for 2 bays. Their appends receive distinct sequence numbers, but both decisions used the same total. The log now records 12 booked bays.

To carry the checker’s guarantee into production, make acceptance conditional on the total still allowing the request at append time. One option is to read the total and its log version together, then append only if that version is still current. If another booking was appended first, the dispatcher must reread the total and recheck capacity.
