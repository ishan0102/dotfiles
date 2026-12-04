# shellcheck shell=bash

# Back up active projects to their existing devbox destinations.
backupmac() {
    if [ -z "${DEVBOX_IP:-}" ]; then
        printf '%s\n' 'backupmac: DEVBOX_IP is not configured' >&2
        return 1
    fi
    local source_dir destination_dir
    for source_dir in "$HOME/Documents/projects" "$HOME/dotfiles" "$HOME/happenstance"; do
        if [ ! -d "$source_dir" ]; then
            printf 'backupmac: source directory not found: %s\n' "$source_dir" >&2
            return 1
        fi
    done
    for source_dir in "$HOME/Documents/projects" "$HOME/dotfiles" "$HOME/happenstance"; do
        destination_dir=${source_dir##*/}
        # Preserve the established remote code backup when the local folder is renamed.
        [ "$destination_dir" != projects ] || destination_dir=code
        rsync -avz --progress --stats \
            --exclude=.git/ --exclude=venv/ --exclude=.venv/ \
            --exclude=.next/ --exclude=__pycache__/ --exclude=node_modules/ \
            --exclude=/happenstance-ios/build/ \
            "$@" "$source_dir/" "$DEVBOX_IP:~/documents/mac-backup/$destination_dir/" || return
    done
}
