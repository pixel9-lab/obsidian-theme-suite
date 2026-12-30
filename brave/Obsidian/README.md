# Obsidian - Brave/Chromium theme

*Created on **Brave Origin** (Chromium 159 base).*

Browser extension of the Obsidian suite: dark `#1e1e20` surfaces, teal
`#10ab82` accents (active-tab text, toolbar icons, NTP headers) and bright
teal `#00dcbf` links on a `#121214` new-tab page.

## Install (Brave / Chrome / Chromium)
1. Open `brave://extensions` (Chrome: `chrome://extensions`)
2. Enable **Developer mode** (top-right toggle)
3. Click **Load unpacked** and select this folder
4. Theme applies immediately. After editing `manifest.json`, hit the
   reload button on the extension card.
5. If the toolbar/omnibox look crushed to near-black, turn off
   **Ultra-dark** (`brave://settings/appearance`) — see Notes.

## Palette
| Role | Hex | RGB |
|---|---|---|
| Toolbar / base | `#1e1e20` | 30,30,32 |
| Active tab bg | `#26262a` | 38,38,42 |
| Frame / inactive tabs | `#17171a` | 23,23,26 |
| Accent: tab text, toolbar icons, headers | `#10ab82` | 16,171,130 |
| Links (new tab page) | `#00dcbf` | 0,220,191 |
| Text | `#e8e8ea` | 232,232,234 |
| NTP background | `#121214` | 18,18,20 |

## Notes
- Colors only - no background images, nothing to tile or drift.
- **Brave "Darker" / Ultra-dark mode conflict:** with `brave.darker_mode`
  enabled, Brave's postprocessing color mixer (`brave_color_mixer.cc`,
  `ApplyDarknessFromColor`) overrides the theme on chrome surfaces:
  toolbar/frame lightness is crushed to near-black, the omnibox is
  forced to pure black and toolbar icons to gray. Only the tab strip
  and the new-tab page keep theme colors. The two are mutually
  exclusive — turn Ultra-dark off (`brave://settings/appearance`) for the
  full theme, or keep it for the partial look. (Plain Dark is fine.)
- Tweak any RGB triple in `manifest.json`, then reload the extension.