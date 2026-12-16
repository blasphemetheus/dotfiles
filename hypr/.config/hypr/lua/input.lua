-- Mouse/touchpad behaviour is per machine role, like the keybinds: scroll
-- direction and click style are personal to the device in front of you, so
-- the desktop (mouse) and laptop (touchpad) each keep their own file. Both are
-- edited live with hyprinput (Super+Ctrl+I, ~/git/hyprdisplays), which writes
-- only between its markers. Loaded after look.lua so these values win over the
-- shared input = {} block there (keyboard layout, focus).
local profile = "desktop"
local f = io.open("/etc/dotfiles/power.json", "r")
if f then
    profile = f:read("a"):match('"profile":"(%w+)"') or profile
    f:close()
end
require("./lua/input-" .. profile .. ".lua")
