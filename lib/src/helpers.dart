part of '../iban.dart';

const int _digit0 = 48; // '0'.codeUnitAt(0)
const int _digit9 = 57; // '9'.codeUnitAt(0)
const int _upperA = 65; // 'A'.codeUnitAt(0)

/// Calculates the remainder (mod 97) of an IBAN as specified in ISO 13616: the
/// first 4 characters are moved to the end and letters are replaced by numbers
/// (A = 10, B = 11, ..., Z = 35). The remainder of a valid IBAN is 1.
///
/// The [iban] must have at least 4 characters and only consist of ASCII letters
/// and digits.
int _mod97(String iban) {
  var remainder = 0;
  for (var i = 4; i < iban.length; i++) {
    remainder = _appendMod97(remainder, iban.codeUnitAt(i));
  }
  for (var i = 0; i < 4; i++) {
    remainder = _appendMod97(remainder, iban.codeUnitAt(i));
  }
  return remainder % 97;
}

/// Appends the number for the character [code] to the decimal number [value].
///
/// The result is congruent (mod 97) and always less than 10^9. It is only
/// reduced when necessary, because this is much faster than for every character.
int _appendMod97(int value, int code) {
  final int result;
  if (code <= _digit9) {
    result = value * 10 + (code - _digit0);
  } else {
    // Clearing bit 0x20 converts lowercase letters to uppercase.
    result = value * 100 + ((code & ~0x20) - _upperA + 10);
  }
  return result < 10000000 ? result : result % 97;
}
