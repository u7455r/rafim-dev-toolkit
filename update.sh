#!/data/data/com.termux/files/usr/bin/bash
set -e

ROOT="$(cat "$HOME/.rafim-dev-toolkit-path" 2>/dev/null || true)"

if [[ -z "$ROOT" || ! -d "$ROOT/.git" ]]; then
    echo "GitHub repository not found."
    echo "Please reinstall from the repository."
    exit 1
fi

cd "$ROOT"
git pull --ff-only
cp "$ROOT/toolkit.sh" "$HOME/.local/bin/rafim"
chmod +x "$HOME/.local/bin/rafim"

echo "Toolkit updated successfully!"
