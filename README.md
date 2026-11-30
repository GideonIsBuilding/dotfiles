# ⚡ Dotfiles: WezTerm + Neovim Setup

A modern, fast, and unified development environment for **Neovim** and **WezTerm** tuned for Go development, smart terminal pane navigation, aesthetic dark design (`Kanagawa`), and fluid completion/LSP workflows.

---

## 🎨 Highlights & Features

- **Unified Aesthetics**: Synchronized `Kanagawa Dragon` colorscheme between WezTerm and Neovim with full 24-bit true color support (`termguicolors`).
- **Seamless Split Navigation**: Unified `Ctrl+h/j/k/l` directional pane navigation that switches seamlessly between WezTerm panes and Neovim split windows.
- **Multi-language LSP & Completion**: Pre-configured LSP servers (Go, Rust, Python, C/C++, YAML, JSON, Markdown) managed by Mason, with auto-completion capabilities and schema validation.
- **Kubernetes Integration**: Single-shortcut `<Space>k` to toggle K9s in a floating terminal window, alongside pre-configured YAML autocompletion and Kubernetes skeletons via `friendly-snippets`.
- **Auto-Bootstrapping**: Automatic installer for `vim-plug`—clone and open Neovim to set up dependencies automatically.
- **Enhanced UI**: Custom statusline (`lualine`), tabline (`barbar.nvim`), file tree (`nvim-tree.lua`), and diagnostic view (`trouble.nvim`).

---

## 📂 Structure

```text
dotfiles/
├── init.lua             # Main Neovim entry point & plugin declarations
├── common.lua           # Core options, indenting, mouse, and leader key (<Space>)
├── theme.lua            # Kanagawa colorscheme configuration
├── lsp.lua              # Native LSP configurations and Mason integrations
├── cmp_config.lua       # nvim-cmp autocomplete engine & snippet settings
├── combinations.lua     # Keymaps & smart-splits navigation bindings
├── vimtree.lua          # nvim-tree explorer configuration
├── barbar.lua           # barbar.nvim buffer bar options
├── lua_line.lua         # lualine status bar options
├── telescope_config.lua # fzf-lua keybindings (files & live grep)
├── toggleterm_config.lua# Integrated floating/horizontal terminal & K9s toggle
├── treesitter.lua       # Treesitter syntax highlighting config
└── wezterm.lua          # WezTerm terminal, tab, and keybinding configuration
```

*Note: `~/.config/nvim` symlinks to this `dotfiles` directory, and `~/.config/wezterm/wezterm.lua` configures WezTerm.*

---

## 🔌 Plugin Management (vim-plug)

Plugins are managed using [vim-plug](https://github.com/junegunn/vim-plug) and declared inside [init.lua](file:///Users/galosikhena/.config/nvim/init.lua). 

To manage your plugins, open Neovim and run the following commands:

| Command | Action |
|---|---|
| `:PlugInstall` | Installs all declared plugins in your configuration |
| `:PlugUpdate` | Updates all currently installed plugins |
| `:PlugClean` | Uninstalls any plugins that were removed from [init.lua](file:///Users/galosikhena/.config/nvim/init.lua) |
| `:PlugStatus` | Shows the status of your plugins |

---

## 🛠️ Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone https://github.com/GideonIsBuilding/dotfiles.git ~/dotfiles
   ```

2. **Symlink configuration directories**:
   ```bash
   ln -s ~/dotfiles ~/.config/nvim
   mkdir -p ~/.config/wezterm
   cp ~/.config/wezterm/wezterm.lua ~/.config/wezterm/wezterm.lua.bak 2>/dev/null
   ln -sf ~/dotfiles/wezterm.lua ~/.config/wezterm/wezterm.lua
   ```

3. **Install Plugins**:
   Open Neovim and run `:PlugInstall`. `vim-plug` will automatically bootstrap if it is not present on your system.
