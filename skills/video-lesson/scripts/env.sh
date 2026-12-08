# sourced by the other scripts: picks the venv's python and the system python on macOS, Linux and Windows (Git Bash)
VENV="${VIDEO_LESSON_VENV:-$HOME/.cache/video-lesson/venv}"
case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) WIN=1; PY="$VENV/Scripts/python.exe";; *) WIN=0; PY="$VENV/bin/python";; esac
# Python for creating the venv. Kokoro needs 3.10–3.12 (no 3.13 yet), so prefer those over the default python.
SYSPY=""
for v in 3.12 3.11 3.10; do
  if command -v "python$v" >/dev/null 2>&1; then SYSPY="$(command -v "python$v")"; break; fi
  if [ "$WIN" = 1 ] && p="$(py "-$v" -c 'import sys;print(sys.executable)' 2>/dev/null | tr -d '\r')" && [ -n "$p" ]; then SYSPY="$(cygpath -u "$p")"; break; fi
done
if [ -z "$SYSPY" ]; then SYSPY="$(command -v python3 2>/dev/null || true)"; "$SYSPY" -c 0 2>/dev/null || SYSPY="$(command -v python)"; fi
