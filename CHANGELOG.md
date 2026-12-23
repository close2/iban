# Changelog

## 1.3.0

This release fixes `isValid` in both directions: valid IBANs which were rejected
are now accepted, and some invalid ones are no longer reported as valid. The API
is unchanged.

**Now accepted**
- Add YE (Yemen)
- Fix BF (Burkina Faso) and ML (Mali): BF had the wrong length, so every real IBAN was rejected
- Allow letters where the current registry does: BR, GT, LC, OM, UA

**Now rejected**
- Non-ASCII characters which turn into ASCII letters in uppercase, for instance `ı` or `ſ`
- The check digits `00`, `01` and `99`, which can not be the result of the check digit calculation
- Letters or digits which the registry does not allow at that position: AE, PK, TN, TR, VA

If you have stored IBANs which were validated with an older version, some of them
might not be valid anymore.

**Other changes**
- `isValid` is more than twice as fast
- Remove the dependency on `mod97`. The package has no dependencies anymore
- Custom `Specification`s no longer influence other specifications of the same country
- `getExample` returns different examples for BF and ML

## 1.2.0
- Add MA (Morocco) IBAN and sync specifications with `ibankit-js` (`FK`, `MN`, `NI`, `OM`, `RU`, `SD`, `SO`, `CF`, `CG`, `DJ`, `GA`, `GQ`, `HN`, `KM`, `NE`, `TD`, `TG`)
- Require Dart `^3.0.0`, migrate linter rules from `pedantic` to `lints`, and cache compiled `RegExp`s lazily without a manual build step

## 1.1.0
- add LY (Libya IBAN)

## 1.0.1
- only strip spaces when validating

## 1.0.0
- null safety version
  Thanks: https://github.com/alex0711

## 0.2.1
- Fix special character bug.  
  We need to first remove special characters and only then verify the min length.

## 0.2.0
- Sync specifications to iban.js specifications
- restrict sdk to >=2

## 0.1.2

Thanks to https://github.com/yapcwed
- Switch to `pedantic` linter rules
- Fix analyzer issues

## 0.1.1

Thanks to https://github.com/haarts
- do not allow ibans shorter than 2 characters (crashed on 0 characters)
- fix formatting

## 0.1.0

- dart 2 support

## 0.0.1

- Initial version, created by Stagehand
