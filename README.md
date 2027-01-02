# homebrew-tap

[John Athan](https://github.com/john-athan)'s personal Homebrew tap.

```bash
brew install john-athan/tap/<formula>
```

## Formulae

<!-- formulae: written by tools/readme.py -->

| Formula | What it is |
|---|---|
| [`linkrouter`](https://github.com/john-athan/linkrouter) | Default browser that picks the browser and profile by the folder you clicked in |
| [`monet`](https://github.com/john-athan/monet) | Menu bar agent and local file viewer for a self-hosted Monet photo library |
| [`sesam`](https://github.com/john-athan/sesam) | One search bar over 1Password, KeePassXC and the Apple Keychain |
| [`sucher`](https://github.com/john-athan/sucher) | Fast terminal viewer and browser for markdown, sheets, PDF, images, video |
| [`taurine`](https://github.com/john-athan/taurine) | Keep your Mac awake, with a reason (menu bar caffeine tool) |

```bash
brew install john-athan/tap/linkrouter
brew install john-athan/tap/monet
brew install john-athan/tap/sesam
brew install john-athan/tap/sucher
brew install john-athan/tap/taurine
```

<!-- /formulae -->

The Mac apps (`taurine`, `sesam`, `linkrouter`, `monet`) build into the Cellar. Run
`<name>-install` once after each install and upgrade: it copies the app to
`/Applications` and signs it with a certificate made on your Mac, so its
permissions survive upgrades.

`monet` needs the full name: Homebrew's own casks have an unrelated `monet`.

Formulae here build from source on your machine, so there's no Gatekeeper
"unidentified developer" prompt and nothing to notarize.
