return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	opts = {
		flavour = "macchiato",
		transparent_background = true,
		custom_highlights = function(colors)
			return {
                ["RenderMarkdownEmergency"] = { fg = colors.red },
                ["RenderMarkdownCurrent"] = { fg = colors.mauve },
                ["RenderMarkdownDropped"] = { fg = colors.teal },
			}
		end,
		auto_integrations = true,
	},
}
