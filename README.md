# Jade Glaze for KDE Plasma

A celadon desktop theme for KDE Plasma 6: a fractured jade wallpaper, a translucent floating dock, a matching color scheme and icons, and a post-login splash that shows the current date in English.

![Jade Glaze post-login splash preview](assets/plasma/look-and-feel/local.jadeglaze.splash/contents/previews/splash.png)

## Included

| Component | Name in Plasma |
| --- | --- |
| Plasma Style | Jade Glaze |
| Colors | Jade Glaze |
| Icons | Jade Glaze |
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

1. In **System Settings**, search for **Plasma Style**, **Colors**, **Icons**, and **Splash Screen**. Choose the matching Jade Glaze entry in each panel. The splash is shown after signing in; this is not an SDDM login theme.
2. Open the desktop wallpaper settings and select `jade-glaze/jade-glaze.svg` from the data directory above.
3. In desktop edit mode, add **Jade Glaze · Clock & System**. The clock opens the calendar. CPU, RAM, and storage depend on Plasma’s system-monitor sensors. The portable widgets default to aggregate storage so they do not require a machine-specific disk ID.
4. To recreate the dock, edit your existing bottom panel. Set it to **Floating**, **Fit Content**, centered, and about **52 px** tall. Set opacity to **Translucent**, and enable **Blur** under **Desktop Effects**. Choose **Windows Go Below** if you want maximized windows to appear behind the dock.
5. Optional: in the Application Launcher settings, choose `jade-glaze-launcher` as its icon.

The source collection was built on Fedora KDE with Plasma 6 and Wayland. For the original desktop composition, place the clock widget about one-third of the way down on the left.

## Layout

`assets/` mirrors the user data directory. `DESIGN.md` describes the palette, typography, and layout. The splash preview was captured from the running theme; the splash itself reads the local date on each launch.
