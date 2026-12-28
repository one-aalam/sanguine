# Making an extension

An extension is a folder with two things in it: `extension.json`, and a program in any language. Sanguine starts the program, reads one JSON reply from what it prints, and shows it. Nothing keeps running afterwards, so an extension nobody is using costs nothing.

## The quick way

Open Sanguine, type *create extension*, and give it a name. You get a folder that already works, open in Finder. Change `main.sh`, run the command again, and you see the change. After editing `extension.json`, choose *Reload Settings and Extensions*.

## extension.json

```json
{
  "protocol": 1,
  "name": "Ports",
  "description": "See which programs are listening",
  "author": "You",
  "version": "0.1.0",
  "icon": "network",
  "run": ["/usr/bin/python3", "./main.py"],
  "commands": [
    { "id": "list", "title": "Listening Ports", "keywords": "localhost server" }
  ]
}
```

- `run` is the program and its first arguments. Parts that start with `./` are inside your folder, which is also where the program starts.
- `icon` is an [SF Symbol](https://developer.apple.com/sf-symbols/) name or an emoji.
- The folder's name is the extension's id: letters, digits, `-` and `_`.

Each command has an `id` and a `title`, and may have `subtitle`, `icon`, `keywords`, `timeout_ms` (5000 unless you say, 60000 at most) and `view`:

| `view` | Runs | Good for |
|---|---|---|
| `list` (the default) | once when opened; Sanguine does the filtering | things you already have |
| `search` | again each time typing pauses | things you must look up |
| `action` | once, and shows no list | doing one thing |

The last rows of a `list` are shown at once the next time it opens, while it runs again.

## The request

One argument, after those in `run`:

```json
{ "protocol": 1, "command": "list", "query": "", "action": "" }
```

`query` is what has been typed. `action` is the value of the `run` action that was chosen, if one was.

## The reply

Print one JSON object:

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
        { "title": "Stop It", "type": "run", "value": "stop:8123" }
      ]
    }
  ],
  "message": "A short line for the foot of the panel",
  "error": ""
}
```

Only `title` is needed. The first action is Return and the second is ⌘Return. Up to 500 rows are shown.

| `type` | Does |
|---|---|
| `open` | opens a file or app by path |
| `url` | opens an address |
| `copy`, `paste` | puts text on the clipboard, or into the app behind |
| `reveal` | shows a file in Finder |
| `run` | starts your program again, with `value` as `action` |

When something goes wrong, print `{"error": "Sign in first."}` and Sanguine shows your words. A program that exits with an error has the first line of its error output shown.

## Try it by hand

```sh
python3 main.py '{"protocol":1,"command":"list","query":"","action":""}'
```

## Manners

- Answer in under a tenth of a second if you can. Above a second, use `list` and keep a cache.
- Say in `description` if you send anything over the network.
- Never put a password or key in a reply, or in `extension.json`. Other programs can see the request, so secrets don't belong there either. Read them from the Keychain.
- Write errors that say what to do next.

## Sharing it

Put the folder in a public Git repository named `sanguine-something`. People choose *Install Extension from Git* and paste its https address. Nothing of yours runs until they allow it.

## What won't change

Within protocol 1, fields may be added but not removed or given a new meaning. Unknown fields and unknown action types are ignored, so newer extensions mostly work in older launchers. If protocol 2 is ever needed, launchers will say so plainly instead of guessing.
