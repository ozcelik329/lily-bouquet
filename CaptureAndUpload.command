#!/bin/bash
set -euo pipefail

OWNER="ozcelik329"
TARGET_REPO="lily-bouquet-screenshots"
WORK_DIR=""

pause_on_error() {
  status=$?
  if (( status != 0 )); then
    echo
    echo "Komut tamamlanamadı. Yukarıdaki mesajı incele."
    if [[ -t 0 ]]; then read -r -p "Kapatmak için Enter'a bas..."; fi
  fi
}
trap pause_on_error EXIT

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "Bu komut macOS içindir."
  exit 1
fi

echo "Bu işlem tüm masaüstünün PNG görüntüsünü alıp private GitHub deposuna yükler."
echo "Görüntü hassas bilgiler içerebilir. Yüklemeden önce açık onayın istenecek."
echo

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew bulunamadı; resmi kurulum başlatılıyor."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

packages=()
command -v git >/dev/null 2>&1 || packages+=(git)
command -v gh >/dev/null 2>&1 || packages+=(gh)
if (( ${#packages[@]} )); then brew install "${packages[@]}"; fi
eval "$(brew shellenv)"

if ! gh auth status --hostname github.com >/dev/null 2>&1; then
  echo "GitHub hesabına giriş gerekli. Tarayıcıdaki cihaz kodunu onayla."
  gh auth login --hostname github.com --git-protocol https --web
fi

if ! gh repo view "$OWNER/$TARGET_REPO" >/dev/null 2>&1; then
  echo "Bu GitHub hesabının $OWNER/$TARGET_REPO private deposuna erişimi yok."
  exit 1
fi

echo
read -r -p "Masaüstü görüntüsünü alıp private depoya yüklemek için Enter'a bas; iptal için Ctrl+C: " _

WORK_DIR="$(mktemp -d "${TMPDIR:-/tmp}/lily-screenshot.XXXXXX")"
trap '[[ -z "$WORK_DIR" ]] || rm -rf "$WORK_DIR"; pause_on_error' EXIT
REPO_DIR="$WORK_DIR/repo"
gh repo clone "$OWNER/$TARGET_REPO" "$REPO_DIR"
mkdir -p "$REPO_DIR/screenshots"
STAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
SCREENSHOT="$REPO_DIR/screenshots/desktop_$STAMP.png"

if ! screencapture -x "$SCREENSHOT"; then
  echo "macOS ekran kaydı izni vermedi. Sistem Ayarları > Gizlilik ve Güvenlik > Ekran ve Sistem Sesi Kaydı bölümünde Terminal'e izin verip tekrar çalıştır."
  open "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture" || true
  exit 1
fi

if [[ ! -s "$SCREENSHOT" ]]; then
  echo "Ekran görüntüsü alınamadı. Terminal'in ekran kaydı iznini kontrol et."
  open "x-apple.systempreferences:com.apple.preference.security?Privacy_ScreenCapture" || true
  exit 1
fi

LOGIN="$(gh api user --jq .login)"
git -C "$REPO_DIR" config user.name "$LOGIN"
git -C "$REPO_DIR" config user.email "$LOGIN@users.noreply.github.com"
git -C "$REPO_DIR" add "screenshots/$(basename "$SCREENSHOT")"
git -C "$REPO_DIR" commit -m "Add desktop screenshot $STAMP"
git -C "$REPO_DIR" push

echo
echo "Yüklendi: https://github.com/$OWNER/$TARGET_REPO/tree/main/screenshots"
