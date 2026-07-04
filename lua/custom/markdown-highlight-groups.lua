local M = {}

function M.render_markdown_highlight_groups()
    vim.api.nvim_set_hl(0, "RenderMarkdownChecked", {
        fg = "#81A1C1",
    })
    vim.api.nvim_set_hl(0, "RenderMarkdownEmergency", {
        fg = "#BF616A",
    })
    vim.api.nvim_set_hl(0, "RenderMarkdownCurrent", {
        fg = "#88C0D0",
    })
    vim.api.nvim_set_hl(0, "RenderMarkdownDropped", {
        fg = "#8FBCBB",
    })
end

return M
