#!/bin/sh

kb_status_file=/tmp/external-keyboard-status

signal="status::usb-keyboard"

status="disconnected"
OLD_STATUS=""

cont=0
c=450
rr=500

write_to_file() {
    value_to_write="$1"
    file_to_write="$2"
    value_current=""
    if [ -r "$file_to_write" ]; then
        value_current="$(cat "$file_to_write")"
    fi
    case "$value_current" in
        "$value_to_write")
            : # do nothing
            ;;
        *)
            printf '%s\n' "$value_to_write" > "$file_to_write"
            ;;
    esac
}

get_exkb_status () {
    if lsusb | grep -qi keyboard >/dev/null; then
        echo "connected"
    else
        echo "disconnected"
    fi
}


sig_handler () {
    cont=1
}


send_signal() {
    awesome-client "awesome.emit_signal('$signal','$1')" >/dev/null 2>&1
}


main () {
    while [ "$cont" -eq 0 ]; do
        status="$(get_exkb_status)"
        if [ "$status" != "$OLD_STATUS" ]; then
            send_signal "$status"
            OLD_STATUS="$status"
        fi
        r=$(shuf -i 1-$rr -n 1)
        d=$(( c + r ))
        time="0.${d}"
        sleep "$time"
    done
}


trap 'sig_handler' INT TERM HUP

main > /dev/null 2>&1
