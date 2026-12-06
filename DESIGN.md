---
name: Men Ngọc
description: A light celadon design for Fedora KDE Plasma.
colors:
  celadon-ground: "#e7f4ee"
  window-surface: "#f4fbf7"
  glass-surface: "#cfe6da"
  view-surface: "#e2f1e9"
  active-header: "#cee4d9"
  mineral-rule: "#c2dacf"
  jade-ink: "#153e39"
  jade-muted: "#41645f"
  jade-accent: "#2f7065"
  jade-selection: "#2b665c"
  selection-text: "#ffffff"
typography:
  clock:
    fontSize: "64px"
    fontWeight: 600
  meter-value:
    fontSize: "15px"
    fontWeight: 600
  meter-label:
    fontSize: "12px"
    fontWeight: 600
rounded:
  widget: "18px"
  meter: "2px"
spacing:
  meter-gap: "8px"
  widget-inset: "14px"
components:
  status-widget:
    backgroundColor: "{colors.window-surface}"
    textColor: "{colors.jade-ink}"
    rounded: "{rounded.widget}"
    padding: "{spacing.widget-inset}"
  taskbar:
    height: "52px"
---

# Design System: Men Ngọc

## Overview

**Creative North Star: "A fractured jade ring in daylight"**

The wallpaper carries the glazed mineral colors and the fracture lines. The functional layer is lighter and quieter, with native Plasma controls.

**Key Characteristics:**
- Pale celadon with dark jade lettering.
- A cut jade ring at the right edge of the desktop.
- A bright, centered taskbar and a compact status widget.

## Colors

Use the celadon ground for the desktop, the near-white surface for window chrome, and the deeper view surface for document and file areas so app interiors read as celadon rather than white. The deeper green header distinguishes active KDE windows. Jade ink and muted jade give labels two readable levels. Dark jade selection uses white text; jade focus uses the darker outline rather than the pale ornament hues.

## Typography

Keep the user's system font. The semibold desktop clock is 64 logical pixels, live figures are 15 and labels are 12. Native panels and windows retain their Plasma text hierarchy.

## Layout

At 1536 × 864 logical pixels, place the 476-pixel clock and status widget about a third of the way down on the left. A glazed wash and faint hairlines carry the eye from the bottom-left toward the jade ring. A slim top bar stays visible. The centered 52-pixel dock fits its contents and hides when a window reaches the bottom edge.

## Elevation & Depth

The rounded panel and dock are frosted celadon glass: a vertical sheen from 52% to 30% opacity over native KWin blur at strength 15 and noise 4, so the wallpaper's jade bands show through without softening labels. A hairline `#5d8f83` edge and a white top highlight keep the glass readable over pale wallpaper. App windows use Kvantum's Jade Glaze style: near-white translucent surfaces with jade selection and accents, while text stays opaque. Widgets stay flat with thin mineral-green borders, and broad painted bands carry the visual depth within the wallpaper.

## Shapes

The clock and its analog dial sit directly on the wallpaper. An 18-pixel radius encloses the shared resource strip below. The launcher mark echoes the ring through a broken curve drawn at icon scale.

## Components

- **Status widget:** The clock opens the calendar. CPU, RAM and system-volume usage and capacity share one horizontal strip.
- **Weather widget:** Current conditions, daily range and sunrise/sunset for Hà Nội, refreshed every 30 minutes.
- **Top bar:** Holds the launcher, pager, Global Menu, system tray, clock, and Show Desktop.
- **Dock:** Holds pinned and running apps with native Plasma states.
- **Icons:** Celadon folders, Trash and network places use dark jade details; Breeze supplies app logos and file-type icons.
- **Cursors:** Dark jade pointers carry a near-white outline so they stay legible on light and dark surfaces.

## Lock and login screen

The lock screen reuses the wallpaper with a deep-jade veil from the top edge so white time and avatar text stay above 4.5:1 on the pale celadon field. The Plasma Login Manager uses a system-wide copy of the same theme, colors, icons and lock wallpaper as its fallback.

## Do's and Don'ts

- **Do** keep the strongest color and texture in the wallpaper.
- **Do** keep native Plasma controls and affordances.
- **Don't** use pale artwork greens for small functional text.
