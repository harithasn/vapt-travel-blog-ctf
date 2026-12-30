#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-10.0.2.8}"
OUT_DIR="${2:-./output/ftp}"
mkdir -p "$OUT_DIR"

echo "[*] Mirroring anonymous FTP share from $TARGET (non-destructive read)..."
wget -m --no-passive -P "$OUT_DIR" "ftp://anonymous:anonymous@${TARGET}/"
