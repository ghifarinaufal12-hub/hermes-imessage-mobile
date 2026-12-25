cd ~/hermes-imessage-mobile

printf '%s\n' '#!/usr/bin/env sh
set -eu

SRC_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
STATE_DIR="${HERMES_WEBUI_STATE_DIR:-$HOME/.hermes/webui}"
TARGET_DIR="$STATE_DIR/extensions/imessage-mobile"

mkdir -p "$TARGET_DIR"
cp -f "$SRC_DIR/manifest.json" "$TARGET_DIR/manifest.json"
rm -rf "$TARGET_DIR/assets"
cp -r "$SRC_DIR/assets" "$TARGET_DIR/assets"

echo "Installed extension files to: $TARGET_DIR"

if command -v fish >/dev/null 2>&1; then
  fish -c "set -Ux HERMES_WEBUI_EXTENSION_STYLESHEET_URLS /extensions/imessage-mobile/assets/theme.css; set -Ux HERMES_WEBUI_EXTENSION_SCRIPT_URLS /extensions/imessage-mobile/assets/skin.js"
  echo "Configured fish universal env vars."
else
  echo "Add these to your shell profile:"
  echo "  export HERMES_WEBUI_EXTENSION_STYLESHEET_URLS=/extensions/imessage-mobile/assets/theme.css"
  echo "  export HERMES_WEBUI_EXTENSION_SCRIPT_URLS=/extensions/imessage-mobile/assets/skin.js"
fi

echo "Restart Hermes WebUI and hard-refresh (or open a private tab once) to bypass sw.js cache."' > install.sh

chmod +x install.sh

printf '%s\n' '# Hermes WebUI iMessage Mobile Theme

An iMessage-inspired mobile theme extension for `nesquena/hermes-webui` (Light & Dark mode, `<= 640px`).

## Quick Install (Termux / Linux / macOS)

```sh
git clone https://github.com/ghifarinaufal12-hub/hermes-imessage-mobile.git
cd hermes-imessage-mobile
./install.sh