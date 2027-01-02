#!/bin/bash
passwd_file="${1:-/etc/passwd}"
awk -F: '$3 >= 1000 {print $1}' "$passwd_file" | while read -r user; do
    id -nG "$user" 2>/dev/null | tr ' ' '\n' | grep -xE 'disk|docker|shadow' | while read -r group; do
        echo "$user:$group"
    done
done
