#!/bin/sh
set -eu

BOARD_DIR="$(dirname "$0")"

install -m 0644 -D "$BOARD_DIR"/extlinux.conf "$TARGET_DIR"/boot/extlinux/extlinux.conf

# Run a separate login on HDMI; /dev/console remains on the debug UART.
if ! grep -q '^tty1::' "$TARGET_DIR/etc/inittab"; then
	printf '\n# HDMI console\ntty1::respawn:/sbin/getty -L tty1 0 linux\n' >> "$TARGET_DIR/etc/inittab"
fi
