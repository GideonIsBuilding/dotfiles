# ⚡ Dotfiles: WezTerm + Neovim Setup

A modern, fast, and unified development environment for **Neovim** and **WezTerm** tuned for Go development, smart terminal pane navigation, aesthetic dark design (`Kanagawa`), and fluid completion/LSP workflows.

---

## 🎨 Highlights & Features

- **Unified Aesthetics**: Synchronized `Kanagawa Dragon` colorscheme between WezTerm and Neovim with full 24-bit true color support (`termguicolors`).
- **Seamless Split Navigation**: Unified `Ctrl+h/j/k/l` directional pane navigation that switches seamlessly between WezTerm panes and Neovim split windows.
- **Go LSP & Completion**: Pre-configured `gopls` with `nvim-cmp` autocomplete capabilities (`vsnip`, `lsp`, `signature-help`, `buffer`, `path`).
- **Auto-Bootstrapping**: Automatic installer for `vim-plug`—clone and open Neovim to set up dependencies automatically.
- **Enhanced UI**: Custom statusline (`lualine`), tabline (`barbar.nvim`), file tree (`nvim-tree.lua`), and diagnostic view (`trouble.nvim`).

---

## 📂 Structure

```text
dotfiles/
├── init.lua             # Main Neovim entry point & plugin declarations
├── common.lua           # Core options, indenting, mouse, and leader key (<Space>)
├── theme.lua            # Kanagawa colorscheme configuration
├── lsp.lua              # LSP configuration (gopls) and LspAttach autocommand
├── cmp_config.lua       # nvim-cmp autocomplete engine & snippet settings
├── combinations.lua     # Keymaps & smart-splits navigation bindings
├── vimtree.lua          # nvim-tree explorer configuration
├── barbar.lua           # barbar.nvim buffer bar options
├── lua_line.lua         # lualine status bar options
├── telescope_config.lua # fzf-lua keybindings (files & live grep)
├── toggleterm_config.lua# Integrated floating/horizontal terminal
└── treesitter.lua       # Treesitter syntax highlighting config
```

*Note: `~/.config/nvim` symlinks to this `dotfiles` directory, and `~/.config/wezterm/wezterm.lua` configures WezTerm.*

---

## ⌨️ Keybindings Reference

**Leader Key**: `<Space>`

### 🧭 Navigation & Pane Management (WezTerm ↔ Neovim)

| Shortcut | Scope | Action |
|---|---|---|
| `Ctrl+h` | WezTerm / Neovim | Focus left pane / window |
| `Ctrl+j` | WezTerm / Neovim | Focus down pane / window |
| `Ctrl+k` | WezTerm / Neovim | Focus up pane / window |
| `Ctrl+l` | WezTerm / Neovim | Focus right pane / window |
| `Ctrl+Shift+\|` | WezTerm | Split terminal pane horizontally |
| `Ctrl+Shift+-` | WezTerm | Split terminal pane vertically |

---

### 📁 File Tree & Buffer Tabs

| Shortcut | Scope | Action |
|---|---|---|
| `<Space>e` | Normal | Toggle file explorer tree (`nvim-tree`) |
| `<Space>tf` | Normal | Find current active file in tree |
| `[b` | Normal | Switch to previous buffer tab |
| `]b` | Normal | Switch to next buffer tab |
| `<Space>bd` | Normal | Close current buffer tab |

---

### 🔍 Search & Fuzzy Finder (`fzf-lua`)

| Shortcut | Scope | Action |
|---|---|---|
| `<Space>f` | Normal | Search files by name |
| `<Space>g` | Normal | Live grep text in project |

---

### 💡 LSP & Diagnostics

| Shortcut | Scope | Action |
|---|---|---|
| `K` | Normal (LSP) | Hover documentation |
| `gd` | Normal (LSP) | Go to definition |
| `gr` | Normal (LSP) | Show references |
| `<Space>rn` | Normal (LSP) | Rename symbol |
| `<Space>f` | Normal (LSP) | Format buffer |
| `<Space>e` | Normal (LSP) | Open diagnostic float window |
| `[d` / `]d` | Normal (LSP) | Jump to previous / next diagnostic |
| `<Space>xx` | Normal | Toggle `Trouble` diagnostics panel |

---

### ⚙️ Auto-Completion (`nvim-cmp`)

| Shortcut | Mode | Action |
|---|---|---|
| `<Tab>` | Insert / Select | Next completion item / snippet field |
| `<S-Tab>` | Insert / Select | Previous completion item / snippet field |
| `<CR>` | Insert | Confirm selected completion item |
| `<C-Space>` | Insert | Trigger completion popup manually |
| `<C-e>` | Insert | Abort / cancel completion popup |
| `<C-f>` / `<C-b>` | Insert | Scroll completion documentation down / up |

---

### 💻 Integrated Terminal (`toggleterm`)

| Shortcut | Scope | Action |
|---|---|---|
| `Ctrl+\` | Normal / Terminal | Toggle integrated terminal panel |

---

### 🖥️ macOS & Linux Terminal Compatibility Bindings

For quick navigation and operations, standard modifier keybinds are configured using Hex characters (for macOS GUI terminals) and standard modifier codes (for Linux/Universal terminals):

| Action | macOS Shortcut (Hex Map) | Linux/Universal Shortcut | Neovim Keymap |
|---|---|---|---|
| Save file (`:write`) | `Cmd + S` (`<Char-0xAA>`) | `Ctrl + S` | `<C-s>` / `<Char-0xAA>` |
| Scroll Down | `Cmd + E` (`<Char-0xAB>`) | `Alt + E` | `<M-e>` / `<Char-0xAB>` |
| Scroll Up | `Cmd + Y` (`<Char-0xAC>`) | `Alt + Y` | `<M-y>` / `<Char-0xAC>` |
| Previous buffer tab | `Cmd + H` (`<Char-0xAD>`) | `Alt + H` | `<M-h>` / `<Char-0xAD>` |
| Next buffer tab | `Cmd + L` (`<Char-0xAE>`) | `Alt + L` | `<M-l>` / `<Char-0xAE>` |
| Close current buffer tab | `Cmd + W` (`<Char-0xAF>`) | `Alt + W` | `<M-w>` / `<Char-0xAF>` |
| Find active file in tree | `Cmd + T` (`<Char-0xA1>`) | `Alt + T` | `<M-t>` / `<Char-0xA1>` |
| Toggle diagnostics panel | `Cmd + [` / `Cmd + ]` (`<Char-0xA2>`/`0xA3`) | `Alt + [` / `Alt + ]` | `<M-[>` / `<M-]>` or `<Char-0xA2>` / `0xA3` |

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
   Open Neovim and run `:PlugInstall`. `vim-plug` will automatically bootstrap if not present.
