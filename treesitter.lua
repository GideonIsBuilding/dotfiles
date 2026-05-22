local home = os.getenv("HOME")
local treesitter_path = home .. "/.local/share/nvim/plugged/nvim-treesitter"

vim.opt.runtimepath:prepend(treesitter_path)

local ok, configs = pcall(require, "nvim-treesitter.config")
if not ok then
    vim.notify("nvim-treesitter not found: " .. configs)
    return
end

configs.setup {
    ensure_installed = "all",
    highlight = { enable = true },
    incremental_selection = { enable = true },
    textobjects = { enable = true },
}
