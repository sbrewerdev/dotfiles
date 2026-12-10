if vim.g.vscode then
    require("core.options")
    require("core.keymaps")
    return
end

vim.opt.messagesopt:append("maxheight:50")

require("vim._core.ui2").enable({
    enable = true,
    msg = {
        targets = "cmd",
        pager = { height = 0.5 },
        dialog = { height = 0.5 },
        msg = { height = 0.5 },
    }
})

require("core")
require("plugins")
require("current-theme")

-- vim.api.nvim_create_autocmd('FileType', {
--   pattern = { '<filetype>' },
--   callback = function() vim.treesitter.start() end,
-- })
