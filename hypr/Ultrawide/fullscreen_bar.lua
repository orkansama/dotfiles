local constants = require("constants")

local function syncBar()
	local ws = hl.get_active_workspace()
	local hide = ws ~= nil and ws.has_fullscreen == true

	if hide then
		hl.exec_cmd("noctalia msg bar-hide")
        hl.config({
            general = {
                border_size = 0,
                gaps_out = 5,
            }
        })
	else
		hl.exec_cmd("noctalia msg bar-show")
        hl.config({
            general = {
                border_size = constants.border_size,
                gaps_out = constants.gaps_out,
            }
        })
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
