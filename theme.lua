local ok, _ = pcall(vim.cmd.colorscheme, "kanagawa-dragon")
if not ok then
  pcall(vim.cmd.colorscheme, "default")
end
