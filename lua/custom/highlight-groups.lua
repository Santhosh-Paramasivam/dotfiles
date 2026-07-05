local M = {}

function M.set_highlight_groups()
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
