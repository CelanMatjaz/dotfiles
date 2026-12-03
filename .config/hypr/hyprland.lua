require("utils")
require("hyprland_monitors")

local menu = "wofi --show=drun"
local fileManager = "dolphin"
local terminal = "ghostty"

local default_cursor_size = "24"

hl.on("hyprland.start", function()
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("hyprlock")
	hl.exec_cmd("waybar")
	hl.exec_cmd("fcitx5")
	hl.exec_cmd("wl-paste -w")
	hl.exec_cmd("~/scripts/backlight/set_screen_brightness.sh 20")
	hl.exec_cmd("systemctl user start hyprpolkitagent")
	hl.exec_cmd("copyq start-server")
	hl.exec_cmd("fnott")
	hl.exec_cmd("wl-paste -w")
	hl.exec_cmd("~/scripts/backlight/set_screen_brightness.sh 20")
	hl.exec_cmd("udiskie tray")
	hl.exec_cmd("dbus-update-activation-environment systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

hl.env("XCURSOR_SIZE", default_cursor_size)
hl.env("HYPRCURSOR_SIZE", default_cursor_size)

hl.env(" XDG_SESSION_TYPE", "wayland")
hl.env("AMD_GPU_DEVICE_ORDER", "PCI_BUS_ID")
hl.env("RADV_DEFAULT_DEVICE_INDEX", "0")
hl.env("GPU_OVERRIDE", "0")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")

hl.config({
	debug = {
		disable_logs = false
	},

	general = {
		gaps_in          = 0,
		gaps_out         = 0,
		border_size      = 1,
		col              = {
			active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = false,
		allow_tearing    = false,
		layout           = "dwindle",
	},

	decoration = {
		rounding         = 0,
		rounding_power   = 2,
		active_opacity   = 1.0,
		inactive_opacity = 1.0,
		shadow           = {
			enabled = false,
		},
		blur             = {
			enabled = false,
		},
	},

	animations = {
		enabled = false,
	},
})

hl.config({
	dwindle = {
		preserve_split = true,
	},
})

hl.config({
	master = {
		new_status = "master",
	},
})

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
	},
})

hl.config({
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo   = true,
	},
})

hl.config({
	input = {
		kb_layout = "si",
		kb_variant = "",
		kb_model = "",
		kb_options = "caps:escape",
		kb_rules = "",
		follow_mouse = 1,

		sensitivity = 0.3,
		accel_profile = "flat",

		touchpad = {
			natural_scroll = false
		},

		numlock_by_default = true
	},
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace"
})

mainMod = "SUPER"

hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("pavucontrol"))

hl.bind(mainMod .. " + Print",
	hl.dsp.exec_cmd(
		'(FILENAME=$(date +"%Y-%m-%d_%H%M%S")_hyprshot.png; hyprshot -m region -z -f $FILENAME -o ~/screenshots && swappy -f ~/screenshots/$FILENAME)'))

local timer_started = false
hl.bind(mainMod .. "  + SHIFT + Y", function()
	if timer_started then
		hl_print("timer started ")
	else
		hl_print("timer not started ")
	end
	if (timer_started) then
		return
	end

	timer_started = true
	local monitor = hl.get_active_monitor()

	local big_cursor_size = "50"
	if (monitor ~= nil and monitor.height ~= nil) then
		big_cursor_size = "" .. monitor.height * 0.1
	end

	set_cursor_size(big_cursor_size)

	hl.timer(function()
		set_cursor_size(default_cursor_size)

		timer_started = false

		hl_print("timer stopped")
	end, { timeout = 3000, type = "oneshot" })
end)

local monitors = hl.get_monitors()
for _, monitor in ipairs(monitors) do
	hl_print(monitor.height)
end

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name           = "suppress-maximize-events",
	match          = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	name     = "fix-xwayland-drags",
	match    = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},

	no_focus = true,
})

hl.window_rule({
	name  = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move  = "20 monitor_h-120",
	float = true,
})

local default_sized_window_classes = {
	"org.pulseaudio.pavucontrol",
	"steam",
}

for _, value in ipairs(default_sized_window_classes) do
	hl.window_rule({
		match = { class = value },
		size  = { 800, 800 },
		float = true,
	})
end

local function notify(str)
	hl.notification.create({ text = str, timeout = 4000, icon = "info", font_size = 20 })
end

hl.bind("ALT + F12", function()
	local window = hl.get_active_window()
	if (window == nil) then
		return
	end

	if window.title == "Marvel Rivals  " then
		hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", window = window, action = "set" }))
		hl.dispatch(hl.dsp.cursor.move({
			x = window.monitor.width * 0.911,
			y = window.monitor.height * 0.5,
		}))

		hl.exec_cmd("ydotool click 0xC0")

		local x = math.floor(3840 * 0.92)
		local y = math.floor(2160 * 0.5)

		hl.exec_cmd(string.format(
			"ydotool mousemove absolute -x %d -y %d",
			x, y
		))

		hl.exec_cmd("ydotool click 0xC0")
	else
		notify("Wrong window: " .. window.title)
	end
end)

require "hyprland_custom"
