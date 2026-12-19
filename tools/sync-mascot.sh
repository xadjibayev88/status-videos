#!/usr/bin/env bash
# Maskot, sahnalar va tanishuvni 4 ilovaga bir xil ko'chiradi (egasi 2026-12-19).
# Foydalanish: bash tools/sync-mascot.sh <manba-ilova>   (gotopic | safar | voila | apex; standart: gotopic)
set -euo pipefail
declare -A DIR=(
  [gotopic]=/home/user/gotopic/src/components
  [safar]=/home/user/safar-ai/src/components
  [voila]=/home/user/xadjibayev88/salut/src/components
  [apex]=/home/user/apex-platform/platform/web/src/components
)
FILES="Celebrate.tsx celebrate.css WelcomeBack.tsx Intro.tsx intro.css pal/Pal.tsx pal/PalWatcher.tsx pal/pal-store.ts pal/pal.css pal/SafeMount.tsx"
SRC=${1:-gotopic}
[ -n "${DIR[$SRC]:-}" ] || { echo "Noma'lum manba: $SRC"; exit 1; }
for app in "${!DIR[@]}"; do
  [ "$app" = "$SRC" ] && continue
  dst=${DIR[$app]}
  [ -d "$dst" ] || { echo "o'tkazildi: $app (papka yo'q)"; continue; }
  mkdir -p "$dst/pal"
  changed=0
  for f in $FILES; do
    if ! cmp -s "${DIR[$SRC]}/$f" "$dst/$f"; then cp "${DIR[$SRC]}/$f" "$dst/$f"; changed=$((changed+1)); fi
  done
  echo "$app: $changed ta fayl yangilandi"
done
echo "Keyin: har ilovada typecheck va build, so'ng /deploy."
