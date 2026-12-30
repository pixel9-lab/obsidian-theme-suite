# Obsidian Theme Suite

A dark theme suite unified by one accent: spring green `#10ab82` on an
ink-navy base (`#060a0f` family). Low-glare, muted signals, cool
blue-grey text — the same palette across terminal, monitor, editor,
and agent skin.

| Theme | App | File | Install path |
|---|---|---|---|
| obsidian | WezTerm | `wezterm/obsidian.toml` | `~/.config/wezterm/colors/` |
| obsidian | btop | `btop/obsidian.theme` | `~/.config/btop/themes/` |
| btop config | btop | `btop/btop.conf` | `~/.config/btop/btop.conf` |
| ayu Teal | Kate | `kate/ayu-teal.theme` | `~/.local/share/org.kde.syntax-highlighting/themes/` |
| obsidian | Hermes | `hermes/obsidian.yaml` | `~/.hermes/skins/` |
| obsidian | KDE color scheme | `kde/Obsidian.colors` | `~/.local/share/color-schemes/` |
| obsidian | KDE window decoration | `kde/aurorae/Obsidian/` | `~/.local/share/aurorae/themes/` |

## Per-app notes

**WezTerm** — wire up in `wezterm.lua`:

```lua
config.color_schemes = {
  ['Obsidian'] = wezterm.color.load_scheme(wezterm.home_dir .. '/.config/wezterm/colors/obsidian.toml'),
}
config.color_scheme = 'Obsidian'
```

Build caveat: wezterm 20240203 exposes `wezterm.color.load_scheme`
(the newer `load_color_scheme` does not exist there); scheme TOMLs
need a `[colors]` wrapper and 8 ansi + 8 brights entries.

**btop** — set `color_theme="obsidian"` in `~/.config/btop/btop.conf`.
Theme files use the `theme[key]="#hex"` line format. The full companion
config (`btop/btop.conf`, btop 1.4.7) is included: GPU-focused layout
(cpu/mem/gpu0/net/proc), 1s update interval for watching inference
spikes, kernel threads filtered, swap rendered in the mem box.

**Kate** — select *ayu Teal* under Settings → Configure Kate →
Appearance. Adapted from KDE's ayu-dark theme; accent applied to
line marks, bracket matching, selection, current line/number, folding,
and indentation lines.

**Hermes** — set `display.skin: obsidian` in the Hermes config;
the skin repaints CLI/TUI/Desktop surfaces.

**KDE** — two pieces:

- `Obsidian.colors`: a KColorScheme snapshot of the live desktop
  palette — selection and button-alternate backgrounds `#10AB82`,
  focus/link/hover `#00DCBF`, on-accent link `#3CFFDF`, with the
  Complementary palette unified to the same signals, and a `#10AB82`-
  blended window-chrome tint (`25,79,66`) on toolbar strips. Select it under
  System Settings → Colors; because the scheme file now matches the
  live `kdeglobals` values, re-selecting it is idempotent instead of
  reverting customizations.
- `aurorae/Obsidian/`: window decoration forked from Monochrome
  (GPLv3, attribution chain preserved in `AUTHORS`). The active
  titlebar carries a `#10AB82` hairline along its top edge; inactive
  windows keep the original white bevel as an active/inactive cue.
  Enable via System Settings → Window Management → Window
  Decorations, or set `theme=__aurorae__svg__Obsidian` under
  `[org.kde.kdecoration2]` in `~/.config/kwinrc` (applies live with a
  KWin reconfigure, no re-login needed).

## Attribution

`kate/ayu-teal.theme` is derived from ayu-dark (MIT — Ike Ku,
Nibaldo González); its SPDX headers are preserved.
`kde/aurorae/Obsidian/` is derived from Monochrome by Patrik Wyde
(GPLv3), itself derived from materia-kde by Alexey Varfolomeev;
AUTHORS and LICENSE are preserved with the Obsidian modification
noted. The remaining files are original work from this suite.
