#!/bin/bash

if [[ ! -d "$1" ]]; then
    exit 1
fi

DIR="${1%/}"
mkdir -p "$DIR/backups"

for file in "$DIR"/*.log; do
    [[ -f "$file" ]] || continue
    filename=$(basename "$file")
    size=$(stat -c%s "$file")

    if [[ "$size" -gt 1024 ]]; then
        gzip "$file"
        mv "${file}.gz" "$DIR/backups/"
    else
        echo "Skipping small file: $filename"
    fi
done
