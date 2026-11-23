#!/bin/zsh
PROJ="$(cd "$(dirname "$0")/.." && pwd)"
VAULT="$PROJ/wiki"
open -a "Obsidian"
open "obsidian://open?path=$(/usr/bin/python3 -c 'import urllib.parse, sys; print(urllib.parse.quote(sys.argv[1]))' "$VAULT")"
