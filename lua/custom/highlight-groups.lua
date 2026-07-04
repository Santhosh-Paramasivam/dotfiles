local M = {}

function M.set_highlight_groups()
    vim.api.nvim_set_hl(0, "@markup.heading.1.markdown", {
        fg = "#B48EAD",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", {
        fg = "#A3BE8C",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", {
        fg = "#EBCB8B",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.heading.4.markdown", {
        fg = "#D08770",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.heading.5.markdown", {
        fg = "#BF616A",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.heading.6.markdown", {
        fg = "#5E81AC",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.strong", {
        fg = "#81A1C1",
        bold = true,
    })

    vim.api.nvim_set_hl(0, "@markup.italic", {
        fg = "#81A1C1",
        italic = true
    })
end

return M
