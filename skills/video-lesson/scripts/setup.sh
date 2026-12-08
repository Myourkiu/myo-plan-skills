#!/usr/bin/env bash
# One-time setup: Python env for narration + alignment, Node deps for the Remotion engine. Needs python3.10+, node 18+, ffmpeg.
set -e
S="$(cd "$(dirname "$0")/.." && pwd)"; source "$S/scripts/env.sh"
command -v ffmpeg >/dev/null || { echo "NEEDS: ffmpeg on PATH"; exit 2; }
[ -x "$PY" ] || "$SYSPY" -m venv "$VENV"
"$PY" -m pip --version >/dev/null 2>&1 || "$PY" -m ensurepip >/dev/null
"$PY" -m pip install -q kokoro faster-whisper soundfile numpy
(cd "$S/engine" && npm install --silent)
echo "ok: python at $VENV, engine deps installed"
