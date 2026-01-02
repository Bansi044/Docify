# 🚀 DocLense - Quick Start Guide

## Installation & Setup

### Step 1: Install Flutter SDK
If you haven't already:
```bash
# Download from https://flutter.dev/docs/get-started/install
# Unzip to C:\flutter (Windows) or ~/flutter (Mac/Linux)
# Add to PATH

flutter --version  # Verify installation
```

### Step 2: Project Setup

**Windows:**
```bash
cd c:\Users\hp\Downloads\DocLense-main
setup.bat
```

**macOS/Linux:**
```bash
cd ~/Downloads/DocLense-main
./setup.sh
```

### Step 3: Run the App

**Windows:**
```bash
run.bat
```

**macOS/Linux:**
```bash
./run.sh
```

Or manually:
```bash
flutter run
```

---

## 📱 Running on Specific Devices

### Android Emulator
```bash
# List available emulators
flutter emulators

# Run specific emulator
flutter emulators --launch Pixel_4_API_30

# Run app on emulator
flutter run
```

### Physical Android Device
1. Enable USB Debugging on device
2. Connect via USB
3. Run: `flutter run`

### iOS Simulator
```bash
# Start simulator
open -a Simulator

# Run on simulator
flutter run
```

### Physical iOS Device
1. Connect device via USB
2. Run: `flutter run`
3. Trust the developer certificate on device

---

## 🏗️ Building for Release

### Android APK
```bash
# Debug APK
flutter build apk --debug

# Release APK (for Google Play)
flutter build apk --release

# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (Recommended for Play Store)
```bash
flutter build appbundle --release

# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS IPA
```bash
# Build for App Store
flutter build ios --release

# Additional steps may be needed for App Store distribution
```

---

## 📝 Development Workflow

### Code Changes
```bash
# Auto-reload on save
flutter run

# Manual hot reload: press 'r'
# Full restart: press 'R'
```

### Running Tests
```bash
flutter test
```

### Code Generation
If you modify models with Hive:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### Analyze Code
```bash
flutter analyze
```

### Format Code
```bash
flutter format lib/
```

---

## 🔍 Troubleshooting

### Flutter not found
```bash
# Check Flutter installation
flutter doctor

# Add to PATH if needed
# Windows: System Properties → Environment Variables
# Mac/Linux: Add to ~/.bashrc or ~/.zshrc
```

### Dependency issues
```bash
# Clean and reinstall
flutter clean
flutter pub get
```

### Build errors
```bash
# Clean everything
flutter clean
rm -rf build/ .dart_tool/

# Rebuild
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Android build issues
```bash
# Accept Android SDK licenses
flutter doctor --android-licenses

# Update gradle wrapper
cd android
./gradlew wrapper --gradle-version 8.0
cd ..
```

### iOS build issues
```bash
cd ios
pod install --repo-update
cd ..

flutter run
```

---

## 📊 Project Statistics

- **Dart Lines:** ~2,000+
- **Screens:** 7
- **UI Components:** 7
- **Dependencies:** 35+
- **Architecture:** MVVM + Provider
- **Database:** Hive
- **State Management:** Provider

---

## 🗂️ Key Files to Know

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/screens/home.dart` | Main scanner screen |
| `lib/services/route_page.dart` | Navigation routes |
| `lib/providers/theme_provider.dart` | Theme state |
| `lib/configs/app.dart` | App initialization |
| `pubspec.yaml` | Dependencies & config |
| `android/app/build.gradle` | Android config |
| `ios/Runner.xcodeproj` | iOS config |

---

## 🎨 Customization

### Change App Name
1. Open `pubspec.yaml`
2. Change `name:` field
3. Run: `flutter pub get`

### Change App Icon
1. Prepare icon (512x512 PNG)
2. Place in `assets/icon/icon.png`
3. Run: `flutter pub run flutter_launcher_icons:main`

### Change Splash Screen
1. Edit `android/app/src/main/res/values/strings.xml`
2. Or use `intro_screen.dart`

### Change App Colors
1. Edit `lib/constants/theme_constants.dart`
2. Modify color values
3. App theme updates automatically

---

## 🔐 Environment Variables

Edit `lib/env.dart` for:
- App name
- Wiredash API keys
- Analytics credentials

---

## 📚 Useful Commands

```bash
# Get package info
flutter pub deps

# Check for outdated packages
flutter pub outdated

# Upgrade packages
flutter pub upgrade

# Get specific package version
flutter pub add package_name:^1.0.0

# Remove package
flutter pub remove package_name

# View logs
flutter logs

# Profile app performance
flutter run --profile

# View app size
flutter build apk --analyze-size
```

---

## 🤝 Contributing

To contribute improvements:

1. Create a new branch: `git checkout -b feature/my-feature`
2. Make changes following Flutter best practices
3. Format code: `flutter format lib/`
4. Run tests: `flutter test`
5. Commit: `git commit -m "Add my feature"`
6. Push: `git push origin feature/my-feature`
7. Create Pull Request

---

## 📞 Support

For issues, see:
- [PROJECT_ANALYSIS.md](PROJECT_ANALYSIS.md) - Full architecture docs
- [README.md](README.md) - Project overview
- [Flutter Docs](https://flutter.dev/docs) - Framework documentation

---

**Last Updated:** December 30, 2025
