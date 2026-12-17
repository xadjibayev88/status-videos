#!/usr/bin/env bash
# Katta skillarni (repoga sig'maydi) yangi sessiyada ~/.claude/skills ga o'rnatadi.
# Ishlatish: bash tools/install-skills.sh
set -euo pipefail
dest="$HOME/.claude/skills"
tmp="$(mktemp -d)"
mkdir -p "$dest"
get() { # repo, ichki yo'l, nom
  [ -e "$dest/$3" ] && { echo "bor: $3"; return; }
  git clone -q --depth 1 "https://github.com/$1" "$tmp/$3-src"
  cp -r "$tmp/$3-src/$2" "$dest/$3"
  echo "o'rnatildi: $3"
}
get Leonxlnx/taste-skill skills/taste-skill taste-skill   # sayt/ilova dizayni (anti-slop)
get tt-a1i/archify archify archify                       # interaktiv arxitektura diagrammalari
