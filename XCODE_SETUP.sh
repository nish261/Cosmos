#!/bin/bash
# Cosmic OS - Automatic Xcode Project Setup
# Run this on your Mac after cloning the repo

set -e

echo "🌟 Cosmic OS - Xcode Project Setup"
echo ""

# Check if we're in the right directory
if [ ! -f "Package.swift" ]; then
    echo "❌ Error: Run this script from the cosmic-os directory"
    echo "Usage: cd cosmic-os && bash XCODE_SETUP.sh"
    exit 1
fi

# Check if Xcode is installed
if ! command -v xcodebuild &> /dev/null; then
    echo "❌ Error: Xcode is not installed"
    echo "Install Xcode from the App Store first"
    exit 1
fi

echo "✅ Found Xcode: $(xcodebuild -version | head -1)"
echo ""

# Generate Xcode project using Swift Package Manager
echo "📦 Generating Xcode project from Package.swift..."
swift package generate-xcodeproj

if [ ! -d "CosmicOS.xcodeproj" ]; then
    echo "❌ Failed to generate Xcode project"
    exit 1
fi

echo "✅ Xcode project generated: CosmicOS.xcodeproj"
echo ""

# Open the project
echo "🚀 Opening Xcode..."
open CosmicOS.xcodeproj

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Wait for Xcode to open"
echo "2. Select 'My Mac' as the run destination"
echo "3. Press Cmd+R to build and run"
echo "4. The app will appear in your menu bar as ☉"
echo ""
echo "If you get build errors, message Hermes with the error text."
