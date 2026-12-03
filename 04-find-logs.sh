#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/logs/old_logs"
touch "$HOME/logs/app.log" "$HOME/logs/error.log" "$HOME/logs/old_logs/app_old.log"
find "$HOME" -type f -name '*.log' -print
