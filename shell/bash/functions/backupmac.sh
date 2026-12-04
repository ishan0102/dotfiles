# shellcheck shell=bash

# Back up active code and Happenstance to the configured development host.
backupmac() {
    if [ -z "${DEVBOX_IP:-}" ]; then
        printf '%s\n' 'backupmac: DEVBOX_IP is not configured' >&2
        return 1
    fi

    local source_dir
    for source_dir in "$HOME/Documents/code" "$HOME/dotfiles" "$HOME/happenstance"; do
        if [ ! -d "$source_dir" ]; then
            printf 'backupmac: source directory not found: %s\n' "$source_dir" >&2
            return 1
        fi
    done

    rsync \
        -avz \
        --progress \
        --stats \
        --exclude=.git/ \
        --exclude=venv/ \
        --exclude=.venv/ \
        --exclude=.next/ \
        --exclude=__pycache__/ \
        --exclude=node_modules/ \
        --exclude=/happenstance/happenstance-ios/build/ \
        "$@" \
        "$HOME/Documents/code" \
        "$HOME/dotfiles" \
        "$HOME/happenstance" \
        "$DEVBOX_IP:~/documents/mac-backup"
}
