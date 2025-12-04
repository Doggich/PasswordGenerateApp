# Password Generator Flutter App

## 📱 Features
* Customizable password length (8-24 characters)
* Character type selection:
  * Uppercase letters (A-Z)
  * Lowercase letters (a-z)
  * Numbers (0-9)
  * Special symbols (!@#$%^&*...)
* Dark/Light theme toggle
* One-tap password copying to clipboard
* Secure random password generation

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK
* Dart

### Installation

```bash
flutter pub get
flutter run
```

---

## 📖 Usage

1. Select character types using checkboxes
2. Adjust password length with slider
3. Tap "Generate" to create password
4. Tap "Copy" to copy to clipboard
5. Toggle theme with "Light/Dark" button

---

## 🏗️ Project Structure

```text
lib/
├── main.dart
├── src/
│   └── utils/
│       ├── clipBoard.dart
│       └── generatePassWord.dart
```
### 🎨 UI Components

* Password display field (read-only)
* Four checkbox options for character types
* Length slider (8-24)
* Action buttons: Copy, Theme Toggle, Generate

### 🔧 Technical Details

```dart
String genPas(int length, bool useLowerCase, bool useUpperCase, 
               bool useNumbers, bool useSpecialSymbols) {
  String pattern = "";
  if (useUpperCase) pattern += "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
  if (useLowerCase) pattern += "abcdefghijklmnopqrstuvwxyz";
  if (useNumbers) pattern += "0123456789";
  if (useSpecialSymbols) pattern += "!@#\$%^&*()_-+=[]{}|;:,.<>?";
  
  String result = "";
  Random rnd = Random.secure();
  for (int i = 0; i < length; i++) {
    result += pattern[rnd.nextInt(pattern.length)];
  }
  return result;
}
```

### Theme Configuration

* Dark Mode: Indigo with deep orange accents
* Light Mode: Light indigo with orange accents
* Uses `Consolas` monospace font throughout

---

## 📱 Platform Support

* Android
* iOS
* Web
* Desktop (Windows, macOS, Linux)

---

## 🔒 Security

* Uses `Random.secure()` for cryptographically secure random numbers
* Validates at least one character type selected
* No password storage

---

## 📝 Code Highlights

### Main State Variables

```dart
bool IsDark = true;
int passwordLength = 8;
bool upperCase = true;
bool lowerCase = true;
bool numericCase = true;
bool specialSymbolsCase = false;
```

### Validation

```dart
if (upperCase == false && lowerCase == false && 
    numericCase == false && specialSymbolsCase == false) {
  // Show error snackbar
  return;
}
```

### 🛠️ Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
```

---

## ⚠️ Notes

* For production use, consider adding password strength indicators
* Always use strong, unique passwords for important accounts
* This app doesn't store generated passwords
