#!/usr/bin/env bash

IFACE=$(ip route get 1.1.1.1 2>/dev/null |
    awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1); exit}')

if [ -z "$IFACE" ]; then
    echo "Network disconnected"
    exit 0
fi

RX=$(cat "/sys/class/net/$IFACE/statistics/rx_bytes")
TX=$(cat "/sys/class/net/$IFACE/statistics/tx_bytes")

format_bytes() {
    numfmt --to=iec-i --suffix=B "$1"
}

printf 'Interface: %s\nDownloaded: %s\nUploaded: %s' \
    "$IFACE" "$(format_bytes "$RX")" "$(format_bytes "$TX")"
