#!/usr/bin/env bash
set -euo pipefail

target="$HOME/private.sh"
if [[ -f "$target" ]]; then
    chmod u+w "$target"
fi
printf '%s\n' 'echo "Sensitive information"' > "$target"
chmod 500 "$target"
ls -l -- "$target"
