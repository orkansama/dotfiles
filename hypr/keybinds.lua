local mainMod = "SUPER"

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

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(applicationSwitcher))
hl.bind(mainMod .. " + v", hl.dsp.exec_cmd(clipboardHistory))
hl.bind(mainMod .. " + SHIFT + s", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen("maximized"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.swap({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.layout("togglesplit"))

hl.bind("ALT + SHIFT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.fullscreen("maximized"))
end)

hl.bind("ALT + TAB", function()
	hl.dispatch(hl.dsp.window.cycle_next({ next = false }))
	hl.dispatch(hl.dsp.window.fullscreen("maximized"))
end)

hl.bind(
	mainMod .. " + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)

for i = 1, 10 do
	local key = i % 10
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- -- Example special workspace (scratchpad)
-- hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + CTRL + l", function()
	local active_ws = hl.get_active_workspace()
	local last_ws = 3

	if active_ws.id ~= last_ws then
		hl.dispatch(hl.dsp.focus({ workspace = "e+1" }))
	end
end)

hl.bind(mainMod .. " + CTRL + h", function()
	local active_ws = hl.get_active_workspace()
	local last_ws = 1

	if active_ws.id ~= last_ws then
		hl.dispatch(hl.dsp.focus({ workspace = "e-1" }))
	end
end)

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
