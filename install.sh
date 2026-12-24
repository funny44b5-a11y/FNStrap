#!/usr/bin/env bash
set -euo pipefail

VERSION="v1.0.1"
ASSET_URL="https://github.com/funny44b5-a11y/FNStrap/releases/download/${VERSION}/FNStrap.1.0.1"
DEST="/usr/local/bin/fnstrap"

echo "=== FNStrap ${VERSION} Installer ==="

install_deps() {
  echo "Checking and installing all required system modules..."
  if command -v pacman >/dev/null 2>&1; then
    sudo pacman -S --needed --noconfirm python python-gobject python-cairo gtk4 gtksourceview5 curl
  elif command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update -qq
    sudo apt-get install -y python3 python3-gi python3-gi-cairo gir1.2-gtk-4.0 gir1.2-gtksource-5 curl
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y python3 python3-gobject python3-cairo gtk4 gtksourceview5 curl
  elif command -v zypper >/dev/null 2>&1; then
    sudo zypper install -y python3 python3-gobject python3-cairo gtk4 typelib-1_0-Gtk-4_0 typelib-1_0-GtkSource-5 curl
  elif command -v apk >/dev/null 2>&1; then
    sudo apk add python3 py3-gobject3 py3-cairo gtk4.0 gtksourceview5 curl
  elif command -v xbps-install >/dev/null 2>&1; then
    sudo xbps-install -Sy python3 python3-gobject python3-cairo gtk4 gtksourceview5 curl
  elif command -v emerge >/dev/null 2>&1; then
    sudo emerge dev-lang/python dev-python/pygobject dev-python/pycairo gui-libs/gtk gui-libs/gtksourceview net-misc/curl
  else
    echo "Warning: Unknown package manager. Please install python3, PyGObject (gi), pycairo, GTK 4, and GtkSourceView 5 manually."
  fi
}

cleanup_old() {
  echo "Removing old FNStrap installations..."
  rm -f "${HOME}/.local/bin/fnstrap" \
        "${HOME}/.local/share/fnstrap/fnstrap-portable" \
        "${HOME}/bin/fnstrap" || true
  if [ -e "$DEST" ]; then
    if [ -w "$(dirname "$DEST")" ]; then
      rm -f "$DEST"
    else
      sudo rm -f "$DEST"
    fi
  fi
}

install_deps
cleanup_old

echo "Downloading FNStrap logo..."
mkdir -p "${HOME}/.local/share/icons/hicolor/256x256/apps"
curl -fsSL "https://raw.githubusercontent.com/funny44b5-a11y/FNStrap/main/assets/fnstrap_logo.png" \
  -o "${HOME}/.local/share/icons/hicolor/256x256/apps/fnstrap.png" || true

echo "Downloading FNStrap ${VERSION}..."
TMP_FILE="$(mktemp)"
trap 'rm -f "$TMP_FILE"' EXIT
curl -fsSL "$ASSET_URL" -o "$TMP_FILE"
chmod 755 "$TMP_FILE"

if [ -w "$(dirname "$DEST")" ]; then
  mv "$TMP_FILE" "$DEST"
else
  sudo mv "$TMP_FILE" "$DEST"
fi

hash -r 2>/dev/null || true

echo ""
echo "Installation complete! Old FNStrap removed and ${VERSION} installed to ${DEST}"
echo "Run it with: fnstrap"
