**The checker establishes the 10-bay limit for its atomic accept step. Production can overbook if two dispatchers can both commit bookings based on the same earlier total.** A unique sequence number orders the appends. It says nothing about which bookings each dispatcher saw when checking capacity.

For example, start with an empty log. Two dispatchers each read 0 and approve a request for 6 bays. If both appends succeed, the first log entry brings the total to 6 and the second brings it to **12**, each with a unique sequence number. If the second dispatcher reads after the first append, it sees 6 and rejects the request. Both schedules fit the description. Whether overbooking has occurred is unknown.

I checked the serial bound and both examples in Lean 4.36.0. Replay with `lean Booking.lean` using Lean core. The bound uses no axioms, and the examples use only propositional extensionality. [Lean proof](<./Booking.lean>)

**For launch sign-off, inspect the production commit path.** Verify what prevents the second 6-bay append from succeeding on its stale read, such as a lock spanning the read and append or an atomic version check that forces a fresh capacity decision.
