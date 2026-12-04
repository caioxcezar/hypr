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
	elseif string.find(win.class, "steam_app") or string.find(win.class, "steam_proton") or win.content == "game" then
		hl.dispatch(hl.dsp.window.tag({ tag = "+game", window = win }))
	else
		hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = win }))
	end
end)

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
	match = { tag = "game", fullscreen = true },
	confine_pointer = true,
	idle_inhibit = "fullscreen",
})

hl.window_rule({
	name = "masterduel",
	match = { class = "steam_app_1449850", title = "masterduel" },
	render_unfocused = true,
})

-- Fix some dragging issues with XWayland
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})
