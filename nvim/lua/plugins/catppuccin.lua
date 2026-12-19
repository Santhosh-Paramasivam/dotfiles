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
				["RenderMarkdownBullet"] = { fg = colors.white },
				["RenderMarkdownCurrent"] = { fg = colors.mauve },
				["RenderMarkdownDropped"] = { fg = colors.teal },
				["@markup.heading.1.markdown"] = { bold = true, fg = colors.red },
				["@markup.heading.2.markdown"] = { bold = true, fg = colors.peach },
				["@markup.heading.3.markdown"] = { bold = true, fg = colors.yellow },
				["@markup.heading.4.markdown"] = { bold = true, fg = colors.green },
				["@markup.heading.5.markdown"] = { bold = true, fg = colors.sapphire },
				["@markup.heading.6.markdown"] = { bold = true, fg = colors.lavender },

                ["@lsp.type.variable"] = { fg = colors.lavender }
			}
		end,
		integrations = {
			bufferline = true,
		},
	},
}
