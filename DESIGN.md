---
name: Jade Glaze
description: A light celadon design for Fedora KDE Plasma.
colors:
  celadon-ground: "#e7f4ee"
  window-surface: "#f4fbf7"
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

# Design System: Jade Glaze

## Overview

**Creative North Star: "A fractured jade ring in daylight"**

The wallpaper carries the glazed mineral colors and the fracture lines. The functional layer is lighter and quieter, with native Plasma controls.

**Key Characteristics:**
- Pale celadon with dark jade lettering.
- A cut jade ring at the right edge of the desktop.
- A bright, centered taskbar and a compact status widget.

## Colors

Use the celadon ground for the desktop, the near-white surface for windows and the widget, and the deeper green header to distinguish active KDE windows. Jade ink and muted jade give labels two readable levels. Dark jade selection uses white text; jade focus uses the darker outline rather than the pale ornament hues.

## Typography

Keep the user's system font. The semibold desktop clock is 64 logical pixels, live figures are 15 and labels are 12. Native panels and windows retain their Plasma text hierarchy.

## Layout

At 1536 × 864 logical pixels, place the 476-pixel clock and status widget about a third of the way down on the left. A glazed wash and faint hairlines carry the eye from the bottom-left toward the jade ring. The 52-pixel taskbar fits its contents, floats centered at the bottom and stays visible over windows.

## Elevation & Depth

The rounded panel uses a translucent celadon surface and a jade outline. KWin blurs the background within the panel shape. The widgets are flat with thin mineral-green borders. Broad painted bands carry the visual depth within the wallpaper.

## Shapes

The clock and its analog dial sit directly on the wallpaper. An 18-pixel radius encloses the shared resource strip below. The launcher mark echoes the ring through a broken curve drawn at icon scale.

## Components

- **Status widget:** The clock opens the calendar. CPU, RAM and system-volume usage and capacity share one horizontal strip.
- **Taskbar:** Retains the app launcher, pager, pinned apps, system tray, clock, and Show Desktop. Running and selected apps use the native Plasma states.
- **Icons:** The Jade Glaze icon theme supplies the jade launcher and generic folder; Breeze supplies the other icons.

## Do's and Don'ts

- **Do** keep the strongest color and texture in the wallpaper.
- **Do** keep native Plasma controls and affordances.
- **Don't** use pale artwork greens for small functional text.
