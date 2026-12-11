Just my repository for hyprland dotfiles.

This is barebones and what I use as my daily driver for some devices.

Clone or move all the files into `~/.conf/hypr/`

Requires Hyprland 0.57 or newer: the compositor config is Lua (`hyprland.lua`, which
`require`s the other `*.lua` files). `lock.conf` is still hyprlang, as hyprlock has not
moved to Lua.

waybar is not started from the Hyprland config: it runs as the `waybar.service` systemd
user unit, which `install-deps.sh` enables (`systemctl --user enable waybar.service`).
