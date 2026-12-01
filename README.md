# macOS dotfiles

A macOS companion to [windots](https://github.com/donovan-yohan/windots), not a macOS build of Aether. This repo keeps the desktop choices, the Forest Gold OmniShell palette, and the warm Rainlight Walnut Night terminal and ApolloShell palettes. It does not capture existing home-directory configuration or replace keyboard remaps.

## Desktop

Caelestia itself has no verified macOS release. [ApolloShell](https://github.com/Silvertree2010/ApolloShell/tree/v0.1.9.2) is a native Swift reimplementation of the shell experience: sidebar/dock, searchable launcher, hover dashboard, clock and quick controls. It is not a tiling WM and does not load Aether QML. The project's DMG is not notarized; it is not part of our default install. This repo does not bypass Gatekeeper.

For the combined Aether-style workflow, use [OmniWM](https://github.com/OmniNull/OmniWM/tree/v0.8.0) with its official [Celestial style](https://github.com/OmniNull/OmniWM/tree/v0.8.0/styles/celestial). It gives one app ownership of window management and a Caelestia-inspired vertical workspace bar/dashboard. ApolloShell is a separate appearance option, not a second bar or hotkey owner to enable alongside Celestial.

1. Install the native WM with `brew bundle install --no-upgrade`. This installs only OmniWM; the Brewfile is not a version lock. The reference build is OmniWM 0.8.0 on Apple Silicon, macOS 26.
2. In System Settings → Desktop & Dock → Mission Control, enable **Displays have separate Spaces**. If it was off, save your work and sign out and back in. In OmniWM's first-run window, grant **Accessibility** and **Input Monitoring**, then continue. Screen Recording is optional for capture-backed features. Do not enable Start at Login until the setup feels right.
3. Select **Celestial** in **Settings → Styles & Widgets** with **Workspace Bar** enabled. On a new Mac, install Celestial from **Get Styles** first. To undo the style, switch back to Default. To stop the WM, use its own Quit command rather than killing the process.
4. Try the stock bindings: `Option` + arrows to focus, `Option` + `Shift` + arrows to move, `Option` + `1–9` to switch workspaces, `Option` + `Shift` + `1–9` to send a window. The [OmniWM keyboard settings](https://omniwm.app/guides/keyboard-shortcuts/) let you move focus/move to `HJKL` to match Aether if you prefer. Keep current Raycast, macOS capture and text-entry shortcuts until checked for conflicts.

Use `Option` + `Return` to fill the current OmniWM workspace without leaving it. Celestial still reserves its strip of layout space. Use an app's green fullscreen button to enter a separate macOS fullscreen Space; the Celestial profile hides the bar there. For a quieter desktop, turn off **Desktop & Dock → Widgets → Show Widgets → On Desktop**. This hides the macOS widgets without deleting their layout or changing Notification Center.

The Celestial preset leaves the middle group empty so long rotated window titles cannot cover the lower controls. Enable **Desktop & Dock → Automatically hide and show the Dock** to reclaim the space below the bar. The native Dock is still available along the bottom edge. OmniWM 0.8.0 uses the usable desktop rectangle for its vertical bar, so the menu bar/notch area at the top remains outside it.

The sidebar displays real app icons with duplicate windows of the same app grouped, and does not open window previews on hover. Its lower group contains only battery, Control Center, clock, and power. Wi-Fi is still available through Control Center. Restore the style's stock layout and behavior by removing the `trailing`, `hoverPreviewsEnabled`, and `deduplicateAppIcons` overrides from the selector; leave the other overrides in place.

### Matching the notch strip

The current Mac desktop uses `~/Pictures/dotfiles-wallpapers/forest-gold-notch-seam.png`. The stripe is part of the wallpaper, not another floating bar or a change to the native menu bar. Its top 66 pixels use the measured Display P3 sidebar RGB `#171A10`: 64 pixels for the notch area at 2× and two more for the wallpaper seam visible under some windows. The original `SuPvcqj.jpeg` is untouched; select it in **System Settings → Wallpaper** to undo. Changing wallpaper, display scaling, or the sidebar's palette may require a fresh copy. This does not affect native fullscreen Spaces.

To recreate it, use a wallpaper-only PNG at the display's actual pixel dimensions and the notch height and sidebar color measured in the same color profile. Run `swift wallpaper/notch-band.swift <wallpaper.png> <new.png> 66 171A10` for this Mac's geometry. The helper preserves the input RGB color profile and refuses to overwrite an existing file.

## Palettes

- **OmniWM / Celestial:** [Forest Gold](omniwm/themes/forest-gold.toml) is a fixed palette inspired by [the supplied forest wallpaper](https://i.imgur.com/SuPvcqj.jpeg). Put it in `~/.config/omniwm/shell/themes/` and select `forest-gold` in **Styles & Widgets → Palette** while Celestial is in use. The [selector](omniwm/shell.toml) is ready for a fresh shell config; merge its keys or use Settings rather than replacing an existing config. The release-0.8.0 Celestial style uses an opaque left bar; the palette keeps all text and workspace markers independent of the wallpaper's changing brightness. To undo just the palette, choose `celestial` again.
- **ApolloShell (optional):** Copy [Rainlight Walnut Night.css](apolloshell/Rainlight%20Walnut%20Night.css) into `~/Library/Application Support/ApolloShell/themes` without replacing another file of that name. Select **Rainlight Walnut Night** in **Nexus → Themes**. To undo, switch back before removing this one file.
- **Ghostty and OmniWM's embedded Ghostty terminal:** Copy [Rainlight Walnut Night](ghostty/Rainlight%20Walnut%20Night) into `~/.config/ghostty/themes` (or `$XDG_CONFIG_HOME/ghostty/themes` if configured). Set `theme = Rainlight Walnut Night` in your existing `config.ghostty` rather than replacing the file. Restore the previous `theme` setting to undo. The palette carries the exact ANSI, foreground, background, cursor and selection colors from Windots; no fonts or keybindings are forced.

## Windows reference and Mac equivalents

| Windows behavior | Mac equivalent or limit |
| --- | --- |
| Dwindle and scrolling, directional focus/move, workspace overview | OmniWM has Dwindle and Niri, per-workspace layouts, focus/move, and Overview. |
| Modifier drag and resize | OmniWM has `Option` + left/right drag; placement semantics are not identical and physical input has not been qualified here. |
| Named floating special workspace and InfiniteDesk | OmniWM scratchpad slots cover the floating show/hide use. Aether's freeform InfiniteDesk canvas has no verified equivalent in this setup. |
| Caelestia bar, launcher, context actions and PowerToys palette | Celestial's bar/dashboard and the OmniWM palette or existing Raycast. ApolloShell is a closer standalone shell comparison. Windows-specific result actions and taskbar behavior do not carry over. |
| Files Dev, Windots shortcut guide and Y70 QML | Finder is retained. No port of the Files skin, masonry guide or dedicated Y70/Corner Lamp touch and capture overlay is installed. |

Reference source: [Aether main](https://github.com/donovan-yohan/Aether/tree/fca50bde11851abbb3ff2f057e47f23beaa782c1), [Aether windows-desktop](https://github.com/donovan-yohan/Aether/tree/e81af95890da40fff07a287e57ca96fa764006a3), and [Windots](https://github.com/donovan-yohan/windots/tree/52e0fb00aa92a92d90bff9b33a7d980b837d1cdf). [Quickshell-macos](https://github.com/minimal-05/quickshell-macos/tree/46d242662c0a0d9e75332be6b7c1c4e24d2efaff) is a real Cocoa backend, but its documented adapted shell is end-4, not Caelestia, and it is not a drop-in runtime for Aether's Windows-specific QML imports and services.

## Verification

- `brew bundle check` and `brew bundle install --no-upgrade` passed with the notarized OmniWM 0.8.0 build. The initial launch stopped at first-run permissions; the later bar and fullscreen checks below used a running OmniWM session.
- The original forest JPEG was applied to the active desktop on the main Mac display. The exact image URL was read back from macOS, and a native wallpaper-window capture confirmed the crop. The image lives in `~/Pictures/dotfiles-wallpapers/`, outside Git; the previous image URL is recorded privately in `~/Library/Application Support/dotfiles/`.
- The matched notch copy leaves all RGB pixels below the strip identical to the wallpaper-only source raster. A native desktop capture confirmed the displayed strip and sidebar had the same RGB values across their join.
- Celestial 1.1.0 was staged from the OmniWM 0.8.0 release tree; every installed style file matched its Git blob. The Forest Gold bar was visible in the user's desktop and fullscreen captures. After enabling `hideInNativeFullscreen`, the same Hermes window was still in macOS native fullscreen and the overlapping bar was no longer on screen. The macOS desktop-widget preference also read back as off; the widget layout was not deleted.
- Ghostty 1.4.0 loaded the terminal palette by name from an isolated config. The resolved config matched all 16 ANSI colors and the four terminal roles from Windots. The embedded OmniWM renderer was not exercised.
- ApolloShell v0.1.9.2's production `ThemeLoader` loaded the CSS with 23 recognized values and no diagnostics. A misspelled-token control was reported. This checks the loader, not the mounted shell; ApolloShell was not installed.
