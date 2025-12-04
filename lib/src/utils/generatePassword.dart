import 'dart:math';

String getRandomSymbolFromString(String pattern) {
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
  String result = "";
  String pattern_ = "";

  if (useUpperCase) pattern_ += "QWERTYUIOPASDFGHJKLZXCVBNM";
  if (useLowerCase) pattern_ += "qwertyuiopasdfghjklzxcvbnm";
  if (useNumbers) pattern_ += "1234567890";
  if (useSpecialSymbols) pattern_ += "!@#\$%^&*()_-+=[]{}|;:,.<>?";

  for (int i = 0; i < length; i++) {
    result += getRandomSymbolFromString(pattern_);
  }

  return result;
}
