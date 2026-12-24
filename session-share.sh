#!/bin/sh
# Finds a working Python 3.9+ (on Windows `python3` is often a Store stub) and runs share.py.
dir=$(dirname "$0")
if command -v cygpath >/dev/null 2>&1; then
  dir=$(cygpath -m "$dir")
  export MSYS_NO_PATHCONV=1 MSYS2_ARG_CONV_EXCL='*'  # keep Git Bash from rewriting URLs
fi
export PYTHONUTF8=1
for py in python3 python py; do
  if "$py" -c 'import sys; sys.exit(sys.version_info < (3, 9))' </dev/null >/dev/null 2>&1; then
    exec "$py" "$dir/share.py" "$@"
  fi
done
echo "session-share: needs Python 3.9 or newer on PATH (https://www.python.org/downloads/)" >&2
exit 1
