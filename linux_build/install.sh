#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dsk="$HOME/.local/share/applications/adventure-guy.desktop"

cat <<EOF > "$dsk"
[Desktop Entry]
Type=Application
Name=Adventure Guy
Comment=A game made by Pikakid98 And Nhaselton for Tom Hall's Toybox game jam
Exec=$SCRIPT_DIR/AdventureGuy_linux
Icon=$SCRIPT_DIR/icon.png
Categories=Game
EOF

chmod +x "$dsk"
