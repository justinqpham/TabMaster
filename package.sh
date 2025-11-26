#!/bin/bash

# Package TabMaster extension using web-ext and create .xpi for local install

echo "Packaging TabMaster extension..."

# Build with web-ext
web-ext build --overwrite-dest

# Copy to .xpi for easy local installation
cp web-ext-artifacts/tabmaster_-_tab_search-*.zip tabmaster.xpi

echo "✓ Package created: tabmaster.xpi"
echo ""
echo "To install temporarily:"
echo "1. Open Firefox"
echo "2. Go to about:debugging#/runtime/this-firefox"
echo "3. Click 'Load Temporary Add-on'"
echo "4. Select tabmaster.xpi or manifest.json"
