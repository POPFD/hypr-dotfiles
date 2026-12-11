-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/
-- hyprland.start fires once per session (the old exec-once), not on reload.
--
-- waybar is not started here: it runs as the systemd user service
-- waybar.service (enabled by install-deps.sh), which Hyprland brings up through
-- hyprland-session.target -> graphical-session.target. Starting it here as well
-- gives two bars.

local programs = require("programs")

hl.on("hyprland.start", function()
    hl.exec_cmd("touch $XDG_RUNTIME_DIR/hypr-first-shell && " .. programs.terminal)
    hl.exec_cmd("swaybg -i ~/.config/hypr/assets/pexels-robshumski-1903702.jpg")
    hl.exec_cmd('tmux setenv -g HYRLAND_INSTANCE_SIGNATURE "$HYPRLAND_INSTANCE_SIGNATURE"')
end)
