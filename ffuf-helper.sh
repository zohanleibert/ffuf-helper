#!/bin/bash

target=$1

if [ -z "$target" ]; then
    echo "Usage: ./ffuf-helper.sh https://target.com"
    exit 1
fi

wordlist="/usr/share/wordlists/dirb/common.txt"

echo "[+] Starting FFUF scan on $target"

ffuf -u $target/FUZZ \
-w $wordlist \
-mc 200,403 \
-c \
-o results.json

echo "[+] Scan complete"
