
---

**To open it the first time:** Sanguine doesn't have a paid Apple certificate yet, so macOS stops it once.

1. Unzip it and move Sanguine to your Applications folder.
2. Open it, and choose **Done** when macOS says it can't check it.
3. In System Settings, open **Privacy & Security**, scroll down, and choose **Open Anyway**.

It needs an Apple silicon Mac with macOS 15 or later. If you're updating, macOS may ask for Accessibility again: take Sanguine off that list first, then allow it.

To check that this file was built from this repository, run `gh attestation verify` on the zip with `--repo one-aalam/sanguine`. Or [build it yourself](https://github.com/one-aalam/sanguine#build-it-yourself).
