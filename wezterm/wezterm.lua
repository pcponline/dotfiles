local wezterm = require("wezterm")
local act = wezterm.action
local mux = wezterm.mux

wezterm.on('gui-startup', function(window)
  local tab, pane, window = mux.spawn_window(cmd or {})
  local gui_window = window:gui_window();
  gui_window:maximize()
end)

return {
  audible_bell = "Disabled",
  window_close_confirmation = 'NeverPrompt',
  default_prog = {'/usr/sbin/bash','--login'},
  color_scheme = 'GruvboxDarkHard',
  font = wezterm.font("Iosevka Nerd Font Mono", { weight = "Medium" }),
  font_size = 10.5,
  colors = {
  --  cursor_bg = '#928374',
  --  cursor_border = '#928374',
  background = 'black'
  },
  term = "xterm-256color",
  native_macos_fullscreen_mode = true,
--  window_decorations = "RESIZE",
  hide_tab_bar_if_only_one_tab = true,
  window_background_opacity = 1.0,
  window_padding = {
   left = 0,
   right = 0,
   top = 0,
   bottom = 10,
  },
  --initial_rows = 100,
  --initial_cols = 80,
  keys = {
    { key = 'F11', mods = 'NONE', action = act.ToggleFullScreen },
  },
}
