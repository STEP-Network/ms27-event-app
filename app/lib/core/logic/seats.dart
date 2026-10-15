/// Masterclass seat arithmetic (prototype `seatsLeft`).
///
/// [capacity] is the room size, [bookedByOthers] the server-side count excluding
/// the current attendee, and [mine] whether this attendee holds a seat.
int seatsLeft({required int capacity, required int bookedByOthers, required bool mine}) =>
    capacity - bookedByOthers - (mine ? 1 : 0);

/// Total booked including the attendee's own seat, used for the capacity bar.
int seatsBooked({required int capacity, required int bookedByOthers, required bool mine}) =>
    capacity - seatsLeft(capacity: capacity, bookedByOthers: bookedByOthers, mine: mine);

/// Fill ratio 0…1 for the capacity bar.
double fillRatio({required int capacity, required int booked}) =>
    capacity <= 0 ? 1 : (booked / capacity).clamp(0, 1).toDouble();

bool isFull({required int capacity, required int bookedByOthers, required bool mine}) =>
    seatsLeft(capacity: capacity, bookedByOthers: bookedByOthers, mine: mine) <= 0;
