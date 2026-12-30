#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-10.0.2.8}"
OUT_DIR="${2:-./output}"
mkdir -p "$OUT_DIR"

echo "[*] Running aggressive Nmap service/OS scan against $TARGET..."
nmap -A "$TARGET" -oA "$OUT_DIR/nmap-aggressive"
