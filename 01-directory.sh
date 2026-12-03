#!/usr/bin/env bash
set -euo pipefail

mkdir -p "$HOME/mydir/subdir1" "$HOME/mydir/subdir2"
touch "$HOME/mydir/subdir1/file1.txt" "$HOME/mydir/subdir2/file2.txt"
tree "$HOME/mydir"

tar -cf "$HOME/mydir.tar" -C "$HOME" mydir
tar -tf "$HOME/mydir.tar"
