# Languages

Sanguine speaks English, Spanish, French, German, Brazilian Portuguese, Hindi and Japanese. It follows macOS, or you can choose one in Settings.

**The six translations were drafted by a machine, and nobody who grew up with those languages has read them yet.** If something sounds wrong to you, it probably is. Fixing one line is a welcome first change.

## What is translated

The panel, the settings, the commands, the questions it asks, and what it says when something goes wrong. Apps are found by the names macOS shows you and by their English ones. Commands are found by both names too.

Still in English:

- Things you type as a sentence, such as `timer 25 min` or `30 days from now`.
- Many of the answers from the developer, network and calculator features.
- The names of emoji.
- Extensions and scripts, which speak whatever their authors wrote.

Languages written from right to left aren't supported yet.

## Fixing a translation

Each language is one file in [`languages`](../languages). On the left is the English, on the right what it becomes:

```json
"Move to Trash": "Mettre à la corbeille",
"No {1} like “{2}”": "Rien qui ressemble à « {2} »"
```

`{1}` and `{2}` stand for a name or a number. Put them wherever your language wants them, or leave one out if the sentence reads better.

To try a change without building anything, copy the file to `~/.config/sanguine/languages`, edit it there and choose *Reload Settings and Extensions*. Yours is used instead of the one that came with the app.

When it reads well, put it back in `languages`, run `sh dev/languages.sh`, and open a pull request.

## Adding a language

Copy `languages/es.json` to a file named with your language's code, such as `it.json`. Change `name` to what the language calls itself, and translate the right side of each line. Words you leave out stay in English while you work, but the tests ask for all of them before it can ship.

Keep it short and plain. Speak as one person to another, and use the words macOS uses in your language for things such as the Trash.
