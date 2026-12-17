#!/bin/bash
set -euo pipefail

REPO_URL="https://github.com/ozcelik329/lily-bouquet.git"
INSTALL_DIR="$HOME/Applications/LilyBouquet"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Bu başlatıcı macOS içindir."
  read -r -p "Çıkmak için Enter'a bas..."
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1 || ! command -v git >/dev/null 2>&1; then
  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew bulunamadı; resmi kurulum başlatılıyor."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi

  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi

  if ! command -v brew >/dev/null 2>&1; then
    echo "Homebrew kurulumu tamamlanmadı. Kurulum adımlarını bitirip başlatıcıyı yeniden çalıştır."
    read -r -p "Çıkmak için Enter'a bas..."
    exit 1
  fi

  packages=()
  command -v python3 >/dev/null 2>&1 || packages+=(python)
  command -v git >/dev/null 2>&1 || packages+=(git)
  if (( ${#packages[@]} )); then
    brew install "${packages[@]}"
  fi

  eval "$(brew shellenv)"
fi

if ! command -v python3 >/dev/null 2>&1 || ! command -v git >/dev/null 2>&1; then
  echo "Python 3 veya Git kurulamadı. Homebrew kurulumunu kontrol edip tekrar dene."
  read -r -p "Çıkmak için Enter'a bas..."
  exit 1
fi

mkdir -p "$HOME/Applications"
if [[ -d "$INSTALL_DIR/.git" ]]; then
  git -C "$INSTALL_DIR" pull --ff-only
else
  git clone "$REPO_URL" "$INSTALL_DIR"
fi

cd "$INSTALL_DIR"
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python lily_bouquet.py
