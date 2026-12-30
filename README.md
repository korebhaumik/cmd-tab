<div align="center">

<img src="resources/icons/app/app.png" alt="" width="128"/>

# CmdTab

**Find the right window. Keep your flow.**<br/>
A window switcher for macOS that shows every window, not just every app.

<img src="docs/readme/window-demo.svg" alt="CmdTab showing previews of three open windows, then bringing the chosen one to the front" width="800"/>

</div>

## What it does

- **See every window.** Preview them all, including several from the same app, minimized ones and those on other Spaces.
- **Search.** Type to find a window by name.
- **Act without switching.** Close or minimize windows, and hide or quit apps, from the switcher.
- **Make it yours.** Show thumbnails, app icons or titles, and add shortcuts that filter by app, Space or screen.

| Keys | Action |
|---|---|
| <kbd>⌘</kbd> <kbd>⇥</kbd> | Open the switcher and go to the next window |
| <kbd>⇧</kbd> | Go to the previous window |
| <kbd>S</kbd> | Search |
| <kbd>W</kbd> / <kbd>M</kbd> / <kbd>F</kbd> | Close / minimize / fullscreen the window |
| <kbd>H</kbd> / <kbd>Q</kbd> | Hide / quit the app |
| <kbd>⎋</kbd> | Cancel |

Keep holding <kbd>⌘</kbd> while you use the other keys. You can change them all in Settings.

CmdTab takes over <kbd>⌘</kbd> <kbd>⇥</kbd> from macOS while it runs, and gives it back when you quit.

## Set it up on your Mac

There is no download yet, so you build it yourself. You need macOS 12 or later and [Xcode](https://developer.apple.com/xcode/).

**1. Get the code**

```sh
git clone https://github.com/korebhaumik/cmd-tab.git
cd cmd-tab
```

**2. Build it**

```sh
xcodebuild -project cmd-tab-macos.xcodeproj -scheme Release -configuration Release \
  -derivedDataPath DerivedData CODE_SIGN_IDENTITY=-
```

**3. Install and open it**

```sh
cp -R DerivedData/Build/Products/Release/CmdTab.app /Applications/
open /Applications/CmdTab.app
```

**4. Allow access.** CmdTab asks for two permissions in System Settings:

- **Accessibility**, to switch windows.
- **Screen Recording**, to show previews. You can skip this one.

If you use AltTab, quit it first. It can switch the macOS <kbd>⌘</kbd> <kbd>⇥</kbd> back on.

macOS may ask for the permissions again after each rebuild. [Contributing](docs/contributing.md) explains how to avoid that with a local certificate, and how the code is organized.

## Credits

CmdTab is a modified version of [AltTab](https://github.com/lwouis/alt-tab-macos) by lwouis and [contributors](docs/contributors.md), under the [GPL-3.0 licence](LICENCE.md).
