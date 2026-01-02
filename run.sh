#!/bin/bash
# Quick start script for DocLense

cd "$(dirname "$0")"

echo "Starting DocLense..."
echo ""
echo "Prerequisites:"
echo "  ✓ Flutter SDK installed"
echo "  ✓ Dependencies (flutter pub get)"
echo ""

# Get device info
echo "Available devices:"
flutter devices
echo ""

# Run the app
read -p "Press Enter to start the app on default device..."
flutter run

