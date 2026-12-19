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
	-- At login Steam's stage 2 can race its update-UI child (which still holds steam.pipe open),
	-- decide Steam is already running and exit. Retry once if no client came up.
	hl.exec_cmd("steam; sleep 5; pgrep -x steamwebhelper >/dev/null || steam")
end)
