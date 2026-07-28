local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Seamless WezTerm / Neovim pane navigation via smart-splits
local has_smart_splits, smart_splits = pcall(require, 'smart-splits')
if has_smart_splits then
  keymap('n', '<C-h>', smart_splits.move_cursor_left, opts)
  keymap('n', '<C-j>', smart_splits.move_cursor_down, opts)
  keymap('n', '<C-k>', smart_splits.move_cursor_up, opts)
  keymap('n', '<C-l>', smart_splits.move_cursor_right, opts)
else
  keymap('n', '<C-h>', '<C-w>h', opts)
  keymap('n', '<C-j>', '<C-w>j', opts)
  keymap('n', '<C-k>', '<C-w>k', opts)
  keymap('n', '<C-l>', '<C-w>l', opts)
end

-- File operations
keymap('n', '<leader>w', '<cmd>write<cr>', vim.tbl_extend('force', opts, { desc = 'Save file' }))
keymap('n', '<leader>e', '<cmd>NvimTreeToggle<cr>', { desc = 'Toggle file explorer' })
keymap('n', '<leader>tf', '<cmd>NvimTreeFindFile<cr>', { desc = 'Find file in tree' })

-- Buffer Navigation (Barbar)
keymap('n', '[b', '<cmd>BufferPrevious<cr>', opts)
keymap('n', ']b', '<cmd>BufferNext<cr>', opts)
keymap('n', '<leader>bd', '<cmd>BufferClose<cr>', opts)

-- Trouble Diagnostics
keymap('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = 'Toggle diagnostics' })

-- Hex character compatibility bindings for GUI/Mac terminals
keymap('n', '<Char-0xAA>', '<cmd>write<cr>', opts)
keymap('n', '<Char-0xAB>', '<C-e>', opts)
keymap('n', '<Char-0xAC>', '<C-y>', opts)
keymap('n', '<Char-0xAD>', '<cmd>BufferPrevious<cr>', opts)
keymap('n', '<Char-0xAE>', '<cmd>BufferNext<cr>', opts)
keymap('n', '<Char-0xAF>', '<cmd>BufferClose<cr>', opts)
keymap('n', '<Char-0xA1>', '<cmd>NvimTreeFindFile<cr>', opts)
keymap('n', '<Char-0xA2>', '<cmd>Trouble diagnostics toggle<cr>', opts)
keymap('n', '<Char-0xA3>', '<cmd>Trouble diagnostics toggle<cr>', opts)

-- Linux / Universal terminal compatibility bindings
keymap('n', '<C-s>', '<cmd>write<cr>', opts)
keymap('n', '<M-e>', '<C-e>', opts)
keymap('n', '<M-y>', '<C-y>', opts)
keymap('n', '<M-h>', '<cmd>BufferPrevious<cr>', opts)
keymap('n', '<M-l>', '<cmd>BufferNext<cr>', opts)
keymap('n', '<M-w>', '<cmd>BufferClose<cr>', opts)
keymap('n', '<M-t>', '<cmd>NvimTreeFindFile<cr>', opts)
keymap('n', '<M-[>', '<cmd>Trouble diagnostics toggle<cr>', opts)
keymap('n', '<M-]>', '<cmd>Trouble diagnostics toggle<cr>', opts)

