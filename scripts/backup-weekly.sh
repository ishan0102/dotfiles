#!/bin/sh
# Copy active work and important personal files to the private devbox.
set -eu
umask 077
host=${DEVBOX_IP:-devbox}
state="$HOME/.local/state/mac-backup"
mkdir -p "$state"
if ! mkdir "$state/running" 2>/dev/null; then
    printf '%s\n' 'A backup is already running; inspect the lock before retrying.' >&2
    exit 1
fi
trap 'rmdir "$state/running"' EXIT
trap 'exit 1' HUP INT TERM
for source in "$HOME/Documents/projects" "$HOME/dotfiles" "$HOME/happenstance" "$HOME/Documents/personal/documents" "$HOME/Documents/personal/family" "$HOME/Documents/personal/health"; do
    test -d "$source" || { printf 'Missing backup source: %s\n' "$source" >&2; exit 1; }
done
ssh -o BatchMode=yes -o ConnectTimeout=10 "$host" 'umask 077; mkdir -p "$HOME/documents/mac-backup" "$HOME/documents/personal-backup" "$HOME/documents/library/backup-records/codex-automations"'
export RSYNC_RSH='ssh -o BatchMode=yes -o ConnectTimeout=10'
for source in "$HOME/Documents/projects" "$HOME/dotfiles" "$HOME/happenstance"; do
    destination=${source##*/}
    [ "$destination" != projects ] || destination=code
    rsync -az --stats --exclude=.git/ --exclude=node_modules/ --exclude=venv/ --exclude=.venv/ --exclude=__pycache__/ --exclude=.next/ --exclude=/happenstance-ios/build/ \
        "$@" "$source/" "$host:documents/mac-backup/$destination/"
done
rsync -az --stats "$@" "$HOME/Documents/personal/documents" "$HOME/Documents/personal/family" "$HOME/Documents/personal/health" "$host:documents/personal-backup/"
if test -d "$HOME/.codex/automations"; then
    rsync -az --stats "$@" --include='*/' --include=automation.toml --exclude='*' "$HOME/.codex/automations/" "$host:documents/library/backup-records/codex-automations/"
fi
# A dry run is not a completed backup.
case " $* " in *' --dry-run '*|*' -n '*) ;; *) date -u '+%Y-%m-%dT%H:%M:%SZ' > "$state/last-success" ;; esac
