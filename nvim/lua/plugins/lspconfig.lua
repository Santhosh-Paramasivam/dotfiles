return {
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            -- ensure_installed = { "lua_ls" },
        },
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            {
                "neovim/nvim-lspconfig",
                config = function()
                    local capabilities = require('cmp_nvim_lsp').default_capabilities()

                    -- vim.lsp.enable("pylsp")

                    -- vim.lsp.config('pylsp', {
                    --     capabilities = capabilities
                    -- })
                    -- require('lspconfig').basedpyright.setup {
                    --       capabilities = capabilities,
                    --     }
                    vim.lsp.enable("lua_ls")
                    vim.lsp.config('ty', {
                        settings = {
                            ty = {
                                disableLanguageServices = false,
                                completions = {
                                    autoImport = false,
                                },
                                -- inlayHints = {
                                --     variableTypes = true,
                                -- },
                            },

                        },
                    })
                    -- vim.lsp.enable("p")
                    --                vim.lsp.config("basedpyright", { capabilities = capabilities})
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
                    vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
                    vim.keymap.set({ "n", "v" }, "<leader>cp", vim.lsp.completion.get, {})
                    vim.keymap.set({ "n", "v" }, "<leader>od", vim.diagnostic.open_float, {})
                end,
            },
        },
    },
    {
        "nvim-telescope/telescope-ui-select.nvim",
        config = function()
            -- This is your opts table
            require("telescope").setup({
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown({
                            -- even more opts
                        }),

                        -- pseudo code / specification for writing custom displays, like the one
                        -- for "codeactions"
                        -- specific_opts = {
                        --   [kind] = {
                        --     make_indexed = function(items) -> indexed_items, width,
                        --     make_displayer = function(widths) -> displayer
                        --     make_display = function(displayer) -> function(e)
                        --     make_ordinal = function(e) -> string
                        --   },
                        --   -- for example to disable the custom builtin "codeactions" display
                        --      do the following
                        --   codeactions = false,
                        -- }
                    },
                },
            })
            -- To get ui-select loaded and working with telescope, you need to call
            -- load_extension, somewhere after setup function:
            require("telescope").load_extension("ui-select")
        end,
    },
    {
        "mason-org/mason.nvim",
        opts = {},
    },
    {
        "nvimtools/none-ls.nvim",
        config = function()
            local null_ls = require("null-ls")

            null_ls.setup({
                sources = {
                    null_ls.builtins.formatting.stylua,
                    null_ls.builtins.formatting.prettier,
                    null_ls.builtins.diagnostics.eslint_d
                },
            })

            vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
        end,
    },
}
