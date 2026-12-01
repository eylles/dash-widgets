# Brightness widget slider

This is a slider widget that provides control for the screen brightness.

the wdiget used called slider_drag is an (at the time) open Pull Request on the awesome wm github
repo https://github.com/awesomeWM/awesome/pull/3533, however this repo targets the stable release
of awesome (awesome v4.3) fortunately the slider from the master branch and more important the one
from the PR is compatible with v4.3 without any issue, so for the time being i'm just providing the
base widget on this repo straight from the PR, as soon as awesome v4.4 is out i'm changing this to
the proper widget.

Mind you this widget still ain't on it's final form, probably.

# requirements

a posix compliant shell interpreter for the signal provider (i use dash), a program that can get and
set screen brightness (right now blight is supported but i'll support more utilities)

# configuration

## config options

| Variable        | Description                                             | Type         | Default Value |
| ---             | ---                                                     | ------       | ------        |
| `col_fg`        | the active color of the slider and border of the handle | string (hex) | "#00ffff"     |
| `col_bg`[1]     | the background color of the bar,                        | string (hex) | "#006666"     |
| `col_handle`[2] | the color of the handle when not mute                   | string (hex) | "#ffffff"     |
| `bar_height`    | the height of the slider bar                            | integer      | 5             |
| `icon`          | table that contains the height and icon path            | table        | nil           |

[1] note: if you don't set col_bg then a darker shade of col_fg will be calculated

[2] note: if you don't set col_handle then a lighter shade of col_fg will be calculated

## config examples

<img src="../sliders.png">

to set up like the ones from the screenshot do like this into your rc.lua (or the sub .lua where you
define your dashboard wibox)

```lua
-- define this before your dashboard wibox

-- i use a local icon theme that is just papirus recolored
-- defined as XDG_DATA_HOME/icons/papirus-pywal/
local t_icons = os.getenv("XDG_DATA_HOME") .. "/icons/papirus-pywal/"

-- brightness signal
require("dash-widgets.signals.brightness")

-- brightness
local brightness = require("dash-widgets.brightness")
local brightnessimg = {
    path = gears.surface(t_icons .. "16x16/symbolic/status/weather-clear-symbolic.svg"),
    height = icon_height,
}
local brightness_widget = brightness.new({
    bar_height = 5,
    bar_shape = beautiful.slider_shape,
    col_fg = beautiful.slider_f,
    col_bg = beautiful.slider_e,
    col_handle = beautiful.fg_normal,
    icon = brightnessimg,
})


-- sum configs here

globalkeys = gears.table.join(
-- sum bindings here

    awful.key({ modkey }, "F4", function () brightness_widget:set_level("+", 5) end, {description = "Brightness Up", group = "screen"}),
    awful.key({ modkey }, "F3", function () brightness_widget:set_level("-", 5) end, {description = "Brightness Down", group = "screen"}),

    awful.key({}, "XF86MonBrightnessUp",   function () brightness_widget:set_level("+", 5) end),
    awful.key({}, "XF86MonBrightnessDown", function () brightness_widget:set_level("-", 5) end),

-- sum bindings here
)
```

# License

having used and contributed some PRs to https://github.com/gobolinux/gobo-awesome-sound ideas from
there stuck with me and quite an amount of the internals of this widget were taken from or heavily
inspired by it as such i'm licensing this widget under the same license, even tho the repo as a
whole is under the gpl v2 license, the code of the widget is covered under the terms of the MIT
license.
