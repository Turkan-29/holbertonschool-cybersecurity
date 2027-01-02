#!/bin/bash
config="$1"
[ -f "$config" ] || exit 1
cp -p "$config" "$config.bak" || exit 1

sed -i -E '/^[[:space:]]*#?[[:space:]]*(PermitRootLogin|PasswordAuthentication|PubkeyAuthentication)([[:space:]]|=)/Id' "$config"
sed -i '1i PermitRootLogin no\nPasswordAuthentication no\nPubkeyAuthentication yes' "$config"

if sshd -t -f "$config"; then
    systemctl reload ssh
else
    cp -p "$config.bak" "$config"
    exit 1
fi
