#!/usr/bin/env bash

FILE="${1:-/opt/hr/to_delete.txt}"

if [ ! -f "$FILE" ]; then
    echo "File not found: $FILE" >&2
    exit 1
fi

while IFS= read -r username || [ -n "$username" ]; do
    username="$(echo "$username" | xargs)"
    [ -z "$username" ] && continue

    if id "$username" >/dev/null 2>&1; then
        usermod -L "$username" 2>/dev/null || passwd -l "$username" >/dev/null 2>&1
        echo "User $username locked"
    else
        echo "User $username not found"
    fi
done < "$FILE"
