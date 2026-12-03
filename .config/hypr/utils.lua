local os = require("os")

local log_file = "/tmp/hyprland.log"

local function print(s)
	hl.exec_cmd(s)
end

function hl_print(s)
	print("echo " .. "[" .. os.date("%Y-%m-%d %H:%M:%S") .. "]: " .. s .. " >> " .. log_file)
end

function hl_print_table(t, depth)
	depth = depth or 0

	for k, v in pairs(t) do
		print(string.rep("\t", depth) .. tostring(k) .. " = " .. tostring(v))

		if type(v) == "table" then
			hl_print_table(v, depth + 1)
		end
	end
end

function set_cursor_size(size)
	hl.env("XCURSOR_SIZE", size)
	hl.env("HYPRCURSOR_SIZE", size)
	hl.exec_cmd("hyprctl setcursor \\\"\\\" " .. size)
	hl_print("hyprctl setcursor \\\"\\\" " .. size)
end
