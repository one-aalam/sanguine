# Changelog

## Unreleased

## 0.3.0

The first version you can download. Until now you had to build it.

- **Emoji in a grid**, by group, with the ones you used last on top. Arrows go every way, and the foot names the one you're on.
- **Extensions**, a new screen: what is installed, what needs fixing, and a way to stop allowing one.
- **Clearer permission:** before you allow an extension, it can say which sites it goes to. If it needs a program you don't have, Sanguine tells you how to get it.
- **A new icon:** a slice of blood orange, in the Dock and in the menu bar.

For people who make extensions:

- There is now [a standard](https://github.com/one-aalam/sanguine/blob/main/docs/EXTENSIONS.md), and `sanguine check` says what to fix.
- *Create Extension* starts from a safer example, with a README and a guide for coding agents.
- An extension no longer loads if `timeout_ms` is outside 200 to 60000, or if `run` names a file that isn't there.

## 0.2.0

- **Find more:** open windows, browser tabs, bookmarks, history and the menus of the app in front. Search forgives slips and knows what apps are for.
- **Answer more:** 100 currencies and coins, 30 kinds of unit, time in 154 cities, dates, colors, encodings, and translation in about 185 languages.
- **Do more:** exact volume, brightness, keep awake, windows side by side, stopping programs and ports, network checks, space, clean-up, startup items, calendar, Reminders, Shortcuts, and timers with a countdown.
- **Keep more:** pictures and files in clipboard history, and previews. Pasting gives your clipboard back.
- **Snippets in any app**, off until you turn them on.
- **Settings and a welcome**, a menu bar icon, starting at login from Settings, and settings shared through iCloud Drive.
- ⌘, now opens Settings. `install.sh --login` is gone; use *Start at Login* instead.

## 0.1.0

The first version: apps, files, settings, sums, clipboard history, snippets, quicklinks, emoji, window tiling, system commands, extensions and themes.
