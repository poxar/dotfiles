-- Pull in the wezterm API
local wezterm = require 'wezterm'
local act = wezterm.action

-- This will hold the configuration.
local config = wezterm.config_builder()
config.max_fps = 120

config.font = wezterm.font('FiraCode Nerd Font', { weight = 'Light' })
config.font_size = 11
config.line_height = 1.11
config.harfbuzz_features = {
  'onum',
  'cv06',
  'ss02',
  'ss03',
  'ss06',
  'ss07',
}

config.enable_tab_bar = false
config.window_decorations = "NONE"
config.window_padding = {
  left = "10pt",
  right = "10pt",
  top = "10pt",
  bottom = "10pt",
}

config.colors = {
  background = '#fdf8f3',
  foreground = '#000000',
  cursor_bg = '#000000',
  cursor_fg = '#fdf8f3',
  cursor_border = '#000000',
  selection_bg = '#d8d3d3',
  selection_fg = '#000000',
  ansi = {
    '#000000', -- black
    '#b34444', -- maroon (red)
    '#005f00', -- green
    '#d88b4d', -- olive
    '#005fd7', -- navy
    '#6d1ab3', -- purple
    '#00a3b3', -- teal
    '#ddd3cd', -- silver
  },
  brights = {
    '#6e6e6e', -- grey
    '#b34444', -- red
    '#005f00', -- lime
    '#d88b4d', -- yellow
    '#005fd7', -- blue
    '#6d1ab3', -- fuchsia
    '#00a3b3', -- aqua
    '#ddd3cd', -- white
  },
  copy_mode_active_highlight_bg = { AnsiColor = 'Navy' },
  copy_mode_active_highlight_fg = { Color = '#fdf8f3' },
  copy_mode_inactive_highlight_bg = { AnsiColor = 'Purple' },
  copy_mode_inactive_highlight_fg = { Color = '#fdf8f3' },
  quick_select_label_bg = { AnsiColor = 'Navy' },
  quick_select_label_fg = { Color = '#fdf8f3' },
  quick_select_match_bg = { AnsiColor = 'Purple' },
  quick_select_match_fg = { Color = '#fdf8f3' },
}

config.cursor_thickness = "0.05cell"
config.force_reverse_video_cursor = true
config.quick_select_remove_styling = true
config.adjust_window_size_when_changing_font_size = false

config.keys = {
  { key = 'UpArrow', mods = 'SHIFT', action = act.ScrollByLine(-1) },
  { key = 'DownArrow', mods = 'SHIFT', action = act.ScrollByLine(1) },
  { key = 'UpArrow', mods = 'ALT|SHIFT', action = act.ScrollToPrompt(-1) },
  { key = 'DownArrow', mods = 'ALT|SHIFT', action = act.ScrollToPrompt(1) },
}

config.mouse_bindings = {
  {
    event = { Down = { streak = 3, button = 'Left' } },
    action = wezterm.action.SelectTextAtMouseCursor 'SemanticZone',
    mods = 'NONE',
  },
}

-- and finally, return the configuration to wezterm
return config
