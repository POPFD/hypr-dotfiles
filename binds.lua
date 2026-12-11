---------------------
---- KEYBINDINGS ----
---------------------

-- See https://wiki.hypr.land/configuring/core/binds/
-- and https://wiki.hypr.land/configuring/core/dispatchers/

local programs = require("programs")

local mainMod = "SUPER"

local function key(combo)
    return mainMod .. " + " .. combo
end

-- Window control
hl.bind(key("Q"), hl.dsp.window.close())
hl.bind(key("T"), hl.dsp.window.float({ action = "toggle" }))
hl.bind(key("P"), hl.dsp.window.pseudo())
hl.bind(key("J"), hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(key("F"), hl.dsp.window.fullscreen())

-- Window focus
hl.bind(key("left"),  hl.dsp.focus({ direction = "left" }))
hl.bind(key("right"), hl.dsp.focus({ direction = "right" }))
hl.bind(key("up"),    hl.dsp.focus({ direction = "up" }))
hl.bind(key("down"),  hl.dsp.focus({ direction = "down" }))

-- Move windows around current workspace
hl.bind(key("CONTROL + left"),  hl.dsp.window.move({ direction = "left" }))
hl.bind(key("CONTROL + right"), hl.dsp.window.move({ direction = "right" }))
hl.bind(key("CONTROL + up"),    hl.dsp.window.move({ direction = "up" }))
hl.bind(key("CONTROL + down"),  hl.dsp.window.move({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
-- (window.move follows the window to the workspace, like the old movetoworkspace)
for i = 1, 10 do
    local digit = i % 10 -- workspace 10 lives on the 0 key
    hl.bind(key(digit),               hl.dsp.focus({ workspace = i }))
    hl.bind(key("SHIFT + " .. digit), hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(key("mouse_down"), hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key("mouse_up"),   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(key("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

-- Programs
hl.bind(key("RETURN"),      hl.dsp.exec_cmd(programs.terminal))
hl.bind(key("E"),           hl.dsp.exec_cmd(programs.fileManager))
hl.bind(key("SPACE"),       hl.dsp.exec_cmd(programs.menu))
hl.bind(key("B"),           hl.dsp.exec_cmd(programs.browser))
hl.bind(key("C"),           hl.dsp.exec_cmd(programs.calculator))
hl.bind(key("I"),           hl.dsp.exec_cmd(programs.ide))
hl.bind(key("SHIFT + f23"), hl.dsp.exec_cmd("xdg-open " .. programs.ai_url))

-- Screenshots (Print key emits Super+Shift+S on this keyboard)
hl.bind(key("SHIFT + S"), hl.dsp.exec_cmd(
    [[grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" - | wl-copy]]
))
hl.bind(key("SHIFT + CTRL + S"), hl.dsp.exec_cmd("grim - | wl-copy"))

-- Power and lock binds
hl.bind(key("L"),         hl.dsp.exec_cmd("hyprlock -c ~/.config/hypr/lock.conf"))
hl.bind(key("SHIFT + L"), hl.dsp.exec_cmd("poweroff"))
