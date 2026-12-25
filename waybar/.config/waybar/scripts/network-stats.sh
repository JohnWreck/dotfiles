#!/usr/bin/env bash

IFACE=$(ip route get 1.1.1.1 2>/dev/null |
    awk '{for(i=1;i<=NF;i++) if($i=="dev") print $(i+1); exit}')

if [ -z "$IFACE" ]; then
    echo "Network disconnected"
    exit 0
fi

STATS="/sys/class/net/$IFACE/statistics"

RX=$(cat "$STATS/rx_bytes")
TX=$(cat "$STATS/tx_bytes")

RX_ERRORS=$(cat "$STATS/rx_errors")
TX_ERRORS=$(cat "$STATS/tx_errors")

RX_DROPPED=$(cat "$STATS/rx_dropped")
TX_DROPPED=$(cat "$STATS/tx_dropped")

format_bytes() {
    numfmt --to=iec-i --suffix=B "$1"
}

printf 'Interface: %s\n' "$IFACE"
printf 'Downloaded: %s\n' "$(format_bytes "$RX")"
printf 'Uploaded:   %s\n' "$(format_bytes "$TX")"
printf 'Dropped TX/RX: %s/%s\n' "$TX_DROPPED" "$RX_DROPPED"
printf 'Errors TX/RX: %s/%s\n' "$TX_ERRORS" "$RX_ERRORS"

