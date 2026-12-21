local constants = require("constants")

local xiaomi = {
	output = "DP-1",
	mode = "3440x1440@144.0",
    reserved_area = { left = 440, right = 440 }
}

hl.bind("SUPER + u", function()
	if xiaomi.reserved_area.left == 0 then
		xiaomi.reserved_area = { left = 440, right = 440 }
	else
		xiaomi.reserved_area = { left = 0, right = 0 }
	end
    hl.monitor(xiaomi)
end)

hl.monitor(xiaomi)
