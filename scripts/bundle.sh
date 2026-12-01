#!/usr/bin/env bash
# bundle.sh — packages Stickman Flipbook Animator for distribution
# Usage: ./scripts/bundle.sh [zip|apk|all]

set -euo pipefail

APP_NAME="stickman-flipbook-animator"
VERSION=$(grep 'version:' pubspec.yaml | head -1 | cut -d' ' -f2 | cut -d'+' -f1)
STAMP=$(date +%Y%m%d)

bundle_zip() {
  echo "Packaging source zip..."
  zip -r "${APP_NAME}-v${VERSION}-${STAMP}-src.zip" \
    lib/ android/ ios/ assets/ pubspec.yaml README.md LICENSE NOTICE CONTRIBUTING.md \
    -x "*.g.dart" "*/.*"
  echo "Created ${APP_NAME}-v${VERSION}-${STAMP}-src.zip"
}

bundle_apk() {
  echo "Building release APK..."
  flutter clean
  flutter pub get
  flutter build apk --release
  cp build/app/outputs/flutter-apk/app-release.apk \
     "${APP_NAME}-v${VERSION}-${STAMP}.apk"
  echo "Created ${APP_NAME}-v${VERSION}-${STAMP}.apk"
}

case "${1:-all}" in
  zip) bundle_zip ;;
  apk) bundle_apk ;;
  all) bundle_zip && bundle_apk ;;
  *) echo "Usage: $0 [zip|apk|all]"; exit 1 ;;
esac
