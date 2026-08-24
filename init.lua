local vim = vim
local home = os.getenv("HOME")
package.path = home .. "/.config/nvim/?.lua;" .. package.path

-- Auto-bootstrap vim-plug if not installed
local plug_path = vim.fn.stdpath('data') .. '/site/autoload/plug.vim'
if vim.fn.empty(vim.fn.glob(plug_path)) > 0 then
  vim.fn.system({'curl', '-fLo', plug_path, '--create-dirs', 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'})
  vim.cmd('autocmd VimEnter * PlugInstall --sync | source $MYVIMRC')
end

local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug('rebelot/kanagawa.nvim')
Plug('kyazdani42/nvim-tree.lua')
Plug('kyazdani42/nvim-web-devicons')
Plug('romgrk/barbar.nvim')
Plug('nvim-lualine/lualine.nvim')
Plug('nvim-treesitter/nvim-treesitter', {['do'] = ':TSUpdate'})
Plug('neovim/nvim-lspconfig')
Plug('hrsh7th/cmp-buffer') 
Plug('hrsh7th/cmp-path')
Plug('hrsh7th/cmp-cmdline') 
Plug('hrsh7th/nvim-cmp')
Plug('hrsh7th/cmp-nvim-lsp') 
Plug('hrsh7th/cmp-nvim-lsp-signature-help')
Plug('hrsh7th/vim-vsnip')
Plug('rafamadriz/friendly-snippets')
Plug('nvim-lua/plenary.nvim')
Plug('nvim-telescope/telescope.nvim', { ['tag'] = '0.1.4' })
Plug('ibhagwan/fzf-lua', {['branch'] = 'main'})
Plug('akinsho/toggleterm.nvim')
Plug('folke/trouble.nvim')
Plug('mrjones2014/smart-splits.nvim')
Plug('williamboman/mason.nvim')
Plug('williamboman/mason-lspconfig.nvim')

vim.call('plug#end')

require"common"
dofile(home .. "/.config/nvim/theme.lua")
require"vimtree"
require"barbar"
require"lua_line"
require"treesitter"
require"lsp"
require"cmp_config"
require"combinations"
require"telescope_config"
require"toggleterm_config"
