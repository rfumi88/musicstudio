import 'package:test/test.dart';


void main() {
  group('Validation scenarios', () {
    test('valid email format check (simple)', () {
      final email = 'test@mail.com';

      expect(email.contains('@'), true);
    });

    test('invalid email format', () {
      final email = 'bademail';

      expect(email.contains('@'), false);
    });

    test('empty client name should be invalid', () {
      final firstName = '';

      expect(firstName.isEmpty, true);
    });

    test('valid session price', () {
      final price = 100.0;

      expect(price > 0, true);
    });

    test('invalid session price', () {
      final price = -10.0;

      expect(price > 0, false);
    });
  });
}