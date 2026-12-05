#!/bin/bash
# Installs Jade Glaze system-wide as the fallback theme for the Plasma login greeter.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
assets="$root/assets"

install -d /usr/share/plasma/desktoptheme /usr/share/color-schemes /usr/share/icons /usr/share/wallpapers /etc/xdg
rm -rf /usr/share/wallpapers/JadeGlaze
cp -a "$assets/wallpapers/JadeGlaze" /usr/share/wallpapers/JadeGlaze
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

# Plasma Login Manager keeps its own greeter home and reads plasmalogin.conf for the wallpaper.
login_home=/var/lib/plasmalogin
rm -f /etc/plasmalogin.conf.d/50-jade-wallpaper.conf
python3 - <<'PYP'
import configparser
from pathlib import Path
path = Path('/etc/plasmalogin.conf')
parser = configparser.RawConfigParser(strict=False, delimiters=('=',))
parser.optionxform = str
parser.read(path, encoding='utf-8')
parser.set('Greeter', 'WallpaperPlugin', 'org.kde.image') if parser.has_section('Greeter') else (parser.add_section('Greeter'), parser.set('Greeter', 'WallpaperPlugin', 'org.kde.image'))
section = 'Greeter][Wallpaper][org.kde.image][General'
if not parser.has_section(section):
    parser.add_section(section)
parser.set(section, 'Image', 'file:///usr/share/wallpapers/JadeGlaze/contents/images/jade-glaze.png')
parser.set(section, 'PreviewImage', 'file:///usr/share/wallpapers/JadeGlaze/contents/images/jade-glaze.png')
with path.open('w', encoding='utf-8') as handle:
    parser.write(handle, space_around_delimiters=False)
PYP
if [ -d "$login_home" ]; then
    python3 - "$login_home" <<'PY'
import configparser
import shutil
import sys
import time
from pathlib import Path

home = Path(sys.argv[1])
config = home / '.config'
config.mkdir(parents=True, exist_ok=True)
backup = home / f'backup-jade-{int(time.time())}'
backup.mkdir(parents=True, exist_ok=True)

def edit(name, changes):
    path = config / name
    parser = configparser.RawConfigParser(strict=False, delimiters=('=',))
    parser.optionxform = str
    if path.exists():
        parser.read(path, encoding='utf-8')
        shutil.copy2(path, backup / path.name)
    for section, key, value in changes:
        if not parser.has_section(section):
            parser.add_section(section)
        parser.set(section, key, value)
    with path.open('w', encoding='utf-8') as handle:
        parser.write(handle, space_around_delimiters=False)

edit('kdeglobals', [('General', 'ColorScheme', 'JadeGlaze'), ('Icons', 'Theme', 'JadeGlaze')])
edit('plasmarc', [('Theme', 'name', 'jade-glaze')])
PY
    chown -R plasmalogin:plasmalogin "$login_home/.config/kdeglobals" "$login_home/.config/plasmarc" "$login_home"/backup-jade-* 2>/dev/null || true
fi
