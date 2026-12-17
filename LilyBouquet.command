#!/bin/bash
set -euo pipefail

REPO_URL="https://github.com/ozcelik329/lily-bouquet.git"
INSTALL_DIR="$HOME/Applications/LilyBouquet"

mkdir -p "$HOME/Applications"
if [[ -d "$INSTALL_DIR/.git" ]]; then
  git -C "$INSTALL_DIR" pull --ff-only
else
  git clone "$REPO_URL" "$INSTALL_DIR"
fi

cd "$INSTALL_DIR"
if ! command -v python3 >/dev/null 2>&1; then
  echo "Python 3 bulunamadı. python.org üzerinden Python 3 kurup tekrar dene."
  read -r -p "Çıkmak için Enter'a bas..."
  exit 1
fi

python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python lily_bouquet.py
