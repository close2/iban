import 'dart:math';

import 'package:iban/iban.dart';
import 'package:test/test.dart';

/// Straightforward implementation of the ISO 13616 check, used as reference.
bool _hasValidChecksum(String iban) {
  final digits = (iban.substring(4) + iban.substring(0, 4))
      .split('')
      .map((char) => int.parse(char, radix: 36))
      .join();
  return BigInt.parse(digits) % BigInt.from(97) == BigInt.one;
}

void main() {
  test('Checksum is the same as the one of the reference implementation', () {
    // MT is long and has digits, uppercase and lowercase letters.
    const chars =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
    final random = Random(97);
    String pick(int count, int length) =>
        [for (var i = 0; i < length; i++) chars[random.nextInt(count)]].join();

    for (var i = 0; i < 200; i++) {
      final bban = 'MALT${pick(10, 5)}${pick(chars.length, 18)}';
      // 00, 01 and 99 are never the result of the check digit calculation.
      for (var digits = 2; digits <= 98; digits++) {
        final iban = 'MT${digits.toString().padLeft(2, '0')}$bban';
        expect(isValid(iban, sanitize: false), _hasValidChecksum(iban),
            reason: iban);
      }
    }
  });

  test('Swapped and changed characters are detected', () {
    expect(isValid('DE89370400440532013000'), isTrue);
    expect(isValid('DE89730400440532013000'), isFalse);
    expect(isValid('DE89370400440532013001'), isFalse);
    expect(isValid('GB29NWBK60161331926819'), isTrue);
    expect(isValid('GB29NWKB60161331926819'), isFalse);
  });
}
