---
name: upgrade-blood
description: Move Sanguine to a newer Blood compiler. Use when a new Blood release is out, or when a fix in one is needed.
---

# Upgrade Blood

Blood changes things on purpose between releases. Do this in a pull request of its own, with nothing else in it.

1. Read that release's `UPGRADE.md` and `api-diff.txt`, attached to it on GitHub. Say which entries touch this project.
2. Run `blood toolchain install X.Y.Z`, then change `toolchain` in `package.blood`.
3. Run `blood pkg lock`. The `ui` packages move with the compiler.
4. Run `sh dev/gate.sh --pictures`. Fix the first error first; later ones are often echoes. Compare the pictures with the ones from before.
5. Look for new abilities that would let a part of `native/sanguine_mac.m` go. Mention them; don't do it here.
6. Change every mention of the old version: `git grep -n 'OLD_VERSION'`. The two workflows pin Blood's action by commit, and only the maintainer changes those, so give them the new commit and tag.
7. A person runs all of `docs/CHECKING.md` before the next release. Hotkeys, focus and pasting have no other test.

If it can't be made to work, leave the pin alone, and write down what stopped it so the next try starts there.
