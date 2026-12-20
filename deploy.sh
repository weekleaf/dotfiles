#!/bin/sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
MANIFEST="$SCRIPT_DIR/MANIFEST"

symlink_file() {
    filename="$SCRIPT_DIR/$1"
    destination="$HOME/${2:+$2/}$1"

    mkdir -p "$(dirname -- "$destination")"

    if [ -L "$destination" ]; then
        printf '[WARNING] %s already symlinked\n' "$filename"
        return 0
    fi

    if [ -e "$destination" ]; then
        printf "[ERROR] %s exists but it's not a symlink. Please fix that manually\n" "$destination" >&2
        exit 1
    fi

    ln -s "$filename" "$destination"
    printf '[OK] %s -> %s\n' "$filename" "$destination"
}

while IFS='|' read -r filename operation destination || [ -n "$filename" ]; do
    case "$filename" in
        ''|\#*) continue ;;
    esac

    case "$operation" in
        symlink)
            symlink_file "$filename" "$destination"
            ;;
        *)
            printf '[WARNING] Unknown operation %s. Skipping...\n' "$operation" >&2
            ;;
    esac
done < "$MANIFEST"
