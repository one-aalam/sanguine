# Releasing

A pull request prepares the version, a tag builds it, and a person publishes it.

1. Merge the release pull request (the `release` skill in `.agents/skills` prepares one).
2. Run `sh install.sh` from `main` and go through [CHECKING.md](CHECKING.md).
3. Tag it:

   ```sh
   git tag "v$(sh dev/version.sh)" && git push origin "v$(sh dev/version.sh)"
   ```

4. The *Release* workflow builds, signs and leaves a **draft**. Download its zip in a browser, open the app, and press ⌥Space.
5. Publish the draft.
6. Copy the release's `sanguine.rb` to `Casks/` in your Homebrew tap (a repository named `homebrew-tap`). People then install with `brew install --cask one-aalam/tap/sanguine`.

To try the workflow without releasing anything, run it by hand from the Actions page.

## Signing, once

macOS refuses to open a downloaded app that Apple hasn't checked. This needs a paid [Apple Developer](https://developer.apple.com/programs/) membership. Until it's set up, releases are marked as pre-releases and have no cask, and people build from source.

In the repository's settings, make an environment named `release`, let only `v*` tags use it, and add:

| Secret | What it is |
|---|---|
| `APPLE_CERTIFICATE_P12` | A *Developer ID Application* certificate and its key, exported from Keychain Access, then `base64 -i file.p12` |
| `APPLE_CERTIFICATE_PASSWORD` | The password chosen while exporting |
| `APPLE_NOTARY_KEY` | The text of an App Store Connect API key (`.p8`) with the Developer role |
| `APPLE_NOTARY_KEY_ID`, `APPLE_NOTARY_ISSUER` | Shown beside that key |

Signing brings one more thing people will notice: macOS remembers their permissions from one version to the next.

## If it goes wrong

- **Before publishing:** delete the draft and the tag, fix it, and tag again.
- **After publishing:** leave it. Fix it in a new version. Someone may already have the old one, and its checksum is in the cask.
