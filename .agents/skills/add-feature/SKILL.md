---
name: add-feature
description: Add something new that people can type or find in Sanguine, such as a command, an instant answer or a list. Use for any feature request or issue that asks Sanguine to do more.
---

# Add a feature

## 1. Settle what it is

Write these five answers down before any code. If the issue doesn't settle one, take the smallest reading and say which you took.

1. What does someone type? Give three phrasings, one of them sloppy.
2. What does the first row say, and what does Return do?
3. What does it look like when it finds nothing, fails, or takes ten seconds?
4. What leaves the Mac, if anything? Which permission does macOS ask for?
5. Would most people use it most weeks? If not, build an extension in `examples/extensions` instead and stop here.

## 2. Pick the smallest shape

| It is | Do this |
|---|---|
| One more command that runs a program | A line in `src/builtin.blood` |
| One more unit, city, currency or app word | A line in the table it belongs to, and its test |
| An answer worked out from the words alone | `x_now` |
| A list some program has to make | `x_source` and `x_read` |

A new area gets `src/x.blood` and `src/x_tests.blood`, with functions as `src/tool.blood` describes them. Join it in `src/features.blood`, in all four places it applies. Names in Blood are shared across the whole namespace, so start private helpers with `x_`.

## 3. Test first

- In `src/x_tests.blood`: the phrasings, the failure, and a test that odd input can't stop the launcher. Copy the shape from `src/care_tests.blood`.
- In `src/app_tests.blood`: add your phrases to the test called *the phrases people will try first give a sensible first row, once each*. It also catches a row that appears twice.
- New list ids go in *every built in list opens, and copes with a program that says nothing or fails*.

## 4. Things that go wrong

- `$` in a Blood string is `$$`. Shell scripts are full of them.
- Use full paths such as `/usr/bin/curl`. An app started from Finder has almost no `PATH`.
- A program that asks for permission can wait a minute. Set `timeout_ms` to match.
- Item ids of things that hold private words must not contain them. Use a number or a hash.
- An item whose words change as you type keeps the same id, or it can't be pinned.

## 5. Finish

Add a scene to `src/gallery.blood`, run `sh dev/gate.sh --pictures` and look at the new picture. Update the README if people should know, its privacy table if anything goes online, `CHANGELOG.md`, and `docs/CHECKING.md` for whatever only a real Mac can prove. List that last part in your summary.
