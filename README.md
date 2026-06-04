# 💬 ChatClone

A cross-platform AI chat interface built with Flutter — clean, fast, and ready to run on Android, iOS, Web, and Desktop.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11+-0175C2?style=flat&logo=dart&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green?style=flat)
![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-lightgrey?style=flat)

---

## ✨ Features

- 🤖 **AI Chat Interface** — Conversational UI inspired by modern chat applications
- 📎 **File Attachments** — Pick and send files directly from your device using `file_picker`
- 🌐 **HTTP Integration** — Connects to a backend or AI API via REST
- 🎨 **Google Fonts** — Beautiful, customizable typography powered by `google_fonts`
- 📱 **Cross-Platform** — Runs on Android, iOS, Web, macOS, Windows, and Linux
- ⚡ **Flutter 3 + Dart 3** — Built on the latest stable Flutter SDK

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) `^3.11.1`
- Dart `^3.11.1`
- Android Studio / Xcode (for mobile targets)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/Shafayatur/ChatClone.git
cd ChatClone/frontend

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

To target a specific platform:

```bash
flutter run -d chrome        # Web
flutter run -d android       # Android
flutter run -d ios           # iOS
flutter run -d macos         # macOS
```

---

## 🛠️ Tech Stack

| Package | Purpose |
|---|---|
| [`http`](https://pub.dev/packages/http) | REST API calls to backend/AI service |
| [`file_picker`](https://pub.dev/packages/file_picker) | Native file selection on all platforms |
| [`google_fonts`](https://pub.dev/packages/google_fonts) | Custom typography |
| [`cupertino_icons`](https://pub.dev/packages/cupertino_icons) | iOS-style icon set |

---

## ⚙️ Configuration

If the app connects to a backend or AI API, update the base URL in your config file:

```dart
// lib/config.dart (or wherever your constants live)
const String baseUrl = 'https://your-api-endpoint.com';
```

> Make sure your backend is running before launching the app.

---

## 📁 Project Structure

```
frontend/
├── lib/
│   ├── main.dart          # App entry point
│   ├── screens/           # UI screens
│   ├── widgets/           # Reusable components
│   └── services/          # API / HTTP logic
├── assets/                # Images, fonts, etc.
├── pubspec.yaml
└── README.md
```

> _Update this tree to match your actual folder structure._

---

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request.

1. Fork the repo
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m 'Add your feature'`
4. Push to the branch: `git push origin feature/your-feature`
5. Open a Pull Request

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).

---

## 👤 Author

**Shafayatur**  
GitHub: [@Shafayatur](https://github.com/Shafayatur)
