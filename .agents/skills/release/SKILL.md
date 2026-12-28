---
name: release
description: Prepare a Sanguine release for the maintainer to publish. Use when asked to cut, prepare or ship a version.
---

# Prepare a release

You prepare it. The maintainer pushes the tag and publishes. `docs/RELEASING.md` has the whole path.

1. Pick the number. Until 1.0, a new ability raises the middle number and a fix raises the last.
2. Rename *Unreleased* in `CHANGELOG.md` to that number. Rewrite it for someone who has never seen the code: what they can do now, then what changed under them. Leave out work they can't notice.
3. Put the same number in `package.blood` and `src/main.blood`. `sh dev/version.sh` checks that all three agree.
4. Run `sh dev/gate.sh --pictures`, look at the pictures, and replace `assets/panel.png` if the panel looks different now.
5. List what in `docs/CHECKING.md` this release touches, for a person to try on a real Mac.
6. Open a pull request with those changes only, and stop.

Never push a tag, publish a draft, move a tag, or replace a file in a release that is out. A bad release is followed by a new one.
