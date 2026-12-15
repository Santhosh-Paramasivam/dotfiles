return {
    'MeanderingProgrammer/render-markdown.nvim',
    dependencies = {
        'nvim-treesitter/nvim-treesitter',
        'nvim-mini/mini.nvim', -- if you use the mini.nvim suite
    },
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },
    -- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },

    ---@module 'render-markdown'
---@diagnostic disable-next-line: undefined-doc-name
    ---@type render.md.UserConfig
    -- completions = {
    --     lsp = {
    --         enabled = true,
    --     },
    -- },
    opts = {
        -- anti_conceal = { enabled = false },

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

        heading = { enabled = false },

        checkbox = {
            enabled = true,
            render_modes = false,
            bullet = true,
            left_pad = 0,
            right_pad = 1,
            unchecked = {
                -- icon = '☐',
                icon = '[ ]',
                highlight = 'RenderMarkdownUnchecked',
                scope_highlight = nil,
            },
            checked = {
                -- icon = '',
                icon = '[x]',
                highlight = 'RenderMarkdownChecked',
                scope_highlight = nil,
            },
            custom = {
                current = { 
                    raw = '[>]', 
                    rendered = '[>]', 
                    highlight = 'RenderMarkdownCurrent', 
                    scope_highlight = nil
                },
                emergency = { 
                    raw = '[!]', 
                    rendered = '[!]', 
                    highlight = 'RenderMarkdownEmergency', 
                    scope_highlight = nil
                },
                dropped = { 
                    raw = '[~]', 
                    rendered = '[~]', 
                    highlight = 'RenderMarkdownDropped', 
                    scope_highlight = nil
                },
            },
            scope_priority = nil,
        },
},
}

