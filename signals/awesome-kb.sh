#!/bin/sh

signal="status::usb-keyboard"

status="disconnected"
OLD_STATUS=""

cont=0
c=450
rr=500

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
