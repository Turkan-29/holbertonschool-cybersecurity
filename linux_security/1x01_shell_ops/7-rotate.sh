#!/bin/bash
dir="${1%/}"
[ -d "$1" ] || exit 1
mkdir -p "$dir/backups"
for file in "$dir"/*.log; do
    [ -f "$file" ] || continue
    if [ "$(stat -c %s "$file")" -gt 1024 ]; then
        gzip -c "$file" > "$dir/backups/$(basename "$file").gz" && rm "$file"
    else
        echo "Skipping small file: $(basename "$file")"
    fi
done
