#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/logs/old_logs"
touch "$HOME/logs/app.log" "$HOME/logs/error.log" "$HOME/logs/old_logs/app_old.log"

count=0
while IFS= read -r -d '' path; do
    printf '%s\n' "$path"
    count=$((count + 1))
done < <(find "$HOME" -type f -name '*.log' -print0)

printf '전체 .log 파일 수: %d\n' "$count"
