require("toggleterm").setup({
  size = 15,
  open_mapping = [[<c-\>]],
  direction = 'horizontal',
  close_on_exit = true,
  shell = vim.o.shell,
})
