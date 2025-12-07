import 'dart:math';

String getRandomSymbolFromString(String pattern) {
  if (pattern.isEmpty) return '';
  Random rnd = Random.secure();
  return pattern[rnd.nextInt(pattern.length)];
}

String genPas(
  int length,
  bool useLowerCase,
  bool useUpperCase,
  bool useNumbers,
  bool useSpecialSymbols,
) {
  String _shuffleString(String input) {
    Random rnd = Random.secure();
    final chars = input.split('');
    for (int i = chars.length - 1; i > 0; i--) {
      final j = rnd.nextInt(i + 1);
      final temp = chars[i];
      chars[i] = chars[j];
      chars[j] = temp;
    }
    return chars.join();
  }

  Map<String, String> patterns = {
    'upper': 'ABCDEFGHIJKLMNOPQRSTUVWXYZ',
    'lower': 'abcdefghijklmnopqrstuvwxyz',
    'numbers': '0123456789',
    'special': '!@#\$%^&*()_-+=[]{}|;:,.<>?',
  };

  List<String> enabledPatterns = [];
  if (useUpperCase) enabledPatterns.add(patterns['upper']!);
  if (useLowerCase) enabledPatterns.add(patterns['lower']!);
  if (useNumbers) enabledPatterns.add(patterns['numbers']!);
  if (useSpecialSymbols) enabledPatterns.add(patterns['special']!);

  if (enabledPatterns.isEmpty) return '';

  String combinedPattern = enabledPatterns.join();

  String result = '';
  if (useUpperCase) result += getRandomSymbolFromString(patterns['upper']!);
  if (useLowerCase) result += getRandomSymbolFromString(patterns['lower']!);
  if (useNumbers) result += getRandomSymbolFromString(patterns['numbers']!);
  if (useSpecialSymbols)
    result += getRandomSymbolFromString(patterns['special']!);

  if (result.length >= length) {
    return _shuffleString(result.substring(0, length));
  }

  Random rnd = Random.secure();
  for (int i = result.length; i < length; i++) {
    result += getRandomSymbolFromString(combinedPattern);
  }

  return _shuffleString(result);
}
