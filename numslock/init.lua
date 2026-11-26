local awesome = awesome
local awful = require("awful")
local wibox = require("wibox")

local numslock = wibox.widget {
  widget = wibox.widget.textbox,
  align = "center",
  valign = "center",
  forced_width = 15,
}

numslock.click_to_toggle = false
numslock.visible = true
numslock.use_usb_kb_signal = false

numslock:buttons(
    awful.util.table.join(
        awful.button({}, 1, function()
            if numslock.click_to_toggle then
                awful.spawn.with_shell("xdotool key Num_Lock")
            end
        end)
    )
)

numslock.activated = "<b>9</b>"
numslock.deactivated = "9"

local tooltip = awful.tooltip({})

tooltip:add_to_object(numslock)

function numslock:check(c)
    local status = c
    tooltip.text = "Nums Lock " .. status
    if status == "on" then
        self.markup = self.activated
    else
        self.markup = self.deactivated
    end
end

numslock:check("off")

awesome.connect_signal("leds::numslock", function(s)
    numslock:check(s)
end)

awesome.connect_signal("status::usb-keyboard", function(status)
    if numslock.use_usb_kb_signal then
        if status == "connected" then
            numslock.visible = true
        else
            numslock.visible = false
        end
    end
end )

return numslock
