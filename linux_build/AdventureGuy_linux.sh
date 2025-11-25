#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

PATH="$PATH:$SCRIPT_DIR/bin"

7zr x "$SCRIPT_DIR/data" -o"/tmp/adventureguy_wine"

( cd "/tmp/adventureguy_wine" && env WINEPREFIX="$HOME/.wine/Adventure_Guy" wine "Z:\\tmp\\adventureguy_wine\Adventure Guy.exe" )

rm -rf "/tmp/adventureguy_wine"
