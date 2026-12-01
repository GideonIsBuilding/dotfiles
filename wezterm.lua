local wezterm = require 'wezterm'
local act = wezterm.action

local config = {}

if wezterm.config_builder then
  config = wezterm.config_builder()
end

--config.color_scheme = 'Atelierdune (light) (terminal.sexy)'
config.color_scheme = 'Gruvbox Material (Gogh)'
config.font = wezterm.font('JetBrains Mono', { weight = 'Medium' })
config.font_size = 16
config.hide_tab_bar_if_only_one_tab = true
config.show_tab_index_in_tab_bar = true
config.switch_to_last_active_tab_when_closing_tab = true
config.window_background_opacity = 0.95
config.max_fps = 120
config.send_composed_key_when_left_alt_is_pressed = false
config.send_composed_key_when_right_alt_is_pressed = true

-- Helper function to check if the pane is running vim/nvim
local function is_vim(pane)
  local process_name = pane:get_foreground_process_name() or ''
  return pane:get_user_vars().IS_NVIM == 'true' or
    process_name:find('n?vim') ~= nil
end

-- UTF-8 character map for Command key combinations
local super_vim_keys_map = {
  s = utf8.char(0xAA),  -- cmd+s: save file
  e = utf8.char(0xAB),  -- cmd+e: scroll down
  y = utf8.char(0xAC),  -- cmd+y: scroll up
  h = utf8.char(0xAD),  -- cmd+h: prev tab
  l = utf8.char(0xAE),  -- cmd+l: next tab
  w = utf8.char(0xAF),  -- cmd+w: close tab
  t = utf8.char(0xA1),  -- cmd+t: find file toggle
  ['['] = utf8.char(0xA2),  -- cmd+[: open trouble
  [']'] = utf8.char(0xA3),  -- cmd+]: close trouble
}

local function bind_super_key_to_vim(key, fallback_action)
  return {
    key = key,
    mods = 'CMD',
    action = wezterm.action_callback(function(win, pane)
      local char = super_vim_keys_map[key]
      if char and is_vim(pane) then
        win:perform_action({
          SendKey = { key = char, mods = nil },
        }, pane)
      elseif fallback_action then
        win:perform_action(fallback_action, pane)
      else
        win:perform_action({
          SendKey = { key = key, mods = 'CMD' }
        }, pane)
      end
    end)
  }
end

config.keys = {
  -- Option + Left/Right: move backward/forward by word
  {
    key = 'LeftArrow',
    mods = 'OPT',
    action = act.SendString '\x1bb',
  },
  {
    key = 'RightArrow',
    mods = 'OPT',
    action = act.SendString '\x1bf',
  },

  -- Context-aware Cmd keys: control Neovim inside nvim, WezTerm tabs outside nvim
  bind_super_key_to_vim('s'),
  bind_super_key_to_vim('h', act.ActivateTabRelative(-1)),
  bind_super_key_to_vim('l', act.ActivateTabRelative(1)),
  bind_super_key_to_vim('w', act.CloseCurrentTab { confirm = true }),
  bind_super_key_to_vim('e'),
  bind_super_key_to_vim('y'),
  bind_super_key_to_vim('t', act.SpawnTab 'CurrentPaneDomain'),
  bind_super_key_to_vim('['),
  bind_super_key_to_vim(']'),

  -- Always-WezTerm tab shortcuts (work even while inside Neovim)
  {
    key = 'T',
    mods = 'CMD|SHIFT',
    action = act.SpawnTab 'CurrentPaneDomain',
  },
  {
    key = 'W',
    mods = 'CMD|SHIFT',
    action = act.CloseCurrentTab { confirm = true },
  },
  {
    key = 'H',
    mods = 'CMD|SHIFT',
    action = act.ActivateTabRelative(-1),
  },
  {
    key = 'L',
    mods = 'CMD|SHIFT',
    action = act.ActivateTabRelative(1),
  },
  {
    key = 'LeftArrow',
    mods = 'CMD|SHIFT',
    action = act.MoveTabRelative(-1),
  },
  {
    key = 'RightArrow',
    mods = 'CMD|SHIFT',
    action = act.MoveTabRelative(1),
  },
  {
    key = 'R',
    mods = 'CMD|SHIFT',
    action = act.PromptInputLine {
      description = 'Enter new name for tab',
      action = wezterm.action_callback(function(window, pane, line)
        if line then
          window:active_tab():set_title(line)
        end
      end),
    },
  },
}

return config
