#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p assets/fonts
base=https://raw.githubusercontent.com/rastikerdar/vazirmatn/v33.003
font=assets/fonts/Vazirmatn-Variable.woff2
license=assets/fonts/OFL.txt
if [[ -s "$font" && -s "$license" && "$(head -c 4 "$font")" == wOF2 ]] && grep -qi 'SIL OPEN FONT LICENSE' "$license"; then exit 0; fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
curl -fLsS --retry 2 --connect-timeout 15 --max-time 60 "$base/fonts/webfonts/Vazirmatn%5Bwght%5D.woff2" -o "$work/font"
curl -fLsS --retry 2 --connect-timeout 15 --max-time 60 "$base/OFL.txt" -o "$work/license"
[[ "$(head -c 4 "$work/font")" == wOF2 ]]
grep -qi 'SIL OPEN FONT LICENSE' "$work/license"
mv "$work/font" "$font"
mv "$work/license" "$license"
echo 'Local Vazirmatn installed.'
