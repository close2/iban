import 'package:iban/iban.dart';
import 'package:test/test.dart';

void main() {
  test('Specifications of the same country do not share their structure', () {
    const iban = 'DE89370400440532013000';
    const digits = Specification('DE', 22, 'F18', iban);
    const letters = Specification('DE', 22, 'U18', iban);

    // In both orders, as the first call used to decide for all others.
    expect(digits.isValid(iban), isTrue);
    expect(letters.isValid(iban), isFalse);
    expect(digits.isValid(iban), isTrue);
  });

  test('A custom specification does not affect the built-in one', () {
    const example = 'NL91ABNA0417164300';
    const custom = Specification('NL', 18, 'F14', example);

    expect(custom.isValid(example), isFalse);
    expect(isValid(example), isTrue);
  });
}
