#!/usr/bin/env bash
set -euo pipefail
kernel=${1:?bzImage}
initramfs=${2:?initramfs}
log=${3:?serial log}
nonce=$(cat /proc/sys/kernel/random/uuid)
args=()
if [[ $# -ge 4 ]]; then args+=(-drive "file=$4,format=raw,if=virtio,snapshot=on"); fi
status=0
timeout "${BOOT_TIMEOUT:-180}" qemu-system-x86_64 -machine accel=tcg -cpu max -m 1024 \
  -no-reboot -display none -monitor none -serial stdio -nic none \
  -kernel "$kernel" -initrd "$initramfs" -append "console=ttyS0 panic=-1 rdinit=/init proof=$nonce" \
  "${args[@]}" > "$log" 2>&1 || status=$?
tail -30 "$log"
test "$status" = 0
tr -d '\r' < "$log" | grep -Fx "LKB_BOOT_OK $nonce"
