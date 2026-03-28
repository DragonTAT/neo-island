#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "Building NeoIsland..."
swift build -c release

# Create .app bundle
APP_DIR="NeoIsland.app/Contents/MacOS"
mkdir -p "$APP_DIR"
cp .build/release/NeoIsland "$APP_DIR/"
cp Info.plist NeoIsland.app/Contents/

echo "Done! Run with: open NeoIsland.app"
