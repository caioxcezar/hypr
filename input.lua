---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		accel_profile = "flat",

		-- sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

-- per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
local rk84_en = {
	kb_layout = "us",
	kb_variant = "intl",
	kb_model = "pc105",
	kb_options = "cedilla:cedilla",
}
local rk84_br = {
	kb_layout = "br",
}
local kanvas_pro = {
	transform = 0,
	output = "HDMI-A-1",
	left_handed = true,
}

hl.device(Merge({ name = "compx-2.4g-wireless-receiver" }, rk84_br))
hl.device(Merge({ name = "sino-wealth-rk-bluetooth-keyboard-1" }, rk84_br))
hl.device(Merge({ name = "sino-wealth-rk-bluetooth-keyboard" }, rk84_br))
-- hl.device(Merge({ name = "compx-2.4g-wireless-receiver" }, rk84_en))
-- hl.device(Merge({ name = "sino-wealth-rk-bluetooth-keyboar" }, rk84_en))

hl.device(Merge({ name = "huion-huion-monitor-stylus" }, kanvas_pro))
hl.device(Merge({ name = "huion-huion-monitor" }, kanvas_pro))
hl.device(Merge({ name = "huion-huion-monitor-pen" }, kanvas_pro))

hl.device({
	name = "logi-k250",
	kb_layout = "br",
	numlock_by_default = true,
})
hl.device({
	name = "at-translated-set-2-keyboard",
	kb_layout = "br",
	numlock_by_default = true,
})
