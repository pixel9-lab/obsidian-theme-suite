# Obsidian Theme Suite

A dark theme suite unified by one accent: spring green `#10ab82` on an
ink-navy base (`#060a0f` family). Low-glare, muted signals, cool
blue-grey text — the same palette across terminal, monitor, editor,
and agent skin.

| Theme | App | File | Install path |
|---|---|---|---|
| obsidian | WezTerm | `wezterm/obsidian.toml` | `~/.config/wezterm/colors/` |
| wezterm config | WezTerm | `wezterm/wezterm.lua` | `~/.config/wezterm/wezterm.lua` |
| obsidian | btop | `btop/obsidian.theme` | `~/.config/btop/themes/` |
| btop config | btop | `btop/btop.conf` | `~/.config/btop/btop.conf` |
| ayu Teal | Kate | `kate/ayu-teal.theme` | `~/.local/share/org.kde.syntax-highlighting/themes/` |
| obsidian | Hermes | `hermes/obsidian.yaml` | `~/.hermes/skins/` |
| obsidian | KDE color scheme | `kde/Obsidian.colors` | `~/.local/share/color-schemes/` |
| obsidian | KDE window decoration | `kde/aurorae/Obsidian/` | `~/.local/share/aurorae/themes/` |
| obsidian | KDE desktop theme (frosted-glass panel) | `kde/desktoptheme/Obsidian/` | `~/.local/share/plasma/desktoptheme/` |
| obsidian | KDE look-and-feel | `kde/look-and-feel/Obsidian/` | `~/.local/share/plasma/look-and-feel/` |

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

The full companion config (`wezterm/wezterm.lua`) is included: the
Obsidian wiring above, a blinking block cursor
(`default_cursor_style = 'BlinkingBlock'`), and keybindings — Ctrl+T
spawns a tab, Ctrl+R sends `clear` (fish binds neither key itself),
Ctrl+1..8 jump to tab N and Ctrl+9 to the last tab (plain Ctrl+digit
is unbound in the default table). Build caveat: that build has no
`wezterm.action.SendText` — indexing an unknown action name throws
during config eval and silently drops the whole config (wezterm falls
back to its defaults); use `SendString`/`SendKey`.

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

**KDE** — four pieces:

- `Obsidian.colors`: a KColorScheme snapshot of the live desktop
  palette — selection and button-alternate backgrounds `#10AB82`,
  focus/link/hover `#00DCBF`, on-accent link `#3CFFDF`, with the
  Complementary palette unified to the same signals. Select it under
  System Settings → Colors; because the scheme file now matches the
  live `kdeglobals` values, re-selecting it is idempotent instead of
  reverting customizations.
- `aurorae/Obsidian/`: window decoration forked from Monochrome
  (GPLv3, attribution chain preserved in `AUTHORS`). The active
  titlebar carries a `#10AB82` hairline along its top edge (opacity
  `.95`, boosted from `.45` Dec 2026 for a stronger focus cue);
  inactive windows keep the original white bevel as an active/inactive
  cue.
  Enable via System Settings → Window Management → Window
  Decorations, or set `theme=__aurorae__svg__Obsidian` under
  `[org.kde.kdecoration2]` in `~/.config/kwinrc` (applies live with a
  KWin reconfigure, no re-login needed).
- `desktoptheme/Obsidian/`: Plasma desktop-theme fork of Monochrome
  (GPLv3) with the panel SVGs' opacity lowered from 0.9 to 0.6 — the
  panel turns translucent ("frosted glass"), wallpaper bleeding
  through while text keeps its contrast. Enable via System Settings →
  Appearance → Plasma Style, or set `name=Obsidian` under `[Theme]`
  in `~/.config/plasmarc` and restart plasmashell.
- `look-and-feel/Obsidian/`: full look-and-feel package forked from
  Monochrome (GPLv3) — defaults wiring the Obsidian color scheme,
  Obsidian desktop theme, Obsidian aurorae decoration and Breeze
  widget style, plus lockscreen, logout, OSD, splash and systemdialog
  components and preview/splash images. Install to
  `~/.local/share/plasma/look-and-feel/`, then System Settings →
  Appearance → Look and Feel. Apply from a graphical session only
  (`plasma-apply-lookandfeel -a Obsidian`): run headless, the tool
  silently degrades — it drops the `[Theme]`/decoration sections and
  re-derives palette values instead of loading the scheme verbatim.
- `icons/Gruvbox-Plus-Dark/`: the icon theme in active use
  (`[Icons] Theme=Gruvbox-Plus-Dark` in `kdeglobals`). Unmodified
  third-party set — Gruvbox Plus by Sylwia Ptasinska (GPLv3), based on
  Suru by Sam Hewitt; upstream
  <https://github.com/SylEleuth/gruvbox-plus-icon-pack>. Bundled as a
  working backup with attribution (index.theme) and LICENSE preserved.
  The compiled `icon-theme.cache` is excluded (GTK regenerates it).
  Install to `~/.local/share/icons/`.
- `brave/Obsidian/`: browser theme pack (MV3 extension) for Brave /
  Chrome / Chromium - the same identity in the browser: `#1e1e20`
  toolbar, `#26262a` active tab, `#10ab82` tab text and toolbar
  icons, `#00dcbf` links on a `#121214` new-tab page. Colors only,
  no images. Install: `brave://extensions` -> Developer mode ->
  **Load unpacked** -> select the folder (keep the folder around;
  unpacked themes load from their path).

## Attribution

`kate/ayu-teal.theme` is derived from ayu-dark (MIT — Ike Ku,
Nibaldo González); its SPDX headers are preserved.
`kde/aurorae/Obsidian/`, `kde/desktoptheme/Obsidian/` and
`kde/look-and-feel/Obsidian/` are derived from Monochrome by Patrik
Wyde (GPLv3); the aurorae decoration is itself derived from
materia-kde by Alexey Varfolomeev. AUTHORS and LICENSE are preserved
with the Obsidian modification noted. `kde/icons/Gruvbox-Plus-Dark/` is
an unmodified redistribution of Gruvbox Plus by Sylwia Ptasinska
(GPLv3, upstream SylEleuth/gruvbox-plus-icon-pack), attribution and
LICENSE preserved. The remaining files are original work from this
suite.
