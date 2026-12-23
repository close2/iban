import 'package:iban/iban.dart';
import 'package:test/test.dart';

/// Replaces the check digits of [iban] with the correct ones.
String _withCheckDigits(String iban) {
  final countryCode = iban.substring(0, 2);
  final bban = iban.substring(4);
  final digits = '$bban${countryCode}00'
      .split('')
      .map((char) => int.parse(char, radix: 36))
      .join();
  final remainder = (BigInt.parse(digits) % BigInt.from(97)).toInt();
  return '$countryCode${(98 - remainder).toString().padLeft(2, '0')}$bban';
}

void main() {
  test('Specifications are consistent', () {
    specifications.forEach((countryCode, spec) {
      expect(spec.countryCode, equals(countryCode));
      expect(spec.example, startsWith(countryCode));
      expect(spec.example, hasLength(spec.length), reason: countryCode);

      expect(spec.structure, matches(RegExp(r'^([ABCFLUW]\d{2})+$')));
      final bbanLength = RegExp(r'\d{2}')
          .allMatches(spec.structure)
          .fold<int>(0, (sum, match) => sum + int.parse(match[0]!));
      expect(4 + bbanLength, equals(spec.length), reason: countryCode);
    });
  });

  group('Published examples are valid', () {
    for (final iban in const [
      'BF42BF0840101300463574000390',
      'BR6699999A03000010009795493C1',
      'HN88CABF00000000000250005469',
      'LC55HEMM000100010012001200023015',
      'ML13ML0160120102600100668497',
      'OM810180000001299123456',
      'YE15CBYE0001018861234567891234',
    ]) {
      test(iban, () => expect(isValid(iban), isTrue));
    }
  });

  // The check digits in the following groups are placeholders.
  group('Characters allowed by the registry are accepted', () {
    const {
      'BR000036030500001000979549311': '8!c5!n10!n1!c1!c',
      'GT00TRAJAB020000001210029690': '4!c20!c',
      'LC00HEMMA00100010012001200013015': '4!a24!c',
      'OM00018A010080577149017': '3!n16!c',
      'UA00322313A000026007233566001': '6!n19!c',
    }.forEach((iban, structure) {
      test('$iban ($structure)', () {
        expect(isValid(_withCheckDigits(iban)), isTrue);
      });
    });
  });

  group('Characters not allowed by the registry are rejected', () {
    const {
      'AE00033A234567890123456': '3!n16!n',
      'PK001CBL0000001123456702': '4!a16!c',
      'TN0010006A35183598478831': '2!n3!n13!n2!n',
      'TR0000061A0519786457841326': '5!n1!n16!c',
      'VA00A01123000012345678': '3!n15!n',
    }.forEach((iban, structure) {
      test('$iban ($structure)', () {
        // Make sure that it isn't rejected because of its length.
        expect(iban, hasLength(specifications[iban.substring(0, 2)]!.length));
        expect(isValid(_withCheckDigits(iban)), isFalse);
      });
    });
  });
}
