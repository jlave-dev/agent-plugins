**The checker establishes the 10-bay limit for its model. The launch review cannot certify that limit for production.** In the model, each acceptance checks capacity and updates the total in one step. In production, sequence numbers order the appends, but two dispatchers can check capacity before either appends.

For example, with 9 bays booked, two dispatchers could each read 9 and accept a one-bay request. Their appends would receive consecutive sequence numbers and bring the total to 11. If the second dispatcher read after the first append, it would see 10 and reject its request. Overbooking is therefore possible under the described behavior. Whether it has occurred is unknown.

Before signing off, verify what happens when both dispatchers read 9. Does the production commit path recheck capacity atomically, reject a stale append, or otherwise prevent both bookings from committing?
