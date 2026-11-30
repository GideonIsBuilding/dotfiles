# Neovim & Vim Cheatsheet

A complete reference of the standard Vim editing commands and your custom keymaps for WezTerm, nvim-tree, fzf-lua, nvim-cmp, toggleterm, smart-splits, trouble, and barbar.

---

## 🧭 Navigation & Pane Management (WezTerm ↔ Neovim)

| Shortcut | Scope | Action |
|---|---|---|
| `Ctrl+h` | WezTerm / Neovim | Focus left pane / window |
| `Ctrl+j` | WezTerm / Neovim | Focus down pane / window |
| `Ctrl+k` | WezTerm / Neovim | Focus up pane / window |
| `Ctrl+l` | WezTerm / Neovim | Focus right pane / window |
| `Ctrl+Shift+\|` | WezTerm | Split terminal pane horizontally |
| `Ctrl+Shift+-` | WezTerm | Split terminal pane vertically |

---

## 🗂️ WezTerm Tabs & Shell Navigation

| Shortcut | Scope | Action |
|---|---|---|
| `Cmd+T` / `Cmd+Shift+T` | Outside nvim / Always | Open new WezTerm tab |
| `Cmd+W` / `Cmd+Shift+W` | Outside nvim / Always | Close current WezTerm tab (with confirmation) |
| `Cmd+H` / `Cmd+L` | Outside nvim | Switch to previous / next WezTerm tab |
| `Cmd+Shift+H` / `Cmd+Shift+L` | Always | Switch to previous / next WezTerm tab (also `Cmd+Shift+[` / `]`) |
| `Cmd+Shift+←` / `Cmd+Shift+→` | Always | Reorder current WezTerm tab left / right |
| `Cmd+Shift+R` | Always | Rename current WezTerm tab |
| `Cmd+1`–`8` / `Cmd+9` | Always | Jump to tab 1–8 / last tab |
| `Option+←` / `Option+→` | Shell | Jump backward / forward by word (`\x1bb` / `\x1bf`) |
| `Left Option+Backspace` / `Left Option+D` | Shell | Delete word backward / forward (Right Option stays for special characters) |

---

## 📁 File Tree & Buffer Tabs

| Shortcut | Scope | Action |
|---|---|---|
| `<Space>e` | Normal | Toggle file explorer tree (`nvim-tree`) |
| `<Space>tf` | Normal | Find current active file in tree |
| `[b` | Normal | Switch to previous buffer tab |
| `]b` | Normal | Switch to next buffer tab |
| `<Space>bd` | Normal | Close current buffer tab |
| `g?` or `?` | nvim-tree | Toggle explorer help overlay (inside tree buffer) |
| `I` | nvim-tree | Toggle hidden files/dotfiles in explorer |

---

## 🔍 Search & Fuzzy Finder (`fzf-lua`)

| Shortcut | Scope | Action |
|---|---|---|
| `<Space>f` | Normal | Search files by name |
| `<Space>g` | Normal | Live grep text in project |

---

## 💡 LSP & Diagnostics

| Shortcut | Scope | Action |
|---|---|---|
| `K` | Normal (LSP) | Hover documentation / signature details |
| `gd` | Normal (LSP) | Go to definition of symbol under cursor |
| `gr` | Normal (LSP) | Show all references of symbol under cursor |
| `<Space>rn` | Normal (LSP) | Rename symbol across codebase |
| `<Space>f` | Normal (LSP) | Format buffer |
| `<Space>e` | Normal (LSP) | Open diagnostic float window (details on current line error) |
| `[d` / `]d` | Normal (LSP) | Jump to previous / next diagnostic error or warning |
| `<Space>xx` | Normal | Toggle `Trouble` diagnostics panel |

---

## ⚙️ Auto-Completion (`nvim-cmp`)

| Shortcut | Mode | Action |
|---|---|---|
| `<Tab>` | Insert / Select | Next completion item / snippet field |
| `<S-Tab>` | Insert / Select | Previous completion item / snippet field |
| `<CR>` | Insert | Confirm selected completion item |
| `<C-Space>` | Insert | Trigger completion popup manually |
| `<C-e>` | Insert | Abort / cancel completion popup |
| `<C-f>` / `<C-b>` | Insert | Scroll completion documentation down / up |

---

## 💻 Integrated Terminal (`toggleterm`)

| Shortcut | Scope | Action |
|---|---|---|
| `Ctrl+\` | Normal / Terminal | Toggle integrated terminal panel |
| `<Space>k` | Normal | Toggle K9s floating terminal |

---

## 🖥️ macOS & Linux Terminal Compatibility Bindings

For quick navigation and operations, standard modifier keybinds are configured using Hex characters (for macOS GUI terminals) and standard modifier codes (for Linux/Universal terminals). Outside Neovim, `Cmd+T/W/H/L` fall back to WezTerm tab actions; on macOS, `Left Option` also acts as `Alt` (`<M-...>`):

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

## 📝 General Vim & Neovim Editing

These are core editing and cursor movement shortcuts derived from the transcript for everyday editing speed.

| Shortcut | Mode | Action |
|---|---|---|
| `w` / `b` | Normal | Jump forward/backward to the next word (stops at symbols like `=`) |
| `W` / `B` | Normal | Jump forward/backward over whitespace-delimited words (skips punctuation) |
| `e` / `E` | Normal | Jump to the end of the current word / whitespace-delimited word |
| `$` | Normal | Jump to the end of the current line |
| `_` | Normal | Jump to the first non-blank character of the current line |
| `{` / `}` | Normal | Jump up/down across entire paragraphs |
| `%` | Normal | Jump between matching parentheses, square brackets, or curly braces |
| `gg` | Normal | Jump to the very top of the file |
| `G` | Normal | Jump to the very bottom of the file |
| `Shift + A` | Normal | Jump to the end of the current line and enter Insert Mode |
| `Shift + S` | Normal | Delete the current line and enter Insert Mode (equivalent to `dd` then `i`) |
| `Shift + I` | Normal | Jump to the first non-blank character of the line and enter Insert Mode |
| `dd` | Normal | Delete (cut) the current line |
| `v` | Normal | Enter Visual Mode to select text characters |
| `Esc` | Insert / Visual | Return to Normal Mode |
