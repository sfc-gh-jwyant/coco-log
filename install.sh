#!/usr/bin/env bash
set -e

INSTALL_DIR="$HOME/.local/bin"
SCRIPT_NAME="coco-log"
RAW_URL="https://raw.githubusercontent.com/sfc-gh-jwyant/coco-log/main/coco-log"

mkdir -p "$INSTALL_DIR"

echo "Downloading $SCRIPT_NAME..."
curl -fsSL "$RAW_URL" -o "$INSTALL_DIR/$SCRIPT_NAME"
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

echo "✓ Installed → $INSTALL_DIR/$SCRIPT_NAME"

# Check PATH
if [[ ":$PATH:" == *":$INSTALL_DIR:"* ]]; then
    echo "✓ $INSTALL_DIR already in PATH — you're good:"
    echo ""
    echo "  coco-log --help"
else
    echo ""
    echo "⚠  $INSTALL_DIR is not in your PATH. Add it with:"
    echo ""

    case "${SHELL##*/}" in
        zsh)
            echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.zshrc && source ~/.zshrc"
            ;;
        fish)
            echo "  fish_add_path ~/.local/bin"
            ;;
        *)
            echo "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc && source ~/.bashrc"
            ;;
    esac

    echo ""
    echo "  Then run: coco-log"
fi
