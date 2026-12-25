# Hermes WebUI iMessage Mobile Theme

An iMessage-inspired mobile theme extension for `nesquena/hermes-webui` (Light & Dark mode, `<= 640px`).

## Files

- `manifest.json`
- `assets/theme.css`
- `assets/skin.js`

## Install

Copy this folder to `~/.hermes/webui/extensions/imessage-mobile` and pass:

- `HERMES_WEBUI_EXTENSION_STYLESHEET_URLS=/extensions/imessage-mobile/assets/theme.css`
- `HERMES_WEBUI_EXTENSION_SCRIPT_URLS=/extensions/imessage-mobile/assets/skin.js`

## Quick Install (Termux / Linux / macOS)

```sh
git clone https://github.com/ghifarinaufal12-hub/hermes-imessage-mobile.git
cd hermes-imessage-mobile
./install.sh