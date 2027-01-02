#!/bin/bash
pkg="${1:-libpam-pwquality}"
file="${2:-/etc/pam.d/common-password}"
rule="password requisite pam_pwquality.so retry=3 minlen=12 minclass=3"

if ! dpkg -s "$pkg" > /dev/null 2>&1; then
    apt-get update && apt-get install -y "$pkg" || exit 1
fi

if grep -qE '^password.*pam_pwquality\.so' "$file"; then
    sed -i -E "s/^password.*pam_pwquality\.so.*/$rule/" "$file"
elif grep -qE '^password.*pam_unix\.so' "$file"; then
    sed -i "/^password.*pam_unix\.so/i $rule" "$file"
else
    echo "$rule" >> "$file"
fi
