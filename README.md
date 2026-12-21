# Windows XP 2024 – Taskbar Theme

A Windows 11 taskbar theme that recreates the look of the [**"Windows XP 2024"** concept video](https://www.youtube.com/watch?v=YLFUl9MW_Ks) by designer [**AR 4789**](https://www.youtube.com/@AbdiRPC4789), built for the [Windows 11 Taskbar Styler](https://windhawk.net/mods/windows-11-taskbar-styler) mod in [Windhawk](https://windhawk.net).

> Made by Ash ([AshJam](https://jamshark.co.uk)). Free to use. If it brightens up your desktop, you can [buy me a coffee](https://buymeacoffee.com/ashjam) ☕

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
install.bat               Installer (images, settings, clipboard)
uninstall.bat             Restores your previous settings and removes C:\XP2024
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

## Requirements

- Windows 11
- [Windhawk](https://windhawk.net) (free)

## Quick install

1. Download or clone this repo and open the folder.
2. Double-click **`install.bat`** and follow the prompts. It will:
   - ask whether you want the **Light** or **Dark** version
   - copy the Start button images to `C:\XP2024\`
   - back up your current taskbar settings (so `uninstall.bat` can restore them)
   - set the taskbar alignment to **Left**, and offer to switch Windows to **Dark** mode
   - check for Windhawk (and open windhawk.net if it's missing) and warn you if Start11 is installed
   - copy the theme config to your clipboard and restart Explorer
3. Finish in Windhawk:
   1. Install the **Windows 11 Taskbar Styler** mod (Explore tab, search "Taskbar Styler").
   2. Click **Details**, then the **Settings** tab.
   3. Turn on **Textual mode**.
   4. Clear the text box, press **Ctrl+V**, then **Save settings**.

The taskbar updates as soon as you save.

### Switching between Light and Dark

Paste the other config from the `config/` folder into the Taskbar Styler's text box, or run `install.bat` again and pick the other option (your original settings backup is kept).

### If you use Start11

Turn off **"Let Start11 enhance the taskbar"** in Start11, or the two will clash.

## Uninstall

1. In Windhawk, turn off the **Windows 11 Taskbar Styler** mod (or clear its settings and save).
2. Double-click **`uninstall.bat`**. It restores your previous taskbar alignment and light/dark setting, deletes `C:\XP2024\` and restarts Explorer.

## Manual install

If you'd rather not run a script:

1. Install [Windhawk](https://windhawk.net) and the **Windows 11 Taskbar Styler** mod.
2. Copy the four `start-*.png` images from `assets/` into `C:\XP2024\`. To use another location, change the `StartPill`, `StartHover` and `StartPressed` constants at the top of the config.
3. In Windows Settings:
   - **Personalisation → Taskbar → Taskbar behaviours → Taskbar alignment:** Left
   - **Personalisation → Colours → Choose your mode:** Custom, with **Windows mode:** Dark
4. Paste the config for the variant you want into the Taskbar Styler's **Textual mode** and save, as in the quick install.

## Troubleshooting

- **Start button shows old images after an update:** restart **Windows Explorer** from Task Manager. Windows caches images that are already on screen.
- **Start button is blank:** check the four `start-*.png` files are in `C:\XP2024\`.
- **Nothing changes after saving in Windhawk:** make sure the mod's toggle is on and Textual mode was on when you pasted.

## Known limitations

- The concept video's taskbar is taller than the Windows 11 default (48 px), so the flag and label appear slightly smaller. The [Taskbar height and icon size](https://windhawk.net/mods/taskbar-icon-size) mod can increase the height.
- The Taskbar Styler can't switch variants automatically with Windows' light/dark mode.
- Taskbar only: the Start menu, window frames, File Explorer and Settings aren't themed by this repo (yet).

## Credits

- **Concept design:** AR 4789, ["Windows XP 2024"](https://www.youtube.com/watch?v=YLFUl9MW_Ks) on YouTube (January 2024). This is a fan recreation and isn't affiliated with the designer or with Microsoft.
- **Base theme and element targets:** the WinXP theme by m417z in [ramensoftware/windows-11-taskbar-styling-guide](https://github.com/ramensoftware/windows-11-taskbar-styling-guide).
- **XP flag in the Start button:** "Unofficial Windows logo variant – 2002–2012 (Multicolored)" by Codename Lisa, from [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Unofficial_Windows_logo_variant_-_2002%E2%80%932012_(Multicolored).svg).
- Windows and the Windows logo are trademarks of Microsoft Corporation.
