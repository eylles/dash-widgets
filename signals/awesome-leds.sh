#!/bin/sh

export LANG=C

# either on or off
CAPS=""
caps_old=""
# either on or off
NUMS=""
nums_old=""

ledcaps="leds::capslock"
lednums="leds::numslock"

sig_handler () {
    cont=1
}

get_leds () {
    # xset q | awk '/00: Caps Lock:/ { print "CAPS=" $4 "::""NUMS=" $8 }'
    xset q | awk '/00: Caps Lock:/ { print $4 "::" $8 }'
}

cont=0

milisecs=225
jitter_range="10-100"

main () {
    while [ "$cont" -eq 0 ]; do
        LEDS="$(get_leds)"
        CAPS="${LEDS%%::*}"
        NUMS="${LEDS##*::}"
        if [ "$CAPS" != "$caps_old" ]; then
            awesome-client "awesome.emit_signal('$ledcaps','$CAPS')"
        fi
        if [ "$NUMS" != "$nums_old" ]; then
            awesome-client "awesome.emit_signal('$lednums','$NUMS')"
        fi
        caps_old="$CAPS"
        nums_old="$NUMS"
        jitter=$(shuf -i $jitter_range -n 1)
        millis=$(( milisecs + jitter ))
        time="0.${millis}"
        sleep "$time"
    done
}

trap 'sig_handler' INT TERM HUP

main > /dev/null 2>&1
