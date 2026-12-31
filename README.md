# Switchblade setup

Hotkeys, mini apps and scripts for [Switchblade](https://github.com/anomalyco/switchblade) on macOS.

| Hotkey | Action |
|---|---|
| `⌃⌥←` `⌃⌥→` `⌃⌥↑` `⌃⌥↓` | Window to the left, right, top or bottom half |
| `⌃⌥↩` / `⌃⌥C` | Maximize / center the window |
| `⌥C` | Copy the full path of the Finder selection |
| `⌥⌘G` / `⌥⌘H` / `⌥⌘O` | Open the Finder folder in Gentle Shell / Herdr / OpenCode Dev |

## Install

Needs [Blood](https://github.com/anomalyco/blood), Switchblade and the apps above. The Gentle Shell script also uses `jq`, and the OpenCode one uses `python3`.

1. Quit Switchblade. It must not be running while its settings are replaced.
2. From this folder, run `blood run install.blood`.
3. Open Switchblade. Allow Accessibility (to move windows) and, on first use, control of Finder.

The current `overrides.tsv` and `glass.tsv` are kept next to the new ones as `.bak-install`. Each install replaces the previous backup.

## Contents

| Folder | Installed to |
|---|---|
| `config/` | `~/.config/switchblade/` |
| `scripts/` | `~/Development/raycast-scripts/` |
| `apps/` | Compiled into `~/Applications/` |

This is a copy: changes made in Switchblade do not reach this repository on their own. To save new hotkeys, from this folder:

```sh
sed "s#$HOME#__HOME__#g" ~/.config/switchblade/overrides.tsv > config/overrides.tsv
```

In `overrides.tsv`, a hotkey row is `H`, target, modifiers, macOS key code and label, separated by tabs. Modifiers add up: cmd 1, shift 2, opt 4, ctrl 8.
