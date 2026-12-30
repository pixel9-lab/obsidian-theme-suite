# Obsidian - Brave/Chromium theme

Browser extension of the Obsidian suite: dark `#1e1e20` surfaces, teal
`#10ab82` accents (active-tab text, toolbar icons, NTP headers) and bright
teal `#00dcbf` links on a `#121214` new-tab page.

## Install (Brave / Chrome / Chromium)
1. Open `brave://extensions` (Chrome: `chrome://extensions`)
2. Enable **Developer mode** (top-right toggle)
3. Click **Load unpacked** and select this folder
4. Theme applies immediately. After editing `manifest.json`, hit the
   reload button on the extension card.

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
- Sits fine on top of Brave's Dark/Darker appearance modes; explicit
  theme colors win on themed surfaces.
- Tweak any RGB triple in `manifest.json`, then reload the extension.
