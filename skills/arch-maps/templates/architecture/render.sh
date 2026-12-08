#!/usr/bin/env bash
# Regenerates every diagram (LLD v1, flow maps, banner, HLD) and renders them to PNG at 2x.
# Runs on macOS, Linux and Windows (Git Bash). Set CHROME if Chrome is somewhere else.
set -euo pipefail
cd "$(dirname "$0")/.."
export PYTHONUTF8=1  # Windows would write the SVG/HTML in cp1252 otherwise
PYBIN="$(command -v python3 2>/dev/null || true)"; "$PYBIN" -c 0 2>/dev/null || PYBIN="$(command -v python)"
case "$(uname -s)" in
  MINGW*|MSYS*|CYGWIN*) WIN=1; DEF="/c/Program Files/Google/Chrome/Application/chrome.exe";;
  Darwin) WIN=0; DEF="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";;
  *) WIN=0; DEF="$(command -v google-chrome || command -v chromium || echo google-chrome)";;
esac
CHROME="${CHROME:-$DEF}"
# Chrome needs native paths: C:/... on Windows, /... elsewhere
if [ "$WIN" = 1 ]; then HERE="$(cygpath -m "$PWD")"; URL="file:///$HERE"; else HERE="$PWD"; URL="file://$HERE"; fi
shot() { "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 --virtual-time-budget=4000 --window-size="$2,$3" --screenshot="$HERE/$4" "$URL/$1" 2>/dev/null; }
size() { "$PYBIN" -c "import re,sys;m=re.search(r'viewBox=\"0 0 (\d+) (\d+)',open(sys.argv[1],encoding='utf-8').read());print(m[1],m[2])" "$1" | tr -d '\r'; }
"$PYBIN" architecture/draw_flows.py >/dev/null
for f in architecture/v*.svg architecture/flows/*.svg; do read w h < <(size "$f"); shot "$f" "$w" "$h" "${f%.svg}.png"; done
if [ -f assets/build.py ]; then
  bh=$("$PYBIN" assets/build.py | tr -d '\r')
  shot assets/banner.html 1280 "$bh" assets/banner.png
  shot assets/hld.html 1200 500 assets/hld-light.png
fi
echo "rendered; now open every PNG and check it"
