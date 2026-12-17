#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="."
BACKUP_FILE="gnome-settings-$(date +%Y%m%d-%H%M%S).dconf"

SCHEMAS=(
    org.gnome.desktop.wm.keybindings
    org.gnome.mutter.keybindings
    org.gnome.shell.keybindings
    org.gnome.settings-daemon.plugins.media-keys
)

backup() {
    local file="${1:-$BACKUP_FILE}"

    {
        for schema in "${SCHEMAS[@]}"; do
            echo "# Schema: $schema"
            dconf dump "/${schema//./\/}/"
        done
    } > "$file"

    echo "Backup saved: $file"
}

restore() {
    local file="${1:?Usage: $0 restore FILE}"

    [[ -f "$file" ]] || {
        echo "Backup not found: $file"
        exit 1
    }

    echo "This will restore the selected settings."
    read -rp "Continue? [y/N] " answer
    [[ "$answer" =~ ^[Yy]$ ]] || exit 0

    # Keep a snapshot of the current settings before changing anything.
    local current_backup
    current_backup=$(mktemp "./gnome-settings-before-restore-$(date +%Y%m%d-%H%M%S)-XXXXXX.dconf")
    backup "$current_backup"

    # Restore each schema from its own section.
    for schema in "${SCHEMAS[@]}"; do
        local path="/${schema//./\/}/"
        local tmp
        tmp=$(mktemp)
        trap 'rm -f "$tmp"' EXIT

        awk -v target="# Schema: $schema" '
            $0 == target { found=1; next }
            /^# Schema:/ { if (found) exit }
            found { print }
        ' "$file" > "$tmp"

        if [[ -s "$tmp" ]]; then
            dconf load "$path" < "$tmp"
        fi

        rm -f "$tmp"
        trap - EXIT
    done

    echo "Shortcuts restored."
}

list() {
    find "$BACKUP_DIR" -maxdepth 1 \
        -name 'gnome-settings-*.dconf' -printf '%f\n' |
        sort -r
}

case "${1:-}" in
    backup)
        backup "${2:-}"
        ;;
    restore)
        restore "${2:-}"
        ;;
    list)
        list
        ;;
    *)
        echo "Usage: $0 {backup [file]|restore file|list}"
        exit 1
        ;;
esac

