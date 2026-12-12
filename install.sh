#!/data/data/com.termux/files/usr/bin/bash
set -eu
REPO="https://raw.githubusercontent.com/mvpx444-ops/MvpSensi/main"
APP_DIR="$HOME/.mvp_sensi"
SCRIPT="$HOME/MVP_SENSI.sh"
mkdir -p "$APP_DIR"

if ! command -v curl >/dev/null 2>&1; then
  pkg install curl -y
fi

echo "Installing terminal image renderer..."
if ! command -v chafa >/dev/null 2>&1; then
  pkg install chafa -y || echo "Could not install chafa; the menu will work, but logo may not render."
fi

echo "Downloading MVP SENSI files..."
curl -fL --retry 2 "$REPO/MVP_SENSI.sh" -o "$SCRIPT"
curl -fL --retry 2 "$REPO/MVP_SENSI_LOGO.jpg" -o "$APP_DIR/MVP_SENSI_LOGO.jpg"
chmod +x "$SCRIPT"
echo "Installation complete."
exec bash "$SCRIPT"
