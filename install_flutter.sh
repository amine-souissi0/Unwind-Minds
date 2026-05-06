#!/bin/bash

# Unwind Minds Prototype - Flutter Installation Script
# Run this to install Flutter and launch the prototype

echo "🚀 Installing Flutter for Unwind Minds Prototype..."
echo ""

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew not found. Installing Homebrew first..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
    echo "✅ Homebrew found"
fi

echo ""
echo "📦 Installing Flutter..."
brew install --cask flutter

echo ""
echo "🔍 Verifying Flutter installation..."
flutter doctor

echo ""
echo "📚 Installing project dependencies..."
flutter pub get

echo ""
echo "🌐 Enabling web support..."
flutter config --enable-web

echo ""
echo "✨ Setup complete!"
echo ""
echo "To run the prototype:"
echo "  flutter run -d chrome"
echo ""
echo "Or press F5 in VS Code with Flutter extension installed."
echo ""
echo "📖 See QUICKSTART.md for more details."
