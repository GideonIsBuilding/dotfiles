-- disable netrw at the very start of your config
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local has_tree, nvim_tree = pcall(require, "nvim-tree")
if has_tree then
  nvim_tree.setup({
    sort = {
      sorter = "case_sensitive",
    },
    view = {
      width = 30,
    },
    renderer = {
      group_empty = true,
    },
    filters = {
      dotfiles = false, -- show dotfiles by default in dotfiles directory
    },
  })
end
