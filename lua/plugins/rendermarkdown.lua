return {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-mini/mini.nvim', -- if you use the mini.nvim suite
    },
    opts = {
        render_modes = true,

        bullet = {
            enabled = true,
            render_modes = false,
            icons = { "●", "○", "◆", "◇" },
            ordered_icons = function(ctx)
                local value = vim.trim(ctx.value)
                local index = tonumber(value:sub(1, #value - 1))
                return ("%d."):format(index > 1 and index or ctx.index)
            end,
            left_pad = 0,
            right_pad = 0,
            highlight = "RenderMarkdownBullet",
            scope_highlight = {},
            scope_priority = nil,
        },
        checkbox = {
            enabled = true,
            render_modes = true,
            bullet = false,
            left_pad = 0,
            right_pad = 1,
            unchecked = {
                icon = '󰄱',
                highlight = 'RenderMarkdownUnchecked',
                scope_highlight = nil,
            },
            checked = {
                icon = '',
                highlight = 'RenderMarkdownChecked',
                scope_highlight = nil,
            },
            custom = {
                current = { 
                    raw = '[>]', 
                    rendered = '󰥔', 
                    highlight = 'RenderMarkdownTodo', 
                    scope_highlight = nil
                },
                emergency = { 
                    raw = '[!]', 
                    rendered = '󰀨', 
                    highlight = 'RenderMarkdownTodo', 
                    scope_highlight = nil
                },
                dropped = { 
                    raw = '[~]', 
                    rendered = '', 
                    highlight = 'RenderMarkdownTodo', 
                    scope_highlight = nil
                },
            },
            scope_priority = nil,
        },
},
    config = function(_, opts)
        require("render-markdown").setup(opts)

        vim.api.nvim_set_hl(0, "RenderMarkdownUnchecked", {
            fg = "#B48EAD",
        })

        vim.api.nvim_set_hl(0, "RenderMarkdownChecked", {
            fg = "#A3BE8C",
        })
    end,
}

