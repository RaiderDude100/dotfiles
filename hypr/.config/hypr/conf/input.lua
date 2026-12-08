hl.config({
    input = {
        kb_layout    = "us",
        kb_variant   = "",
        kb_model     = "",
        kb_options   = "fkeys:basic_13-24",
        kb_rules     = "",
        follow_mouse = 1,
        sensitivity  = 0, -- -1.0 - 1.0, 0 means no modification.
        numlock_by_default = true,
        repeat_rate = 30,
        repeat_delay = 200,
        accel_profile = flat,
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

local volume_gesture = function(change) hl.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. math.abs(change) .. "%" .. (change<0 and "-" or "+")) hl.exec_cmd("~/.config/hypr/scripts/osd-volume.sh") end
hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
        start = function(e) volume_gesture(-0.25 * e.delta.y) end,
        update = function(e) volume_gesture(-0.25 * e.delta.y) end
    }
})

local brightness_gesture = function(change) hl.exec_cmd("brightnessctl -e4 -n5 set " .. math.abs(change) .. "%" .. (change<0 and "-" or "+")) hl.exec_cmd("~/.config/hypr/scripts/osd-brightness.sh") end
hl.gesture({
    fingers = 4,
    direction = "vertical",
    action = {
        start = function(e) brightness_gesture(-0.25 * e.delta.y) end,
        update = function(e) brightness_gesture(-0.25 * e.delta.y) end
    }
})
