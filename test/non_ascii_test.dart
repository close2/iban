import 'package:iban/iban.dart';
import 'package:test/test.dart';

void main() {
  group('Non-ASCII characters which upper-case to ASCII are rejected', () {
    const lookalikes = {
      'dotless i (U+0131)': '\u0131T60X0542811101000000123456',
      'long s (U+017F)': 'E\u017F9121000418450200051332',
      // Only expands to `FI` on the web, where toUpperCase does full case
      // mapping.
      'fi ligature (U+FB01)': '\uFB012112345600000785',
    };

    lookalikes.forEach((name, iban) {
      test(name, () {
        expect(isValid(iban), isFalse);
        expect(isValid(iban, sanitize: false), isFalse);
      });
    });
  });

  test('Every example is still valid in lowercase and with spaces', () {
    for (final spec in specifications.values) {
      final input = toPrintFormat(spec.example).toLowerCase();
      expect(isValid(input), isTrue, reason: input);
      expect(electronicFormat(input), equals(spec.example));
    }
  });
}
