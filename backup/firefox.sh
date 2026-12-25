#!/bin/zsh
set -eu

SRC="$(pwd)/config/firefox/"
FIREFOX="$HOME/Library/Application Support/Firefox/"
read -rp "Profile Name: " PROFILE
PROFILE_DIR="$FIREFOX/Profiles/$PROFILE"
BIN="/Applications/Firefox.app/Contents/MacOS/firefox"

pkill -x firefox

# create profile + link over customs
"$BIN" -CreateProfile "$PROFILE $PROFILE_DIR"
ln -s "$SRC/chrome" "$PROFILE_DIR"

# enable customs
cat > "$PROFILE_DIR/user.js" <<'EOF'
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
EOF

# open up your profile to get the automatic cfg files loaded
open -a Firefox --args -P "$PROFILE" && open -a Firefox "about:profiles"

echo "Change default profile to new one"
