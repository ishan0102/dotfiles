#!/bin/sh

set -eu

PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"
export PATH

mkdir -p "$HOME/.cron"
exec > "$HOME/.cron/rsrch.log" 2>&1

printf 'Started: %s\n' "$(date)"
cd "$HOME/.local/share/feed-jobs/rsrch"
exec .venv/bin/python -u main.py
