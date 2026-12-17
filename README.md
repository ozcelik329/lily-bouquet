# Lily Bouquet

Python animation of a rotating lily bouquet with a blue butterfly.

## Requirements

- macOS
- Python 3
- Git

## Run

Open `LilyBouquet.command`. On first run it clones this repository into `~/Applications/LilyBouquet`, creates a virtual environment, installs the dependencies from `requirements.txt`, and starts the animation. Later runs pull the latest version before starting.

You can also run it from Terminal:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python lily_bouquet.py
```

Press Space to pause, R to restart, S to export a social video, Shift+S to export lossless, and Esc to close.
