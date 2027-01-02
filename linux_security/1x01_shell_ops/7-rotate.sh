#!/bin/bash
dir="${1%/}"
[ -d "$1" ] || exit 1
mkdir -p "$dir/backups"
for file in "$dir"/*.log; do
    [ -f "$file" ] || continue
    if [ "$(stat -c%s "$file")" -gt 1024 ]; then
        gzip -f "$file" && mv "$file.gz" "$dir/backups/"
    else
        echo "Skipping small file: $(basename "$file")"
    fi
done
