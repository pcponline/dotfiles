local wezterm = require("wezterm")
return {
  audible_bell = "Disabled",
  window_close_confirmation = 'NeverPrompt',
  default_prog = {'/usr/sbin/bash','--login'},
  color_scheme = 'Gruvbox Material (Gogh)',
  font = wezterm.font('Iosevka Nerd Font'),
  font_size = 15,
  colors = {
    cursor_bg = '#928374',
    cursor_border = '#928374',
  },
  term = "xterm-256color",
--  window_decorations = "RESIZE",
  hide_tab_bar_if_only_one_tab = true,
  window_background_opacity = 0.98,
  window_padding = {
   left = 0,
   right = 0,
   top = 0,
   bottom = 10,
  },
  initial_rows = 999,
  initial_cols = 999,
}




