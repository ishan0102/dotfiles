#!/bin/sh
# Install from the interactive login session, which can read Documents.
set -eu
umask 077
jobs=$(cd "$(dirname "$0")" && pwd)
runtime="$HOME/.local/share/feed-jobs"
sites="$HOME/Documents/code/websites"
mkdir -p "$runtime/rsrch"
cp "$jobs/rsrch.sh" "$jobs/engblogs.sh" "$runtime/"
cp "$sites/rsrch.space/scripts/main.py" "$sites/rsrch.space/scripts/requirements.txt" "$sites/rsrch.space/scripts/.env" "$runtime/rsrch/"
uv venv --allow-existing --python 3.11 "$runtime/rsrch/.venv"
uv pip install --python "$runtime/rsrch/.venv/bin/python" -r "$runtime/rsrch/requirements.txt"
