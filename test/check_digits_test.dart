import 'package:iban/iban.dart';
import 'package:test/test.dart';

/// All values from 00 to 99 which [isValid] accepts as check digits for [bban].
List<String> _acceptedCheckDigits(String countryCode, String bban) => [
      for (var i = 0; i < 100; i++) i.toString().padLeft(2, '0')
    ].where((digits) => isValid('$countryCode$digits$bban')).toList();

void main() {
  // 00, 01 and 99 are congruent (mod 97) to 97, 98 and 02, but can not be the
  // result of the check digit calculation (98 - remainder).
  test('Check digits 00, 01 and 99 are rejected', () {
    expect(isValid('DE97370400440532000052'), isTrue);
    expect(isValid('DE00370400440532000052'), isFalse);

    expect(isValid('DE98370400440532000034'), isTrue);
    expect(isValid('DE01370400440532000034'), isFalse);

    expect(isValid('DE02370400440532000016'), isTrue);
    expect(isValid('DE99370400440532000016'), isFalse);
  });

  test('Every BBAN has exactly one pair of valid check digits', () {
    for (var i = 0; i < 200; i++) {
      final bban = '370400440532${i.toString().padLeft(6, '0')}';
      expect(_acceptedCheckDigits('DE', bban), hasLength(1), reason: bban);
    }
  });
}
