# Lily Bouquet

Python animation of a rotating lily bouquet with a blue butterfly.

## Web player

The GitHub Actions workflow renders the animation as a video and publishes a browser player to GitHub Pages whenever `main` is updated. After the first Pages deployment, open <https://ozcelik329.github.io/lily-bouquet/>. The browser needs no Python or Git installation.

## Optional desktop screenshot upload

`CaptureAndUpload.command` captures the full Mac desktop whenever you run it and opens a pull request containing only the PNG in the public repository <https://github.com/ozcelik329/lily-bouquet-screenshots>. The first run may install Homebrew, Git, and GitHub CLI, ask you to sign in, and require you to allow Terminal under macOS **System Settings → Privacy & Security → Screen & System Audio Recording**. The capture command cannot grant this macOS permission itself. The screenshot becomes public if the pull request is merged.

## Requirements

- macOS
- Başlatıcı eksikse Homebrew, Python 3 ve Git'i kurar

## Run

Open `LilyBouquet.command`. On a clean Mac, it installs Homebrew if needed, then Python 3 and Git. It clones this repository into `~/Applications/LilyBouquet`, creates a virtual environment, installs the dependencies from `requirements.txt`, and starts the animation. Later runs pull the latest version before starting. Initial Homebrew and macOS developer tools setup can ask for system approval or a password.

You can also run it from Terminal after installing Python 3 and Git:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python lily_bouquet.py
```

Press Space to pause, R to restart, S to export a social video, Shift+S to export lossless, and Esc to close.
