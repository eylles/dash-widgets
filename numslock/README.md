# A numslock widget for awesome

This is a numslock widget that provides an indicator for the state of the numslock key.

The widget is clickable and will toggle the nums lock state when you click on it.

The widget got the option to auto hide and only show when you connect a usb keyboard, useful when
you are on a laptop that lacks a numpad and do connect a keyboard that has a numpad.

# requirements

This depends on xset to read the nusmlock status with the leds signal and on xdotool to toggle the
nusmlock status on click.

For the auto hide/show feature the signal relies on lsusb and grepping if one of the connected
devices is a keyboard.

# Usage

``` lua
-- numslock widget
local numslock = require("dash-widgets.numslock")
-- you can configure the displayed text for activated and deactivated
-- with pango markup
numslock.activated = "<b>9</b>"
numslock.deactivated = "<span foreground="purple">9</span>"
-- the width of the textbox is configurable too
numslock.forced_width = 30
-- by default click to toggle is deactivated, set this up to activate it
numslock.click_to_toggle = true
-- the initial visibility of the widget, by default true
numslock.visible = true
-- if the usb-keyboard signal is used to determine widget visibilitu
numslock.use_usb_kb_signal = false


-- LEDS signal from awesome-leds
require("dash-widgets.signals.leds")

-- USB keyboard connected from awesome-kb
require("dash-widgets.signals.usb_kb")

-- you can add the widget to your statusbar like this
s.mywibox:setup {
    layout = wibox.layout.align.horizontal,
    { -- Left widgets
        layout = wibox.layout.fixed.horizontal,
        mylauncher,
        s.mytaglist,
        s.mypromptbox,
    },
    s.mytasklist, -- Middle widget
    { -- Right widgets
        layout = wibox.layout.fixed.horizontal,
        mykeyboardlayout,
        numslock
        wibox.widget.systray(),
        mytextclock,
        s.mylayoutbox,
    },
}
```

# Notes

This widget inspired by [awesome-capslock_widget](https://github.com/stefano-m/awesome-capslock_widget)
but currently follows the capslock widget from this very repo.
