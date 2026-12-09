--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
	match = { float = true, xwayland = false },
	center = true,
	no_blur = true,
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = { 20, "monitor_h-120" },
	float = true,
})

hl.window_rule({
	match = { title = "^([Pp]icture[-\\s]?[Ii]n[-\\s]?[Pp]icture)(.*)$" },
	float = true,
	keep_aspect_ratio = true,
	size = { "max(monitor_w, monitor_h)*0.25", "min(monitor_w, monitor_h)*0.25" },
	pin = true,
})

hl.window_rule({
	name = "quickshel-no-focus",
	match = { class = "quickshell" },
	no_focus = true,
	no_follow_mouse = true,
})

local active_games = {}
local game_mode_enabled = false

local default_active_opacity = hl.get_config("decoration.active_opacity") or 0.95
local default_inactive_opacity = hl.get_config("decoration.inactive_opacity") or 0.85

local function is_game_window(win)
	if not win then
		return false
	end

	local win_class = win.class or ""
	if
		string.find(win_class, "steam_app")
		or string.find(win_class, "steam_proton")
		or win_class == "gamescope"
		or win_class == "mkw-recomp"
		or win_class == "bb-probe"
		or win_class == "dkb-recomp"
		or win_class:match("%.exe$")
		or win.content_type == "game"
	then
		return true
	end

	if type(win.tags) == "table" then
		for _, tag in ipairs(win.tags) do
			if tag == "game" then
				return true
			end
		end
	elseif type(win.tags) == "string" and string.find(win.tags, "game") then
		return true
	end

	return false
end

local function set_game_mode(enabled)
	if game_mode_enabled == enabled then
		return
	end
	game_mode_enabled = enabled

	if enabled then
		hl.config({
			decoration = {
				blur = { enabled = false },
				shadow = { enabled = false },
				active_opacity = 1.0,
				inactive_opacity = 1.0,
			},
			animations = { enabled = false },
		})
	else
		hl.config({
			decoration = {
				blur = { enabled = true },
				shadow = { enabled = true },
				active_opacity = default_active_opacity,
				inactive_opacity = default_inactive_opacity,
			},
			animations = { enabled = true },
		})
	end
end

local function sync_game_mode()
	set_game_mode(next(active_games) ~= nil)
end

local function register_game_window(win)
	if not win or not win.address then
		return
	end
	hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = win }))
	active_games[win.address] = true
	sync_game_mode()
end

local function unregister_game_window(win)
	if not win or not win.address or not active_games[win.address] then
		return
	end
	active_games[win.address] = nil
	sync_game_mode()
end

hl.on("window.open", function(win)
	local win_class = (win.class or "")

	if (win_class:match("^DBeaver") or win_class:match("^SWT") or win_class == "jetbrains-rider") and win.floating then
		local cx = win.at.x + win.size.x / 2
		local cy = win.at.y + win.size.y / 2
		hl.dispatch(hl.dsp.cursor.move({ x = cx, y = cy }))
	elseif win.class == "jetbrains-toolbox" then
		hl.timer(function()
			hl.dispatch(hl.dsp.window.center({ window = win }))
		end, { timeout = 100, type = "oneshot" })
	elseif is_game_window(win) then
		register_game_window(win)
	else
		hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = win }))
	end
end)

hl.on("window.fullscreen", function(win)
	if is_game_window(win) and win.address and not active_games[win.address] then
		register_game_window(win)
	end
end)

hl.on("window.close", unregister_game_window)
hl.on("window.destroy", unregister_game_window)

-- Keep global game mode in sync if config is reloaded while a game is already open
local ok, open_windows = pcall(hl.get_windows)
if ok and type(open_windows) == "table" then
	for _, win in ipairs(open_windows) do
		if is_game_window(win) and win.address then
			active_games[win.address] = true
		end
	end
	sync_game_mode()
end

hl.window_rule({
	name = "ab-downloadmanager-add-float",
	match = { class = "com-abdownloadmanager-desktop-AppKt" },
	float = true,
})

hl.window_rule({
	name = "vesktop-w8",
	match = { class = "vesktop" },
	workspace = 8,
})

hl.window_rule({
	name = "zen-w4",
	match = { class = "app.zen_browser.zen" },
	workspace = 4,
})

hl.window_rule({
	name = "albert",
	match = { class = "albert", float = true },
	pin = true,
	stay_focused = true,
	focus_on_activate = true,
	border_size = 0,
	no_shadow = true,
})

hl.layer_rule({
	name = "fix-blur",
	match = { namespace = ".*" },
	ignore_alpha = 0.01,
})

hl.layer_rule({
	name = "blur",
	match = { namespace = "(quickshell.*|launcher)" },
	blur = true,
})

hl.layer_rule({
	name = "grim-blur",
	match = { namespace = "selection" },
	blur = false,
})

hl.window_rule({
	match = { class = "(app.zen_browser.zen|com.stremio.Stremio)", fullscreen = 2 },
	idle_inhibit = "fullscreen",
})

hl.window_rule({
	name = "game-performance-rules",
	match = { tag = "game" },
	immediate = true,
	opaque = true,
	opacity = "1.0 override 1.0 override",
	no_blur = true,
	no_shadow = true,
	no_anim = true,
	rounding = 0,
})

hl.window_rule({
	name = "game-fullscreen-rules",
	match = { tag = "game", fullscreen = true },
	confine_pointer = true,
	idle_inhibit = "fullscreen",
})

hl.window_rule({
	name = "masterduel",
	match = { class = "steam_app_1449850", title = "masterduel" },
	render_unfocused = true,
})
