#!/bin/bash
# Run from store/ after "npx cap add ios": app icon, location wording, encryption answer, iPhone only.
set -euo pipefail
ICONS=ios/App/App/Assets.xcassets/AppIcon.appiconset
for f in "$ICONS"/*.png; do
  W=$(sips -g pixelWidth "$f" | awk '/pixelWidth/{print $2}')
  sips -s format png -z "$W" "$W" icon-1024.png --out "$f" >/dev/null
done
P=ios/App/App/Info.plist
B=/usr/libexec/PlistBuddy
$B -c "Delete :ITSAppUsesNonExemptEncryption" "$P" 2>/dev/null || true
$B -c "Add :ITSAppUsesNonExemptEncryption bool false" "$P"
$B -c "Delete :NSLocationWhenInUseUsageDescription" "$P" 2>/dev/null || true
$B -c "Add :NSLocationWhenInUseUsageDescription string 'Shows the weather and drive times for where you are.'" "$P"
