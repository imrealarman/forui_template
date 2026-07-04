const _persianDigits = {
  '0': '۰',
  '1': '۱',
  '2': '۲',
  '3': '۳',
  '4': '۴',
  '5': '۵',
  '6': '۶',
  '7': '۷',
  '8': '۸',
  '9': '۹',
};

/// Converts all Western digits (`0`–`9`) in [value] to Persian digits (`۰`–`۹`).
///
/// ```dart
/// fpn(123);       // '۱۲۳'
/// fpn('Price: 50'); // 'Price: ۵۰'
/// ```
String fpn(Object? value) {
  if (value == null) return '';

  return value.toString().replaceAllMapped(
    RegExp(r'[0-9]'),
    (match) => _persianDigits[match.group(0)!]!,
  );
}
