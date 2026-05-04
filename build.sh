#!/bin/bash

# 1. Add local bin to path just in case
export PATH=$PATH:$HOME/.local/bin

# 2. Clean up previous failed attempts
echo "Cleaning old build files..."
rm -rf AppDir
rm -f *.AppImage

# 3. Ensure the extractor is executable before bundling
echo "Setting permissions..."
chmod +x bin/pkg_extractor.AppImage

# 4. Run the builder
echo "Starting AppImage build..."
appimage-builder --recipe AppImageBuilder.yml