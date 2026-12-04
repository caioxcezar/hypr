-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	-- hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    -- hl.exec_cmd("xhost +SI:localuser:root")

	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd("xrandr --output DP-3 --primary")
	hl.exec_cmd("hyprctl setcursor \"Capitaine Cursors\" 24")
	hl.exec_cmd("noctalia -d")
	
	hl.exec_cmd("flatpak run com.github.wwmm.easyeffects -w")
	-- RunCommandsafe("awww-daemon", "")
	-- RunCommandsafe("wl-clip-persist", "--clipboard regular")
	-- RunCommandsafe("nm-applet", "")
	-- RunCommandsafe("blueman-applet", "")
	RunCommandsafe("steam", "-silent")
	RunCommandsafe("ABDownloadManager", "--background")
	RunCommandsafe("jetbrains-toolbox", "--minimize")
	-- RunCommandsafe("nordvpn", "status")
	-- RunCommandsafe("albert", "")
	-- RunCommandsafe("quickshell", "-d")
end)
