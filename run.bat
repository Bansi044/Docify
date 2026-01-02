@echo off
REM Quick start script for DocLense on Windows

cd /d "%~dp0"

echo.
echo Starting DocLense...
echo.
echo Prerequisites:
echo   [*] Flutter SDK installed
echo   [*] Dependencies installed (flutter pub get)
echo.

echo Available devices:
flutter devices

echo.
pause /t 2 /nobreak > nul

echo.
echo Starting app...
flutter run

pause
