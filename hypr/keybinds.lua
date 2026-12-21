local constants = require("constants")

local terminal = "kitty"
local fileManager = "kitty yazi"
local browser = "firefox"
local applicationSwitcher = "rofi -show drun"

local clipboardMode = "clipboard:~/.config/hypr/scripts/cliphist-rofi-img"
local emojiMode = "emoji:'rofimoji -a copy --clipboarder wl-copy'"
local kamojiMode = "emoji:'rofimoji --files kaomoji -a copy --clipboarder wl-copy'"

local clipboardHistory = "rofi -modi "
	.. clipboardMode
	.. ","
	.. emojiMode
	.. ","
	.. kamojiMode
	.. " -show clipboard -show-icons"

hl.bind(constants.main_mod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(constants.main_mod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(constants.main_mod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(constants.main_mod .. " + Space", hl.dsp.exec_cmd(applicationSwitcher))
hl.bind(constants.main_mod .. " + v", hl.dsp.exec_cmd(clipboardHistory))
hl.bind(constants.main_mod .. " + SHIFT + s", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(constants.main_mod .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
hl.bind(constants.main_mod .. " + P", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))

hl.bind(constants.main_mod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(constants.main_mod .. " + M", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(constants.main_mod .. " + Q", hl.dsp.window.close())

hl.bind(constants.main_mod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(constants.main_mod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(constants.main_mod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(constants.main_mod .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(constants.main_mod .. " + SHIFT + h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(constants.main_mod .. " + SHIFT + l", hl.dsp.window.swap({ direction = "right" }))
hl.bind(constants.main_mod .. " + SHIFT + k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(constants.main_mod .. " + SHIFT + j", hl.dsp.window.swap({ direction = "down" }))

hl.bind("ALT + SHIFT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized" }))
end)

hl.bind("ALT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next({ next = false }))
	hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized" }))
end)

for i = 1, 10 do
	local key = i % 10
	hl.bind(constants.main_mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(constants.main_mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- -- Example special workspace (scratchpad)
-- hl.bind(constants.main_mod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(constants.main_mod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(constants.main_mod .. " + CTRL + l", function()
	local active_ws = hl.get_active_workspace()
	local last_ws = 3

	if active_ws.id ~= last_ws then
		hl.dispatch(hl.dsp.focus({ workspace = "e+1" }))
	end
end)

hl.bind(constants.main_mod .. " + CTRL + h", function()
	local active_ws = hl.get_active_workspace()
	local last_ws = 1

	if active_ws.id ~= last_ws then
		hl.dispatch(hl.dsp.focus({ workspace = "e-1" }))
	end
end)

-- Move/resize windows with constants.main_mod + LMB/RMB and dragging
hl.bind(constants.main_mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(constants.main_mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
