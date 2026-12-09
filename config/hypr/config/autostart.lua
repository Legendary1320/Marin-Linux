-- Auto-start config
-- if you dont use UWSM add your auto start programs here, otherwise use XDG autostart https://wiki.archlinux.org/title/XDG_Autostart

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    -- Waybar
    hl.exec_cmd("waybar")
    -- Cursor Marin-Pink
    hl.exec_cmd("hyprctl setcursor Marin-Pink 24")
    -- Fondo de pantalla
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("sleep 2 && awww img /var/lib/noctalia-greeter/1400582.png")
end)
