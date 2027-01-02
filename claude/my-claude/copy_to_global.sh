#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

for dir in agents commands skills; do
  rm -rf ~/.claude/"$dir"
  mkdir -p ~/.claude/"$dir"
  rsync -a --exclude '.DS_Store' "$dir"/ ~/.claude/"$dir"/
done

echo "Installed agents, commands and skills to ~/.claude"

if [ -d "explorations" ]; then
  cd "explorations"

  for dir in skills; do
    rm -rf ~/.claude/"$dir"
    mkdir -p ~/.claude/"$dir"
    rsync -a --exclude '.DS_Store' "$dir"/ ~/.claude/"$dir"/
  done

  echo "Installed explorations skills to ~/.claude"