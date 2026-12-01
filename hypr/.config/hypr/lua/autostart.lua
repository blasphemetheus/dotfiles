-- Autostart (was exec-once). Runs once when the compositor starts, not on reload.
local S = "~/.config/hypr/scripts"

-- HYPR_NO_AUTOSTART=1 skips all of this (nested test sessions: `Hyprland --config …`).
if os.getenv("HYPR_NO_AUTOSTART") == "1" then return end

hl.on("hyprland.start", function()
    -- Autologin boot (greetd initial_session, configuration.nix): greetd started
    -- this session with no password, so lock it before anything else appears.
    -- hyprlock IS the login screen; --strict ends the session if it can't stay up.
    if os.getenv("HYPR_AUTOLOGIN_LOCK") == "1" then
        hl.exec_cmd(S .. "/lock-wrapper.sh --strict")
    end
    -- Export Wayland env to systemd/dbus (xdg-desktop-portal, screen sharing)
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE")
    -- graphical-session.target never activates under greetd: start these directly
    hl.exec_cmd("systemctl --user start polkit-gnome-agent.service")
    hl.exec_cmd("systemctl --user start hyprwhspr-rs.service")   -- dictation daemon
    -- pooter: the daemon (same reason as above), and the prompt-first login when the
    -- user asked for it (services.pooter.startup = "prompt" in the dotfiles).
    hl.exec_cmd("systemctl --user start pooter.service")
    hl.exec_cmd([[[ "$(cat ~/.config/pooter/startup 2>/dev/null)" = prompt ] && ]] .. S .. "/prompt-toggle.sh")

    hl.exec_cmd("nm-applet &")
    hl.exec_cmd("waybar")
    hl.exec_cmd("wl-paste --watch cliphist store")   -- clipboard history daemon
    hl.exec_cmd("mako")                              -- notifications
    hl.exec_cmd("swww-daemon")                       -- wallpaper daemon
    hl.exec_cmd("bash -c 'sleep 5 && while true; do " .. S .. "/wallpaper.sh random; sleep 300; done'")  -- random wallpaper every 5 min
    hl.exec_cmd("cd ~/.config/ags && ags run")       -- AGS dashboard
    hl.exec_cmd(S .. "/battery-monitor.sh")
    hl.exec_cmd(S .. "/start-idle.sh")                          -- auto lock + suspend on idle
    hl.exec_cmd("sleep 3 && " .. S .. "/led-ctl.sh apply")   -- restore RGB (waits for openrgb server)
    -- ASUS won't train 165Hz from a cold link at session start (same wedge as
    -- S3 resume, seen after logout→login) — bounce once the session is up.
    hl.exec_cmd("sleep 2 && " .. S .. "/hdmi-wake.sh")
    -- Initial focus belongs on the VG27V. Hyprland focuses whichever output it
    -- enumerated first (the TV on HDMI-A-1 sorts before the DP ports), which
    -- is where the cursor and new windows landed on 2026-10-17.
    hl.exec_cmd([[sleep 1 && hyprctl dispatch 'hl.dsp.focus({ monitor = "desc:ASUSTek COMPUTER INC ASUS VG27V 0x0003ABEC" })']])
    hl.exec_cmd("hyprshade auto")                    -- blue light filter schedule
    hl.exec_cmd("pyprland")                          -- scratchpads
    hl.exec_cmd(S .. "/wallpaper-workspace.sh")      -- per-workspace wallpapers
    hl.exec_cmd(S .. "/eval-window-router.sh")       -- route exphil eval Dolphin windows
    hl.exec_cmd("rm -f ${XDG_RUNTIME_DIR}/wobpipe && mkfifo ${XDG_RUNTIME_DIR}/wobpipe && tail -f ${XDG_RUNTIME_DIR}/wobpipe | wob")
    -- Mirror the tmpfs Hyprland log to ~/.local/state/hyprland (post-mortems)
    hl.exec_cmd(S .. "/hyprland-log-persist.sh")
end)
