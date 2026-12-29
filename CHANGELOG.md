# Changelog

## Unreleased

## 0.5.0

More to add, and more people it works for.

- **VoiceOver reads the panel.** It says the first result once you pause, each row as you reach it, the actions, the questions and the messages. Every button has a name.
- **Browse Extensions.** A directory of extensions to look through, install and update from inside Sanguine. Each one comes from its own Git repository at an exact version that someone looked at. Nothing runs until you allow it, and an update asks again.
- **Raycast's script commands work.** Put them in `~/.config/sanguine/scripts`, or point to the folder you have. [What is the same and what isn't](https://github.com/one-aalam/sanguine/blob/main/docs/SCRIPTS.md).
- **Six more languages:** Spanish, French, German, Brazilian Portuguese, Hindi and Japanese. It follows macOS, or you can choose in Settings. They are first drafts by a machine, and [corrections are very welcome](https://github.com/one-aalam/sanguine/blob/main/docs/LANGUAGES.md). Typed sentences such as `timer 25 min`, and many answers, are still in English.
- **Apps are found by the name your Mac shows**, as well as by their English one.
- **A speed test anyone can run:** `sanguine speed`. [What it times, and what we found](https://github.com/one-aalam/sanguine/blob/main/docs/SPEED.md).
- Extensions can be moved to the Trash from the *Extensions* list.

## 0.4.0

Doing more with what is already in front of you.

- **Use What's Selected.** Select words in any app, and look them up, save them as a snippet, change their case, join their lines or count them. Select files in Finder, and copy their paths, rename one, open them or put them in the Trash. Give it a shortcut and it is one press away.
- **Shortcuts are pressed, not typed.** Press ⌘K on anything in the list, choose *Give It a Shortcut*, and press the keys. The row shows them from then on. The shortcut that opens Sanguine is set the same way.
- **Search inside files**, by the words in them. It is also the last row when you look for a file by name.
- **More to do with a file you find:** copy it, rename it, or move it to the Trash.
- **Dropbox, Google Drive and OneDrive** are looked through too, when they keep their files where macOS puts them and Spotlight knows them.
- **Pin something you copied**, and it stays at the top, even after you clear the rest. Clipboard History also says which app each thing came from, and can leave an app out from then on.

## 0.3.1

Fixes to finding things.

- **It keeps to what you choose.** Pick Visual Studio Code after typing `code`, and it comes first the next time you type `code`, even if you also have Codex. A name typed out in full, such as `notes`, stays first until you use the other one more. An alias still beats both.
- **It no longer forgets everything at once.** After 600 different searches, all your choices were dropped. Now only the least useful one makes way for a new one. What it has already learned is kept.
- **Accents are optional.** `cafe` finds Café and `resume` finds Résumé Maker, in apps, settings, snippets, emoji and what you copied. Typing the accents still works.
- **Finding files includes iCloud Drive**, which was left out, and says so: *iCloud Drive/Work*. Folders of your own called Library are searched too.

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
