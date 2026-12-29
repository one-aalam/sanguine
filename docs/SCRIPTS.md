# Script commands

A script command is one file, in any language, with a few lines at the top that say what to call it. Raycast made the format, and there are hundreds to borrow in [its collection](https://github.com/raycast/script-commands). Sanguine reads the same files, and you don't need Raycast.

```sh
#!/bin/bash
# @raycast.schemaVersion 1
# @raycast.title Say Hello
# @raycast.mode compact
# @raycast.argument1 { "type": "text", "placeholder": "Name" }

echo "Hello, $1"
```

1. Put it in `~/.config/sanguine/scripts`, or in a folder inside that one.
2. Choose *Reload Settings and Extensions*.
3. Type its title. The first time, Sanguine asks whether scripts may run at all.

**That one yes covers every script in your folders, now and later.** A script can do anything you can, so read one before you put it there.

If you already have a folder of scripts, name it in `config.json` instead of moving it:

```json
{ "script_folders": ["~/Code/scripts"] }
```

When a script doesn't show up, look in *Extensions* or run `sanguine --check`. Both say which line it is missing.

## What it reads

| Line | What it does |
|---|---|
| `schemaVersion` | Has to be 1 |
| `title` | The name to type |
| `mode` | Where its words go. `fullOutput` shows them all, `compact` shows the last line, `silent` closes the panel and sends the last line as a notification, `inline` shows the first line |
| `packageName` | The group shown beside the title. Without one, the folder's name |
| `icon` | An emoji |
| `description` | Read, but not shown yet |
| `argument1` to `argument3` | Asked for one at a time. `text`, `password` and `dropdown`, with `optional` and `percentEncoded` |
| `needsConfirmation` | Asks once more before it runs |
| `currentDirectoryPath` | The folder it runs in. Without one, the folder the script is in |

What you type reaches the script as an argument, exactly as typed. It is never put into a command line.

## What is different from Raycast

- An `inline` script runs when you choose it. It doesn't refresh by itself, so `refreshTime` only says that it is one.
- Icons that are pictures aren't shown, because many are on the web and nothing is fetched unasked. You see a terminal symbol instead.
- A `password` can be read on the screen as you type it. Sanguine doesn't keep it.
- A script is stopped after two minutes.
- Colors in the output are left out.
- Scripts are looked for in your folders and one level of folders inside them.

For a list you can search, or several actions on a row, make [an extension](EXTENSIONS.md) instead.
