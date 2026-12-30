#!/data/data/com.termux/files/usr/bin/bash
set -e

ROOT="$(cd "$(dirname "$0")" && pwd)"

echo "Installing RAFIM DEV TOOLKIT PRO..."

pkg update -y
pkg install bash git curl wget nano -y

chmod +x "$ROOT/toolkit.sh" "$ROOT/update.sh"

mkdir -p "$HOME/.local/bin"
cp "$ROOT/toolkit.sh" "$HOME/.local/bin/rafim"
ln -sf "$HOME/.local/bin/rafim" "$PREFIX/bin/rafim"

echo "$ROOT" > "$HOME/.rafim-dev-toolkit-path"

echo
echo "Installation complete!"
echo "Run: rafim"
echo "If command is unavailable, reopen Termux."
