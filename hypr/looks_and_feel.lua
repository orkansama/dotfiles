local constants = require("constants")
local cattpuccin_mocha = require("colors.catppuccin_mocha")

hl.config({
	general = {
        layout = "master",
		gaps_in = 0,
		gaps_out = constants.gaps_out,
		border_size = constants.border_size,
		col = {
			active_border = { colors = { cattpuccin_mocha.blue }, angle = 10 },
		},
		resize_on_border = true,
	},

	decoration = {
		rounding = 5,
		rounding_power = 10,
		-- active_opacity = 1.0,
		-- inactive_opacity = 1.0,
	},

	animations = {
		enabled = false,
	},
})
