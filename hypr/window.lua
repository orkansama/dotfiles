hl.window_rule({
	name = "apply-opacity-vscode",
	match = { class = "code" },
	opacity = "0.98",
})

hl.window_rule({
	name = "apply-opacity-kitty",
	match = { class = "kitty" },
	opacity = "0.98",
})

hl.window_rule({
	name = "no-border-on-single-window",
	match = {
        float = false,
        workspace = "w[tv1]"
    },
	border_size = 0,
})
