#!/bin/bash
# DocLense Build & Run Script for macOS/Linux

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"

echo "======================================"
echo "  DocLense - Flutter Build Script"
echo "======================================"

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if flutter is installed
if ! command -v flutter &> /dev/null; then
    echo -e "${RED}Flutter SDK not found!${NC}"
    echo "Install from: https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Display Flutter info
echo -e "${GREEN}✓ Flutter Found${NC}"
flutter --version

echo ""
echo -e "${YELLOW}Cleaning previous builds...${NC}"
flutter clean

echo ""
echo -e "${YELLOW}Getting dependencies...${NC}"
flutter pub get

echo ""
echo -e "${YELLOW}Generating code (Hive adapters, etc)...${NC}"
flutter pub run build_runner build --delete-conflicting-outputs

echo ""
echo -e "${GREEN}✓ Setup complete!${NC}"
echo ""
echo "Next steps:"
echo "  Run app:    flutter run"
echo "  Build APK:  flutter build apk --release"
echo "  Build iOS:  flutter build ios --release"
echo "  Run tests:  flutter test"
