#!/bin/bash
# Builds "Desktop Hippo.app" from main.swift and the pictures, and puts it in your
# Applications folder (the one in your home folder).
# Double-click this file (or run it in Terminal) to build.
# Needs Apple's Command Line Tools:  xcode-select --install

set -e  # stop at the first error

# If anything goes wrong, say so clearly (the details are in the lines above).
trap 'echo ""; echo "BUILD FAILED. Scroll up to the first line that says error: and send it to Claude."' ERR

# Work from the folder this script is in, wherever that is.
cd "$(dirname "$0")"

SRC="$(pwd)/DesktopHippo"           # folder with main.swift and the pictures
NAME="Desktop Hippo.app"            # the app this script makes
EXE="DesktopHippo"                  # program name inside the app

# The app is built in a private temporary folder, NOT next to this script. If this
# folder is on your Desktop or in Documents and iCloud syncs them, iCloud keeps adding
# hidden Finder information to files there, and macOS then refuses to sign the app.
WORK="$(mktemp -d)"
APP="$WORK/$NAME"

# The finished app goes in the Applications folder inside your home folder.
DEST_DIR="$HOME/Applications"
DEST="$DEST_DIR/$NAME"

echo "Building $NAME ..."

# 1. Make the folders every Mac app has.
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

# 2. Compile the Swift code into the app.
swiftc -O "$SRC/main.swift" -o "$APP/Contents/MacOS/$EXE"

# 3. Copy all the hippo pictures into the app, unchanged.
# -X: leave behind hidden Finder and "downloaded" tags, which would stop the signing.
cp -X "$SRC"/*.png "$APP/Contents/Resources/"

# 3b. Memes built into the app: any pictures in a "memes" folder next to main.swift.
if [ -d "$SRC/memes" ]; then cp -R -X "$SRC/memes" "$APP/Contents/Resources/"; fi

# 4. Write the app's info file. LSUIElement = no Dock icon.
cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>            <string>Desktop Hippo</string>
    <key>CFBundleDisplayName</key>     <string>Desktop Hippo</string>
    <key>CFBundleIdentifier</key>      <string>com.example.DesktopHippo</string>
    <key>CFBundleExecutable</key>      <string>$EXE</string>
    <key>CFBundlePackageType</key>     <string>APPL</string>
    <key>CFBundleShortVersionString</key> <string>1.0</string>
    <key>CFBundleVersion</key>         <string>1</string>
    <key>LSMinimumSystemVersion</key>  <string>13.0</string>
    <key>LSUIElement</key>             <true/>
    <key>NSHighResolutionCapable</key> <true/>
</dict>
</plist>
PLIST

# 5. Sign it for this Mac only, so macOS lets it run.
# First make sure every file can be changed and has no hidden tags.
chmod -R u+w "$APP"
xattr -cr "$APP"
codesign --force --sign - "$APP"

# 6. Put it in your Applications folder, replacing any older copy there.
mkdir -p "$DEST_DIR"
rm -rf "$DEST"
ditto "$APP" "$DEST"
rm -rf "$WORK"

# An older copy built next to this script (by earlier versions of this script) is
# no longer needed; remove it so you don't open the old one by mistake.
rm -rf "$(pwd)/$NAME" 2>/dev/null || true

echo ""
echo "Done! Built: $DEST"
echo "Double-click it to start the hippo. It is in the Applications folder in your home folder."

# Show the new app in Finder.
open -R "$DEST"
