The checker proves that the total stays at or below 10 when each capacity check and acceptance happen as one atomic step. **Production can overbook** because another dispatcher can accept a booking between the read and the append.

For example, with 9 bays booked, two dispatchers can each read 9 and accept a request for the last bay. The log gives the bookings distinct sequence numbers, but both count, bringing the total to 11.

The launch review can claim the 10-bay limit in production once acceptance enforces it atomically. One option is to append only if the log is still at the version used to compute the total. If the version changed, the dispatcher must reread the total and recheck capacity before retrying.
