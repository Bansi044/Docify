@echo off
REM DocLense Build & Run Script for Windows

setlocal enabledelayedexpansion

cd /d "%~dp0"

echo ======================================
echo   DocLense - Flutter Build Script
echo ======================================

REM Check if flutter is installed
flutter --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo [ERROR] Flutter SDK not found!
    echo Install from: https://flutter.dev/docs/get-started/install/windows
    echo.
    pause
    exit /b 1
)

echo.
echo [OK] Flutter Found
flutter --version

echo.
echo [*] Cleaning previous builds...
call flutter clean

echo.
echo [*] Getting dependencies...
call flutter pub get

echo.
echo [*] Generating code (Hive adapters, etc)...
call flutter pub run build_runner build --delete-conflicting-outputs

echo.
echo [OK] Setup complete!
echo.
echo Next steps:
echo   Run app:    flutter run
echo   Build APK:  flutter build apk --release
echo   Build iOS:  flutter build ios --release
echo   Run tests:  flutter test
echo.
pause
