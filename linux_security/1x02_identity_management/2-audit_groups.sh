#!/bin/bash
passwd_file="${1:-/etc/passwd}"
while IFS=: read -r user _ uid _; do
    [ "$uid" -ge 1000 ] || continue
    for group in $(id -nG "$user" 2>/dev/null); do
        case "$group" in
            disk|docker|shadow) echo "$user:$group" ;;
        esac
    done
done < "$passwd_file"
