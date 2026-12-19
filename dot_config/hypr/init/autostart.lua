-- Custom autostart: swaync runs first so HLDE quickshell uses it for notifications.

hl.on("hyprland.start", function()
	hl.exec_cmd("swaync")
end)

-- startup.lua registers its own hyprland.start handler for the rest of the apps
local config_dir = (os.getenv("XDG_CONFIG_HOME") or os.getenv("HOME") .. "/.config") .. "/hypr"
dofile(config_dir .. "/regular/startup.lua")

hl.on("hyprland.start", function()
	-- After a Hyprland upgrade, hyprpm can only rebuild plugins once the new
	-- version is actually running (it compares the running compositor's commit
	-- with the installed headers), so update here, then load.
	hl.exec_cmd("hyprpm update -n && hyprpm reload -n")
	hl.exec_cmd("discord")
	-- A stale steam.pid/steam.pipe (unclean shutdown) makes Steam think it's already running and exit.
	hl.exec_cmd("rm -f $HOME/.steam/steam.pid $HOME/.steam/steam.pipe && steam")
end)
