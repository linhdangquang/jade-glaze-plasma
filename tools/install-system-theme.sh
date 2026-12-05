#!/bin/bash
# Installs Jade Glaze system-wide as the fallback theme for the Plasma login greeter.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
assets="$root/assets"

install -d /usr/share/plasma/desktoptheme /usr/share/color-schemes /usr/share/icons /usr/share/wallpapers /etc/xdg
rm -rf /usr/share/plasma/desktoptheme/jade-glaze
cp -a "$assets/plasma/desktoptheme/jade-glaze" /usr/share/plasma/desktoptheme/jade-glaze
cp -a "$assets/color-schemes/JadeGlaze.colors" /usr/share/color-schemes/JadeGlaze.colors
cp -a "$assets/icons/JadeGlaze" "$assets/icons/JadeGlazeCursors" /usr/share/icons/
cp -p "$assets/jade-glaze/jade-glaze.svg" /usr/share/wallpapers/jade-glaze-desktop.svg
cp -p "$assets/jade-glaze/lock.svg" /usr/share/wallpapers/jade-glaze-lock.svg

cat > /etc/xdg/kdeglobals <<'EOF'
[General]
ColorScheme=JadeGlaze
[Icons]
Theme=JadeGlaze
EOF
cat > /etc/xdg/plasmarc <<'EOF'
[Theme]
name=jade-glaze
EOF
cat > /etc/xdg/kscreenlockerrc <<'EOF'
[Greeter]
WallpaperPlugin=org.kde.image

[Greeter][Wallpaper][org.kde.image][General]
Image=file:///usr/share/wallpapers/jade-glaze-lock.svg
EOF
chmod 644 /etc/xdg/kdeglobals /etc/xdg/plasmarc /etc/xdg/kscreenlockerrc
