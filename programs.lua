------------------
---- PROGRAMS ----
------------------

-- Shared by binds.lua and autostart.lua via require("programs").
-- Every command is run through `sh -c`, so ~ and $VARS expand as usual.

return {
    terminal    = "kitty -c ~/.config/hypr/kitty.conf",
    fileManager = "dolphin",
    menu        = "wofi -s ~/.config/hypr/wofi.css --show drun",
    browser     = "firefox",
    calculator  = "speedcrunch",
    ide         = "code",
    ai_url      = "https://claude.ai",
}
