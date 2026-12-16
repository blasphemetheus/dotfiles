-- Input, cursor and accessibility settings are per machine role, like the
-- keybinds: scroll direction, touchpad clicks, gestures, cursor size, focus
-- style and key repeat are personal to the device in front of you, so the
-- desktop (mouse) and laptop (touchpad) each keep their own file. Both are
-- edited with hyprinput (Super+Ctrl+I, ~/git/hyprdisplays), which writes only
-- between its markers. Loaded after look.lua, animations.lua and binds.lua
-- (see hyprland.lua) because it owns input.follow_mouse, animations.enabled,
-- the workspace-swipe gesture and the cursor env vars, and must win.
local profile = "desktop"
local f = io.open("/etc/dotfiles/power.json", "r")
if f then
    profile = f:read("a"):match('"profile":"(%w+)"') or profile
    f:close()
end
require("./lua/input-" .. profile .. ".lua")
