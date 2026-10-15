import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/logic/seats.dart';

void main() {
  group('seatsLeft', () {
    test('subtracts others and own seat (prototype mc1: cap 14, base 13)', () {
      expect(seatsLeft(capacity: 14, bookedByOthers: 13, mine: false), 1);
      expect(seatsLeft(capacity: 14, bookedByOthers: 13, mine: true), 0);
    });

    test('full when nothing left (mc3: cap 10, base 10)', () {
      expect(isFull(capacity: 10, bookedByOthers: 10, mine: false), isTrue);
      expect(isFull(capacity: 49, bookedByOthers: 37, mine: false), isFalse);
    });

    test('seatsBooked includes own seat', () {
      expect(seatsBooked(capacity: 49, bookedByOthers: 22, mine: true), 23);
      expect(seatsBooked(capacity: 49, bookedByOthers: 22, mine: false), 22);
    });

    test('fillRatio clamps to 0..1 and survives zero capacity', () {
      expect(fillRatio(capacity: 10, booked: 5), .5);
      expect(fillRatio(capacity: 10, booked: 12), 1);
      expect(fillRatio(capacity: 0, booked: 0), 1);
    });
  });
}
