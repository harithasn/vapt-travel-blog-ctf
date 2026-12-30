#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-10.0.2.8}"
WORDLIST="${2:-/usr/share/wordlists/dirb/common.txt}"
OUT_DIR="${3:-./output/web}"
mkdir -p "$OUT_DIR"

echo "[*] Fetching /robots.txt and checking common endpoints on http://$TARGET/..."
curl -sS "http://${TARGET}/robots.txt" -o "$OUT_DIR/robots.txt" || true

if command -v gobuster >/dev/null 2>&1 && [[ -f "$WORDLIST" ]]; then
  gobuster dir -u "http://${TARGET}/" -w "$WORDLIST" -t 50 -o "$OUT_DIR/gobuster.txt"
else
  echo "[!] gobuster or wordlist not found; skipping directory brute-force."
fi
