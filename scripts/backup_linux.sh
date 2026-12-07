#!/bin/bash
# backup_linux.sh - backs up ~/assignment/linux into a timestamped tar.gz

SRC="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TS=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TS.tar.gz"

if [ ! -d "$SRC" ]; then
    echo "ERROR: source folder $SRC does not exist" >&2
    exit 1
fi
mkdir -p "$DEST"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup created: $ARCHIVE"
