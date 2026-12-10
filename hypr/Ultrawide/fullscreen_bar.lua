local function syncBar()
	local ws = hl.get_active_workspace()
	local hide = ws ~= nil and ws.has_fullscreen == true

	if hide then
		hl.exec_cmd("noctalia msg bar-hide")
	else
		hl.exec_cmd("noctalia msg bar-show")
	end
end

local events = {
	"window.fullscreen",
	"window.destroy",
	"workspace.active",
}

for _, event in ipairs(events) do
	hl.on(event, syncBar)
end

hl.on("window.active", function()
	hl.timer(syncBar, { timeout = 50, type = "oneshot" })
end)
