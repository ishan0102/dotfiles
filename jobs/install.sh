#!/bin/sh
# Install from the interactive login session, which can read Documents.
set -eu
umask 077
jobs=$(cd "$(dirname "$0")" && pwd)
runtime="$HOME/.local/share/feed-jobs"
sites="$HOME/Documents/code/websites"
mkdir -p "$runtime/rsrch" "$runtime/engblogs"
cp "$jobs/rsrch.sh" "$jobs/engblogs.sh" "$runtime/"
cp "$sites/rsrch.space/scripts/main.py" "$sites/rsrch.space/scripts/requirements.txt" "$sites/rsrch.space/scripts/.env" "$runtime/rsrch/"
cp "$sites/engblogs.dev/scripts/"*.py "$sites/engblogs.dev/scripts/pyproject.toml" "$sites/engblogs.dev/scripts/uv.lock" "$sites/engblogs.dev/scripts/.env" "$runtime/engblogs/"
uv venv --allow-existing --python 3.11 "$runtime/rsrch/.venv"
uv pip install --python "$runtime/rsrch/.venv/bin/python" -r "$runtime/rsrch/requirements.txt"
(cd "$runtime/engblogs" && uv sync --locked --python 3.13)
