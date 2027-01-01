-- WezTerm config for Adrian's box (created 2026-12-29)
local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Consistent window size every time it opens (in cells)
config.initial_cols = 149
config.initial_rows = 37

-- Obsidian color scheme — suite palette (Kate/KDE/btop/Hermes skin):
-- ink-navy #060a0f base, spring-green #10ab82 accent, muted semantics.
-- Build note: wezterm 20240203 uses wezterm.color.load_scheme (not
-- load_color_scheme); scheme files use a [colors] wrapper, 8 ansi + 8 brights.
config.color_schemes = {
  ['Obsidian'] = wezterm.color.load_scheme(wezterm.home_dir .. '/.config/wezterm/colors/obsidian.toml'),
}
config.color_scheme = 'Obsidian'

-- Blinking block cursor ("the square") — build default is a steady block.
-- Variant names verified against the 20240203 binary (BlinkingBlock, not StableBlock).
config.default_cursor_style = 'BlinkingBlock'

-- Tab bar in the same ink-navy family (colors overlay the scheme per-key;
-- verified against config/src/config.rs at build commit 5046fc22)
config.colors = {
  tab_bar = {
    background = '#0c1219',
    active_tab = { bg_color = '#060a0f', fg_color = '#10ab82', intensity = 'Bold' },
    inactive_tab = { bg_color = '#0c1219', fg_color = '#64798a' },
    inactive_tab_hover = { bg_color = '#131c26', fg_color = '#93a5b5' },
    new_tab = { bg_color = '#0c1219', fg_color = '#64798a' },
    new_tab_hover = { bg_color = '#131c26', fg_color = '#10ab82' },
  },
}

-- New tab on Ctrl+T (Adrian works in tabs; wezterm's default SpawnTab is
-- Ctrl+Shift+T, plain Ctrl+T was unbound) — added 2027-01-01.
config.keys = {
  { key = 't', mods = 'CTRL', action = wezterm.action.SpawnTab 'CurrentPaneDomain' },
  -- Ctrl+R = run the shell's `clear` command (screen cleared, prompt redrawn
  -- at top). Fish doesn't bind Ctrl+R itself, so no clash. — added 2027-01-01.
  { key = 'r', mods = 'CTRL', action = wezterm.action.SendString 'clear\r' },
}

-- Direct tab access: Ctrl+1..8 -> tab N, Ctrl+9 -> last tab (wezterm's own
-- convention for the 9 key). Plain Ctrl+digit is unbound in the default
-- table; defaults only offer Super+digit / Ctrl+Shift+glyph / Ctrl+Tab.
for i = 1, 8 do
  table.insert(config.keys, {
    key = tostring(i), mods = 'CTRL', action = wezterm.action.ActivateTab(i - 1),
  })
end
table.insert(config.keys, {
  key = '9', mods = 'CTRL', action = wezterm.action.ActivateTab(-1),
})

return config