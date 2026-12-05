# Jade Glaze for KDE Plasma

A celadon desktop theme for KDE Plasma 6: a fractured jade wallpaper, a translucent floating dock, a matching color scheme and icons, and a post-login splash that shows the current date in English.

![Jade Glaze post-login splash preview](assets/plasma/look-and-feel/local.jadeglaze.splash/contents/previews/splash.png)

## Included

| Component | Name in Plasma |
| --- | --- |
| Plasma Style | Jade Glaze |
| Colors | Jade Glaze |
| Icons | Jade Glaze |
| Cursor theme | Jade Glaze Cursors |
| Desktop widget | Jade Glaze · Clock & System |
| Optional standalone widget | Jade Glaze · Storage |
| Splash Screen | Jade Glaze |
| Wallpaper | `assets/jade-glaze/jade-glaze.svg` |

## Install

From this directory, copy the assets into your user data directory. This installs the packages without replacing your desktop layout or application settings. If you already have Jade Glaze installed, back up any local edits to its assets before copying.

```sh
data_home="${XDG_DATA_HOME:-$HOME/.local/share}"
mkdir -p "$data_home"
cp -a assets/. "$data_home/"
```

If **Jade Glaze Cursors** does not appear in System Settings, make it available in the legacy cursor search path as well:

```sh
mkdir -p "$HOME/.icons"
ln -s "${XDG_DATA_HOME:-$HOME/.local/share}/icons/JadeGlazeCursors" "$HOME/.icons/JadeGlazeCursors"
```

1. In **System Settings**, search for **Plasma Style**, **Colors**, **Icons**, **Cursors**, and **Splash Screen**. Choose the matching Jade Glaze entry in each panel. The splash is shown after signing in; this is not an SDDM login theme.
2. Open the desktop wallpaper settings and select `jade-glaze/jade-glaze.svg` from the data directory above.
3. In desktop edit mode, add **Jade Glaze · Clock & System**. The clock opens the calendar. CPU, RAM, and storage depend on Plasma’s system-monitor sensors. The portable widgets default to aggregate storage so they do not require a machine-specific disk ID.
4. To recreate the two-panel layout, add an always-visible, full-width top panel around **34 px** tall. Put **Application Launcher**, **Global Menu**, and a flexible **Panel Spacer** on the left; put **System Tray**, **Digital Clock**, and **Show Desktop** on the right. Global Menu only appears for apps that export an application menu.
5. Keep **Icons-only Task Manager** in the bottom panel. Set the panel to **Floating**, **Fit Content**, centered, and about **52 px** tall. Set opacity to **Translucent**, enable **Blur** under **Desktop Effects**, and set visibility to **Dodge Windows**. The dock stays available on the desktop, hides when a window reaches the bottom edge, and can be revealed from that edge. Set both panels to **Translucent** for the frosted effect.
6. In **System Settings → Desktop Effects → Blur**, set **Blur strength** to **15** and lower **Noise strength** (about **3**) for a smooth glass look. The Plasma Style also enables background contrast and blur behind the panels.
7. Optional glass for app windows: install **Kvantum** (`sudo dnf install kvantum kvantum-data`), copy `assets/kvantum/JadeGlaze` into `~/.config/Kvantum/`, then set **System Settings → Application Style → Kvantum** and pick **JadeGlaze** in Kvantum Manager. For the visibly tinted glass, also copy `assets/color-schemes/JadeGlazeGlass.colors` into `~/.local/share/color-schemes/` and choose **Jade Glaze Glass** under Colors. Kvantum paints the window background translucent while text stays fully opaque, so glass no longer softens type. Set `reduce_window_opacity` in `JadeGlaze.kvconfig` lower for more glass (34 is the default here).
8. To blur the translucent app backgrounds, install KWin’s **Better Blur DX** from the `track/misc` COPR (`kwin-effects-better-blur-dx`) or build it against your exact KWin version. Disable **Blur**, enable **Better Blur DX**, and add `org.kde.dolphin`, `systemsettings`, `plasma-discover`, `tabby`, `com.microsoft.VSCode` and `ai.opencode.desktop` to its window classes. Qt apps get their glass from Kvantum; Tabby, VS Code and OpenCode get a light 95% window glass from the bundled `assets/kwin/scripts/jade-glaze-glass` KWin script. Chrome stays fully opaque.
9. Optional: in the Application Launcher settings, choose `jade-glaze-launcher` as its icon.

The source collection was built on Fedora KDE with Plasma 6 and Wayland. For the original desktop composition, place the clock widget about one-third of the way down on the left.

## Lock and login screen

The lock screen uses `assets/jade-glaze/lock.svg`, a deep-jade night veil over the same ring so white lock-screen type keeps contrast. Select it under **System Settings → Screen Locking → Configure Appearance**, or copy this into `kscreenlockerrc`:

```ini
[Greeter]
WallpaperPlugin=org.kde.image

[Greeter][Wallpaper][org.kde.image][General]
Image=file:///usr/share/wallpapers/jade-glaze-lock.svg
```

Fedora KDE uses **Plasma Login Manager** (not SDDM). It cannot read user themes, so install the fallback system-wide with admin rights:

```sh
sudo tools/install-system-theme.sh
```

That installs the theme, colors, icons, the lock wallpaper and a `JadeGlaze` wallpaper package into `/usr/share`, writes the greeter user's `kdeglobals`/`plasmarc` in `/var/lib/plasmalogin/.config`, and points the login wallpaper at `/usr/share/wallpapers/JadeGlaze/contents/images/jade-glaze.png` in `/etc/plasmalogin.conf`. Plasma Login Manager does not load Plasma styles for its own interface, so the login screen gets the Jade Glaze wallpaper and accent colours while its controls stay native. If the greeter cannot load the wallpaper it falls back to the Fedora default, so the login screen stays usable.

## Layout

`assets/` mirrors the user data directory. `DESIGN.md` describes the palette, typography, and layout. The splash preview was captured from the running theme; the splash itself reads the local date on each launch.

The icon theme covers the home folders, generic folders (including unthemed directories), Trash, network places, Dolphin, System Settings, Discover, and the launcher. App logos and file-type icons stay with Breeze so they remain recognizable. The cursor theme includes the arrow, link hand, text caret, and crosshair; other shapes inherit Breeze Light. Both scalable and Xcursor versions are included. To rebuild the Xcursor files after editing the SVGs, run `python3 tools/build-xcursors.py` with ImageMagick installed.
