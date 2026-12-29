# Making an extension

An extension is a folder with two things in it: `extension.json`, and a program in any language. Sanguine starts the program, reads one JSON reply from what it prints, and shows it. Nothing keeps running afterwards, so an extension nobody is using costs nothing.

This page is also the standard. Sanguine enforces what [must](#the-rules) hold, and `sanguine check` tells you about the rest before your users do.

## The quick way

1. Open Sanguine, type *create extension*, and give it a name. You get a folder that already works, open in Finder.
2. Change `main.sh`, run the command again, and you see the change. After editing `extension.json`, choose *Reload Settings and Extensions*.
3. Check it, from inside the folder:

   ```sh
   /Applications/Sanguine.app/Contents/MacOS/sanguine check . --run
   ```

   If you built Sanguine yourself, it is in `~/Applications` instead.

When something doesn't show up, type *extensions* in Sanguine. The list says what is wrong with each one, including what was wrong with its last answer.

## extension.json

```json
{
  "$schema": "https://raw.githubusercontent.com/one-aalam/sanguine/main/docs/schema/extension.schema.json",
  "protocol": 1,
  "name": "Weather",
  "description": "The forecast for a place you type",
  "author": "You",
  "version": "0.1.0",
  "icon": "cloud.sun",
  "run": ["/usr/bin/python3", "./main.py"],
  "commands": [
    { "id": "find", "title": "Weather", "view": "search", "keywords": "forecast rain" }
  ],
  "needs": [],
  "online": ["api.example.com"]
}
```

`$schema` makes most editors complete the fields and underline mistakes as you type.

| Field | Says |
|---|---|
| `run` | The program and its first arguments. Parts that start with `./` are inside your folder, which is also where the program starts |
| `icon` | An [SF Symbol](https://developer.apple.com/sf-symbols/) name or an emoji |
| `needs` | Programs it can't work without that don't come with macOS: `[{ "program": "ffmpeg", "get": "brew install ffmpeg" }]`. Someone who doesn't have one is told how to get it, instead of seeing an error |
| `online` | The hosts it talks to. People see them before they allow it. Sanguine can't enforce this, so be honest |

The folder's name is the extension's id.

Each command has an `id` and a `title`, and may have `subtitle`, `icon`, `keywords`, `timeout_ms` (5000 unless you say) and `view`:

| `view` | Runs | Good for |
|---|---|---|
| `list` (the default) | once when opened; Sanguine does the filtering | things you already have |
| `search` | again each time typing pauses | things you must look up |
| `action` | once, and shows no list | doing one thing |

The last rows of a `list` are shown at once the next time it opens, while it runs again.

## The request

One argument, after those in `run`:

```json
{ "protocol": 1, "command": "find", "query": "kolkata", "action": "" }
```

`query` is what has been typed. `action` is the value of the `run` action that was chosen, if one was.

## The reply

Print one JSON object, and nothing else:

```json
{
  "items": [
    {
      "id": "3000",
      "title": "3000",
      "subtitle": "node",
      "accessory": "pid 8123",
      "icon": "network",
      "keywords": "server",
      "detail": "Longer text for the reading pane",
      "actions": [
        { "title": "Open in Browser", "type": "url", "value": "http://localhost:3000" },
        { "title": "Stop It", "type": "run", "value": "stop:8123", "confirm": true }
      ]
    }
  ],
  "message": "A short line for the foot of the panel",
  "error": ""
}
```

Only `title` is needed. The first action is Return and the second is ⌘Return. With nothing to list, print `{"items": []}`.

| `type` | Does | `value` |
|---|---|---|
| `open` | opens a file or app | a full path |
| `reveal` | shows a file in Finder | a full path |
| `url` | opens an address | `https://…`, or an app's own scheme |
| `copy`, `paste` | puts text on the clipboard, or into the app behind | the text |
| `run` | starts your program again | what it gets as `action` |

`"confirm": true` asks once more before doing it.

When something goes wrong, print `{"error": "Sign in first."}` and Sanguine shows your words. Say what to do next. A program that exits with an error has the line that says what happened shown instead.

The shape is in [`schema/reply.schema.json`](schema/reply.schema.json).

## The rules

`sanguine check FOLDER` holds a folder to these. It only reads files. With `--run` it also starts your lists and searches, but never an `action`. It tries a search with quotes, backslashes and `$(x)` in it, since that is where most of them break.

**These must hold.** A folder that breaks one of the first seven isn't loaded, or shouldn't be shared. A row or action that breaks one of the last three isn't shown.

| Rule | Must hold |
|---|---|
| `manifest` | `extension.json` is JSON with a name, what to run, and at least one command with a title |
| `protocol` | It asks for a protocol this Sanguine speaks |
| `plain-ids` | The folder and every command have an id of letters, digits, `-` and `_`, and no two commands share one |
| `run-inside` | What `run` names with `./` is in the folder. If the program itself is one, it may be run (`chmod +x`) |
| `timeout` | `timeout_ms` is between 200 and 60000 |
| `online-hosts` | `online` lists plain host names, with no `https://` or path |
| `no-secrets` | No password or key is in the folder. This one is found by `check`, not when loading |
| `reply` | The reply is one JSON object with nothing printed around it, and the program ends without an error |
| `row-title` | Every row has a title |
| `action` | Every action has a title, a known type, and a value that type can use |

**These should hold.** Sanguine works without them, and the people using your extension will notice.

| Rule | Should hold | Because |
|---|---|---|
| `known-fields` | Every field is one the standard has | `timeout` does nothing; `timeout_ms` does |
| `described` | `description`, `author` and a version of three numbers | People decide from these whether to allow it |
| `readme` | There is a `README.md` | Someone will want to know what to type |
| `any-mac` | No path that only your Mac has, such as `/opt/homebrew` | Bare names are found wherever Homebrew put them |
| `says-needs` | Programs that don't come with macOS are in `needs` | “Needs ffmpeg” beats “No such file or directory” |
| `says-online` | If it goes online, `online` says where | It is asked before anything runs |
| `safe-json` | JSON comes from a library, or from `jq` in a shell script | One file with a quote in its name breaks joined strings |
| `row-id` | Every row has an id of its own that stays the same | Pins and what was chosen are remembered by it |
| `asks-first` | An action that can lose something has `confirm` | Return is easy to press |
| `row-count` | At most 500 rows | The rest aren't shown |
| `quick` | An answer within a second | Use `list` and keep a cache if you can't |

`--strict` makes the second table count as failures too. Use it before sharing, and in your own CI. `sanguine check --rules` prints both.

## Writing JSON safely

- **Python, JavaScript, Ruby, Swift:** use the JSON library that comes with it.
- **Shell:** use `/usr/bin/jq`, which comes with macOS 15. `jq -n --arg name "$name" '{ items: [{ title: $name }] }'` is right whatever is in the name.
- Print notes to yourself to standard error. `echo "got here" >&2` is fine; `echo "got here"` breaks the reply.

## Try it by hand

```sh
sh main.sh '{"protocol":1,"command":"hello","query":"","action":""}'
```

## Secrets

Never put a password or key in the folder or a reply. Other programs can see the request, so secrets don't belong there either. Read them from the Keychain:

```sh
/usr/bin/security find-generic-password -s my-extension -w
```

## Keeping it working

- Don't rename a command's `id`, or the folder. Pins, aliases and permission are remembered by them.
- Raise `version` with each change people can see.
- Keep the check in the way: `AGENTS.md`, which *Create Extension* writes for you, tells coding agents to run it after every change.

## Sharing it

1. `sanguine check . --run --strict` says *Nothing to fix*.
2. Put the folder in a public Git repository named `sanguine-something`.
3. People choose *Install Extension from Git* and paste its https address. If it can't be used on their Mac, they are told why. Nothing of yours runs until they allow it.

### Getting it listed

*Browse Extensions* shows the ones in [`directory/extensions.json`](../directory/extensions.json). To add yours, open a pull request with one more entry, in order of `id`:

```json
{
  "id": "tides",
  "name": "Tides",
  "description": "High and low water near you",
  "author": "You",
  "version": "1.0.0",
  "icon": "water.waves",
  "keywords": "sea beach",
  "git": "https://github.com/you/sanguine-tides",
  "commit": "all 40 letters and digits of the commit",
  "online": ["api.example.com"]
}
```

- `id` is the name its folder gets. `path` says which folder of the repository it is in, if not the top one. `needs` is the same as in `extension.json`.
- `commit` is what people get: that exact one, whatever happens to the branch later. To send out a new version, change `commit` and `version` in another pull request. People then see *Update* beside it.
- `sanguine check --directory directory/extensions.json` says what is wrong with the list.
- To see your entry in the app first, set `"directory": "/full/path/to/extensions.json"` in `config.json` and reload.

Someone reads what is at that commit before it is listed. That catches carelessness, not every bad intention, and each person is still asked before anything runs. To leave the directory, take your entry out. Those who have it keep it.

Anyone can keep a directory of their own, for a team say. It is the same file at any https address, named in `directory` in `config.json`.

The examples in [`examples/extensions`](../examples/extensions) pass the strict check, and stay that way: the gate runs it.

## What won't change

Within protocol 1, fields may be added but not removed or given a new meaning. Sanguine ignores fields and action types it doesn't know, so newer extensions mostly work in older launchers. If protocol 2 is ever needed, launchers will say so plainly instead of guessing.
