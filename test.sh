#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/init"/{bin,proc,dev}
cp /bin/busybox "$tmp/init/bin/"
cp guest-init "$tmp/init/init"
(cd "$tmp/init" && find . -print0 | cpio --null -o -H newc 2>/dev/null | gzip -1) > "$tmp/init.gz"
kernel=$(find /boot -maxdepth 1 -name 'vmlinuz-*' | sort -V | tail -1)
sudo install -m 644 "$kernel" "$tmp/linux"
mkdir -p evidence
./run.sh "$tmp/linux" "$tmp/init.gz" evidence/serial.log
