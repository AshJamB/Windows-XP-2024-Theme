# Windows XP 2024 – Taskbar Theme

A Windows 11 taskbar theme that recreates the look of the **"Windows XP 2024 Edition"** concept video by designer **AR 4789**, built for the [Windows 11 Taskbar Styler](https://windhawk.net/mods/windows-11-taskbar-styler) mod in [Windhawk](https://windhawk.net).

Comes in two variants, both matched to colours sampled from the concept video:

| Variant | Taskbar | Start button | Search box |
|---|---|---|---|
| **Light** | Flat XP blue with a soft top highlight | Green pill | Translucent white |
| **Dark** | Near-black with a grey top edge | Deep blue pill | Translucent grey |

![Start button states](preview/start-button-states.png)

*Start button in normal, hover and pressed states (top: light, bottom: dark).*

## What it changes

- Taskbar background colour and gradient
- Start button: full-height pill flush to the left edge, with the XP flag and "Start" label, plus hover glow and pressed/open shading
- Search box: rounded pill, "Search anything" placeholder, search highlight image hidden
- Open apps: subtle rounded highlight on the active app, white running indicator
- Clock, date, tray and label text forced to white

## Repository layout

```
assets/
  start-pill.png          Start button, light variant (green)
  start-pill-dark.png     Start button, dark variant (blue)
  start-hover.png         Hover overlay (shared by both variants)
  start-pressed.png       Pressed / Start-menu-open overlay (shared)
  xp-flag.png             Source flag used to build the Start pills (not needed at runtime)
config/
  XP2024-taskbar.yaml       Taskbar Styler config, light variant
  XP2024-taskbar-dark.yaml  Taskbar Styler config, dark variant
preview/
  start-button-states.png
```

## Installation

1. Install [Windhawk](https://windhawk.net) and the **Windows 11 Taskbar Styler** mod.
2. Copy the four `start-*.png` images from `assets/` into `C:\XP2024\`. The configs expect them there; to use another location, change the `StartPill`, `StartHover` and `StartPressed` constants at the top of the config.
3. In Windows Settings:
   - **Personalisation → Taskbar → Taskbar behaviours → Taskbar alignment:** Left
   - **Personalisation → Colours → Choose your mode:** Custom, with **Windows mode:** Dark
4. If Start11 is installed, turn off **"Let Start11 enhance the taskbar"** so it doesn't conflict.
5. In Windhawk, open **Windows 11 Taskbar Styler → Details → Settings**, switch on **Textual mode**, paste in the contents of the config for the variant you want, and click **Save settings**.

To switch variants, paste the other config in place of the current one.

If the Start button still shows old images after updating them, restart **Windows Explorer** from Task Manager (Windows caches images that are already on screen).

## Known limitations

- The concept video's taskbar is taller than the Windows 11 default (48 px), so the flag and label appear slightly smaller. The [Taskbar height and icon size](https://windhawk.net/mods/taskbar-icon-size) mod can increase the height.
- The Taskbar Styler can't switch variants automatically with Windows' light/dark mode.
- Taskbar only: the Start menu, window frames, File Explorer and Settings aren't themed by this repo (yet).

## Credits

- **Concept design:** AR 4789, "Windows XP 2024 Edition" (YouTube). This is a fan recreation and isn't affiliated with the designer or with Microsoft.
- **Base theme and element targets:** the WinXP theme by m417z in [ramensoftware/windows-11-taskbar-styling-guide](https://github.com/ramensoftware/windows-11-taskbar-styling-guide).
- **XP flag in the Start button:** "Unofficial Windows logo variant – 2002–2012 (Multicolored)" by Codename Lisa, from [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Unofficial_Windows_logo_variant_-_2002%E2%80%932012_(Multicolored).svg).
- Windows and the Windows logo are trademarks of Microsoft Corporation.
