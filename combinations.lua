local keymap = vim.api.nvim_set_keymap
local default_opts = {noremap = true, silent = true}

-- cmd+s: save file
keymap("n", "<Char-0xAA>", "<cmd>write<cr>", default_opts)
-- cmd+e: scroll down
keymap("n", "<Char-0xAB>", "<C-e>", default_opts)
-- cmd+y: scroll up
keymap("n", "<Char-0xAC>", "<C-y>", default_opts)
-- cmd+h: prev tab
keymap("n", "<Char-0xAD>", "<cmd>BufferPrevious<cr>", default_opts)
-- cmd+l: next tab
keymap("n", "<Char-0xAE>", "<cmd>BufferNext<cr>", default_opts)
-- cmd+w: close current tab
keymap("n", "<Char-0xAF>", "<cmd>BufferClose<cr>", default_opts)
-- cmd+t: toggle file tree to current file
keymap("n", "<Char-0xA1>", "<cmd>NvimTreeFindFile<cr>", default_opts)
-- cmd+[: open trouble
keymap("n", "<Char-0xA2>", "<cmd>Trouble diagnostics toggle<cr>", default_opts)
-- cmd+]: close trouble
keymap("n", "<Char-0xA3>", "<cmd>TroubleClose<cr>", default_opts)
