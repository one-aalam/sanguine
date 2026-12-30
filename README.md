# Sanguine

[![BloodPkg](https://bloodpkg.org/badge/one-aalam/sanguine.svg)](https://bloodpkg.org/pkg/one-aalam/sanguine/)

A calm, quick launcher for the Mac. Press Option-Space, type a few letters, press Return, and you are back where you were.

![The panel](assets/panel.png)

*Sanguine* means blood-red, and also cheerful about what's coming. It is written in [Blood](https://blood-lang.org).

## What it does

- **Opens things.** Apps, files, settings pages and web addresses. It learns which one you mean, forgives slips (`soptify`) and missing accents (`cafe`), and knows what apps are for (`music`).
- **Finds what's already open.** Windows, browser tabs, bookmarks, history, and every menu item of the app in front.
- **Answers.** `18% of 4,250`, `$100 in eur`, `5 ft 11 in in cm`, `time in tokyo`, `30 days from now`, `255 in hex`, `#818cf8`. Return copies the answer.
- **Finds files** by name or by the words inside them, in your home folder, iCloud Drive and services such as Dropbox. Then opens, copies, renames or bins them.
- **Uses what's selected.** Select words in any app or files in Finder, and *Use What's Selected* offers what fits: look it up, change its case, copy the paths.
- **Keeps what you copy.** Text, links, pictures and files, with a preview. Pin what you use often, and leave out apps you'd rather it didn't watch. Off until you turn it on.
- **Saves typing.** Snippets with `{date}`, `{time}` and `{clipboard}`. Give one a shortcut such as `:sig` and it works in any app, once you turn that on. `::` finds an emoji the same way.
- **Runs the Mac.** `volume 50`, `dark mode`, `awake 2 hours`, `left half`, `split safari notes`, `kill chrome`, `port 3000`, `ping example.com`, `speed test`.
- **Minds the time.** `timer 25 min` counts down at the top of the screen. `remind me to call Mum tomorrow at 5pm` goes to Reminders. *What's Next* shows today and tomorrow.
- **Translates.** `hello in italian`, in about 185 languages.
- **Looks after space.** The biggest folders, what is safe to clear, and what starts at login. You choose each thing, and it goes to the Trash.
- **Searches the web your way.** `gh blood` searches GitHub, `w kolkata` searches Wikipedia. Add your own quicklinks.
- **Grows.** *Browse Extensions* finds more to add. Make your own in any language, with [a standard](docs/EXTENSIONS.md) and a checker that says what to fix. Themes are a small JSON file.
- **Runs your scripts.** Raycast's [script commands](docs/SCRIPTS.md) work as they are, without Raycast.
- **Speaks your language.** Spanish, French, German, Brazilian Portuguese, Hindi and Japanese, besides English. The translations are [first drafts](docs/LANGUAGES.md) and would love a reader.

On an M2 Pro, the results for each key are worked out in well under a millisecond. [Check it on your own Mac](docs/SPEED.md).

## Get it

You need an Apple silicon Mac with macOS 15 or later.

1. Download the zip from [the latest release](https://github.com/one-aalam/sanguine/releases/latest), open it, and move Sanguine to your Applications folder.
2. Open it. macOS will say it can't check it, because Sanguine doesn't have a paid Apple certificate yet. Choose **Done**.
3. In System Settings, open **Privacy & Security**, scroll down, and choose **Open Anyway**.
4. Press ⌥Space.

macOS asks this again for each new version. If you'd rather not allow it, [build it yourself](#build-it-yourself).

macOS also asks for two permissions the first time they are needed: **Accessibility**, to paste, move windows, read menus, read what you selected and expand snippets, and **Automation**, to ask other apps to do things. The calendar and Reminders ask for themselves when you first use them. Safari's bookmarks and history need **Full Disk Access**. Everything else works without them.

After an update, macOS may forget these. If pasting stops working, take Sanguine off the Accessibility list with the − button, then allow it again.

### Build it yourself

You also need Xcode's command line tools and Blood 0.0.25. It takes a minute or two.

```sh
git clone https://github.com/one-aalam/sanguine && cd sanguine
sh install.sh            # builds it and puts it in ~/Applications
sh install.sh --remove   # takes it away, and leaves your settings
```

Take away a downloaded copy first, so you don't have two.

## Keys

| Press | To |
|---|---|
| ⌥Space | show or hide it, from any app |
| ↑ ↓, or ⌃N ⌃P | move |
| ↩ | do the first thing |
| ⌘↩ | do the second thing |
| ⌘K | see everything you can do |
| ⌘1 to ⌘8 | choose a row |
| ⇧⌘C | copy |
| Esc | clear, then go back, then hide |
| ⌘, | open Settings |

To give something a short word, type the word, find the thing, press ⌘K and choose *Always Open for “…”*.

To give something keys of its own that work in any app, find it, press ⌘K, choose *Give It a Shortcut* and press them. *Use What's Selected* is a good one to start with.

## Your files

Everything is plain JSON in `~/.config/sanguine`. Copy the folder to take it all with you.

| File | Holds |
|---|---|
| `config.json` | your settings, themes, quicklinks, aliases, more hotkeys |
| `snippets.json` | your snippets |
| `themes/` | themes you add ([how to make one](docs/THEMES.md)) |
| `extensions/` | extensions you add ([how to make one](docs/EXTENSIONS.md)) |
| `scripts/` | script commands you add ([what works](docs/SCRIPTS.md)) |
| `languages/` | translations you are working on ([how](docs/LANGUAGES.md)) |
| `state/` | what it has learned (what you open, and the letters you typed to find it), running timers, exchange rates, and what you copied if you turned that on |

*Share Settings Between Macs* moves the first three into iCloud Drive. `state/` always stays on this Mac.

If a file has a mistake in it, Sanguine says where, uses defaults, and leaves the file alone. `sanguine --check` lists every mistake.

## Privacy

It has no account, no tracking and no updates of its own. This is everything that goes online:

| When | Where | What is sent |
|---|---|---|
| When you open the panel, at most every 6 hours | open.er-api.com and coingecko.com | A request for exchange rates. Turn it off in Settings |
| You press Return on a translation | mymemory.translated.net | The words to translate |
| You ask for your public address | ipify.org | Nothing but the request |
| You run a ping, lookup, trace or speed test | The address you typed, or Apple | The test itself |
| You open *Browse Extensions* | raw.githubusercontent.com | A request for the list |
| You install or update an extension | The Git address on its row, or the one you gave | The download |

Web searches open in your browser. Extensions and scripts may go online themselves, which is one reason they ask before their first run.

Clipboard history stays on your Mac, skips what password managers mark as secret, skips the apps you tell it to, and is erased when you turn it off, pinned things too. It is not encrypted. The app a copy came from is the one in front at the time, looked at about once a second.

What you select is read only when you ask, never from a password field, and forgotten when the panel closes, unless you save it. Some apps, browsers among them, don't say what is selected, so Sanguine has them copy it and then gives your clipboard back.

Snippet expansion holds only the word you are typing, only in memory, and only while you have it on.

## What to know first

- Blood is early pre-alpha. It changes between releases, so this project is pinned to 0.0.25.
- An extension or a script can do anything you can. Only allow ones you trust. Being in the directory means someone looked at that exact version, not that it is safe.
- macOS doesn't let apps switch Focus on. `dnd 2 hours` runs a Shortcut you make once, called *Sanguine Focus*, which receives the number of minutes.
- Brightness moves in the 16 steps your keyboard has, on the built-in screen.
- *Find Files* looks in your home folder, iCloud Drive and other cloud folders, not on other disks. It knows only what Spotlight knows, so files that are only online may be missing, more so by the words inside them.
- There is no volume for each app, no "free memory" button, and no automatic updates. [The decisions](docs/DECISIONS.md) say why.

## Joining in

A theme is an evening's work, and an extension can be ten lines of shell. Start with [CONTRIBUTING.md](CONTRIBUTING.md). Working with an agent? It will find [AGENTS.md](AGENTS.md) by itself.

MIT licensed.
