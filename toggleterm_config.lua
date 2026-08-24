require("toggleterm").setup({
  size = 15,
  open_mapping = [[<c-\>]],
  direction = 'horizontal',
  close_on_exit = true,
  shell = vim.o.shell,
})

local Terminal = require('toggleterm.terminal').Terminal
local k9s = Terminal:new({
  cmd = "k9s",
  direction = "float",
  float_opts = {
    border = "double",
  },
  -- function to run on opening the terminal
  on_open = function(term)
    vim.cmd("startinsert!")
    -- Prevent <Esc> from exiting terminal mode immediately inside k9s,
    -- as k9s uses <Esc> to go back/close views.
    vim.api.nvim_buf_set_keymap(term.bufnr, "t", "<Esc>", "<Esc>", {noremap = true, silent = true})
  end,
})

function _K9S_TOGGLE()
  k9s:toggle()
end

vim.api.nvim_set_keymap("n", "<leader>k", "<cmd>lua _K9S_TOGGLE()<CR>", {noremap = true, silent = true, desc = "Toggle K9s"})
