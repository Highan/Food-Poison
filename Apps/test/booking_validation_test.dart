import 'package:flutter_test/flutter_test.dart';

bool isValidBooking(int quantity, int stock) {
  return quantity > 0 && quantity <= stock;
}

void main() {
  group('Booking Validation Test', () {
    test('Quantity valid', () {
      expect(isValidBooking(2, 10), true);
    });

    test('Quantity zero', () {
      expect(isValidBooking(0, 10), false);
    });

    test('Quantity exceeds stock', () {
      expect(isValidBooking(15, 10), false);
    });

    test('Negative quantity', () {
      expect(isValidBooking(-1, 10), false);
    });
  });
}
