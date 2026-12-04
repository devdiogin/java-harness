#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"

if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && $2 != --update ) ]]; then
    echo "Usage: $0 <project-directory> [--update]" >&2
    exit 1
fi

if [[ ! -d "$1" ]]; then
    echo "Project directory does not exist: $1" >&2
    exit 1
fi

TARGET_DIR="$(cd -- "$1" && pwd -P)"
UPDATE="${2:-}"
PENDING=0

if [[ "$SOURCE_DIR" == "$TARGET_DIR" ]]; then
    echo "Source and target must be different directories." >&2
    exit 1
fi

shopt -s nullglob
RULES=("$SOURCE_DIR"/rules/*.md)
if [[ ! -f "$SOURCE_DIR/AGENTS.md" || ${#RULES[@]} -eq 0 ]]; then
    echo "Harness files not found. Run from the harness repository." >&2
    exit 1
fi

if [[ -L "$TARGET_DIR/rules" ]]; then
    echo "Refusing symbolic link: $TARGET_DIR/rules" >&2
    exit 1
fi
mkdir -p -- "$TARGET_DIR/rules"

install_file() {
    local relative="$1"
    local source="$SOURCE_DIR/$relative"
    local target="$TARGET_DIR/$relative"
    local answer status

    if [[ -L "$target" || ( -e "$target" && ! -f "$target" ) ]]; then
        echo "Skipped (not a regular file): $relative"
        PENDING=1
    elif [[ ! -e "$target" ]]; then
        cp -- "$source" "$target"
        echo "Installed: $relative"
    elif cmp -s -- "$source" "$target"; then
        echo "Unchanged: $relative"
    elif [[ "$UPDATE" != --update ]]; then
        echo "Preserved existing file: $relative"
        PENDING=1
    else
        echo "Changes available: $relative"
        status=0
        diff -u -- "$target" "$source" || status=$?
        if (( status > 1 )); then
            echo "Unable to compare: $relative" >&2
            PENDING=1
            return
        fi

        if [[ -t 0 ]] && read -r -p "Replace $relative? [y/N] " answer \
            && [[ "$answer" == [yY] ]]; then
            cp -- "$source" "$target"
            echo "Updated: $relative"
        else
            echo "Preserved: $relative"
            PENDING=1
        fi
    fi
}

install_file "AGENTS.md"
for rule in "${RULES[@]}"; do
    install_file "rules/${rule##*/}"
done

if (( PENDING )); then
    echo "Completed with preserved files. Review and merge differences manually."
    exit 2
fi

echo "Backend-Agent is ready in: $TARGET_DIR"
