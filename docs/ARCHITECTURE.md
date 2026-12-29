# How it fits together

The rules know nothing about the machine. They leave work to be done in two lists, and the main loop does it.

```
item, calc, config, keys, theme, search, ext, builtin   rules and data, pure
settings   the settings screen and the welcome                pure
tool       the shape every feature has                         pure
reach, control, procs, care, money, dates, dev, translate      the features, pure
files      finding files, and what can be done with one        pure
selection  what can be done with words or files selected elsewhere   pure
directory  the list of extensions to browse, and how one is fetched   pure
scripts    reads Raycast's script commands             pure
lang       turns the English words into another language, on the way out   pure
features   joins the features together
app        the state, and `on`, which applies one message
view       draws the state
voice      what VoiceOver is told, and when                   pure
disk       reads and writes ~/.config/sanguine        needs Fs
jobs       runs another program to its end            needs Process
native     what macOS keeps for native code, in native/        needs Mac
main       the loop: window, errands, jobs
gallery    draws every screen to a picture
speed      times a keystroke; see SPEED.md
```

One turn of the loop:

1. `ui.app.Runner` turns a key into a `Msg`, and `on` changes the `State`.
2. If something outside is needed, `on` adds an `Errand` (files, clipboard, the window) or a `Job` (another program).
3. `main` does the errands and hands the jobs to four worker tasks: one for quick things, three for lookups, so a slow extension never holds up opening an app.
4. Finished jobs come back through `State.take`. Each carries the `turn` it was asked in, and late ones are dropped.

**Adding a feature:** `tool.blood` describes four functions: commands to find by name, answers while typing, a list some program makes, and how to read that program. Write the ones you need in a file of their own, then add them to `features.blood`.

**Adding a command:** add a line to `command_items`, `systems` or `tiles` in `builtin.blood`. If it does something new, add a case to `Do` and the compiler lists every place that must handle it.

**Languages:** the rules think in English. `Words.item` translates rows as they are put on screen, and never a name that belongs to the person. `languages/*.json` are built into the app by `dev/languages.sh`.

**Trust:** `native/`, `ui`, `ui.app` and `ui.desktop` contain native code and are fully trusted. Nothing typed is ever put into a script; it is passed as an argument. Extensions and scripts run as the person, after they say yes. That is a question, not a sandbox.
