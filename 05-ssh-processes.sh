#!/usr/bin/env bash
set -euo pipefail

matches=$(ps -ef -o pid=,comm= | grep '[s]sh' || true)
if [[ -n "$matches" ]]; then
    printf '%s\n' "$matches"
fi

printf '%s\n' 'PID 목록:'
if [[ -n "$matches" ]]; then
    printf '%s\n' "$matches" | awk '{print $1}'
fi
