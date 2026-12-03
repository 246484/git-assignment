#!/usr/bin/env bash
set -euo pipefail

target="$HOME/private.sh"
if [[ -f "$target" ]]; then
    chmod u+w "$target"
fi
printf '%s\n' 'echo "Sensitive information"' > "$target"

before=$(ls -l -- "$target")
chmod 500 "$target"
after=$(ls -l -- "$target")
printf '%s\n' "$after"

{
    printf '[%s] chmod 500\n' "$(date '+%Y-%m-%d %H:%M:%S %z')"
    printf '변경 전: %s\n' "$before"
    printf '변경 후: %s\n\n' "$after"
} >> "$HOME/change_log.txt"
