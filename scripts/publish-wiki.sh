#!/usr/bin/env bash
# Kopiert die Seiten aus wiki/ in einen Klon des GitHub-Wikis und pusht sie.
# Seiten, die es nur im Wiki gibt, bleiben erhalten.
# Aufruf: scripts/publish-wiki.sh <Adresse des Wiki-Repos>
set -euo pipefail

cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

git clone --quiet --depth 1 "$1" "$tmp/wiki"
cp wiki/*.md "$tmp/wiki/"
cd "$tmp/wiki"
git add -A
if git diff --cached --quiet; then
  echo "Wiki ist schon aktuell."
  exit 0
fi
git commit --quiet -m "Wiki aus dem Repository aktualisiert"
git push --quiet origin HEAD
echo "Wiki aktualisiert."
