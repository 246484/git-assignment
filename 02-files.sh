#!/usr/bin/env bash
set -euo pipefail

printf '%s\n' 'Hello Linux' 'This is a test' 'Have a good day' > "$HOME/original.txt"
cp "$HOME/original.txt" "$HOME/backup.txt"
mv "$HOME/original.txt" "$HOME/data.txt"
tail -n 2 "$HOME/data.txt"

printf '단어 수: '
wc -w < "$HOME/data.txt"
