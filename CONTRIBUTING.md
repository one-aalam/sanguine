# Joining in

Thank you for looking. Small, finished things are the most welcome.

**A first change you can finish in an evening**

- A theme: one JSON file in `examples/themes`. See [docs/THEMES.md](docs/THEMES.md).
- An extension: a folder in `examples/extensions`. See [docs/EXTENSIONS.md](docs/EXTENSIONS.md). The gate holds it to the strict check.
- A translation: read one of the files in `languages` in a language you grew up with, and fix what sounds wrong. See [docs/LANGUAGES.md](docs/LANGUAGES.md).
- Your extension in the directory: one entry in `directory/extensions.json`. See [Getting it listed](docs/EXTENSIONS.md#getting-it-listed).
- A unit or a settings page: one line in `src/calc.blood` or `src/builtin.blood`, and a line in its test.

**Setting up**

You need Blood 0.0.25. Then:

```sh
sh dev/mac-loop.sh
```

It checks, tests and builds each time you save, and draws the panel to `.dev/panel.png`. `blood run sanguine.gallery.main -- FOLDER` draws every screen.

**With an agent**

Open this folder in the agent you like. [AGENTS.md](AGENTS.md) tells it where things are and what this project promises, and `.agents/skills` has steps for the common jobs. "Add a feature: …" is enough to start. You are still the author: read it, try it, and say in the pull request what nobody has tried.

**Before you open a pull request**

`sh dev/gate.sh` should pass. CI runs the same script. New behavior starts with a test whose name is a plain sentence. If you chose between two real alternatives, add a line to [docs/DECISIONS.md](docs/DECISIONS.md).

A feature belongs in Sanguine itself if most people would use it most weeks. Otherwise it is probably a fine extension.

Be kind. Assume the other person means well and is short of time.
