-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function()
	hl.exec_cmd("noctalia")
	hl.exec_cmd("wl-paste --watch cliphist store")
	hl.exec_cmd("cliphist wipe")
	hl.exec_cmd("openrgb -m Direct -c 00FF00")
end)
