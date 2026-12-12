#!/data/data/com.termux/files/usr/bin/bash
set -eu

REPO="https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main"
DEST="$HOME/MVP_SENSI.sh"

if ! command -v curl >/dev/null 2>&1; then
    echo "curl is required. Install it with: pkg install curl"
    exit 1
fi

echo "Installing MVP SENSI..."
curl -fsSL "$REPO/MVP_SENSI.sh" -o "$DEST"
chmod 700 "$DEST"
echo "Installation complete."
exec bash "$DEST"
