#!/bin/bash
# Turns one of the example packages into a Mac app that you can double-click.
# Usage: ./make-app.sh 01-tip-calculator             for this kind of Mac
#        ./make-app.sh 01-tip-calculator universal   for Intel and Apple silicon
set -euo pipefail

folder="${1:?Give the folder of the app, for example 01-tip-calculator}"
cd "$(dirname "$0")/$folder"

name=$(sed -n 's/^    name: "\(.*\)",$/\1/p' Package.swift)
version="1.0.0"
app="build/$name.app"

if [ "${2:-}" = universal ]; then
    kinds=(arm64 x86_64)
else
    kinds=("$(uname -m)")
fi
programs=()
mkdir -p build
for kind in "${kinds[@]}"; do
    swift build -c release --arch "$kind"
    # Newer Swift versions use one folder for every kind, so copy the program out before the next build.
    cp "$(swift build -c release --arch "$kind" --show-bin-path)/$name" "build/$name-$kind"
    programs+=("build/$name-$kind")
done

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
lipo -create "${programs[@]}" -output "$app/Contents/MacOS/$name"
rm "${programs[@]}"

# The icon is optional. AppIcon.png must be 1024 by 1024 pixels.
if [ -f AppIcon.png ]; then
    icons="build/AppIcon.iconset"
    rm -rf "$icons"
    mkdir -p "$icons"
    for size in 16 32 128 256 512; do
        sips -z $size $size AppIcon.png --out "$icons/icon_${size}x${size}.png" > /dev/null
        double=$((size * 2))
        sips -z $double $double AppIcon.png --out "$icons/icon_${size}x${size}@2x.png" > /dev/null
    done
    iconutil -c icns "$icons" -o "$app/Contents/Resources/AppIcon.icns"
fi

cat > "$app/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleIdentifier</key><string>com.example.$name</string>
    <key>CFBundleName</key><string>$name</string>
    <key>CFBundleExecutable</key><string>$name</string>
    <key>CFBundleIconFile</key><string>AppIcon</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>$version</string>
    <key>CFBundleVersion</key><string>1</string>
    <key>LSMinimumSystemVersion</key><string>14.0</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

# A signature without a developer account. It is enough for your own Mac.
codesign --force --sign - "$app"
codesign --verify --strict "$app"
echo "Made $PWD/$app"
