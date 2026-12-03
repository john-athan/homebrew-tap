# homebrew-tap

[John Athan](https://github.com/john-athan)'s personal Homebrew tap.

```bash
brew install john-athan/tap/<formula>
```

## Formulae

| Formula | What it is |
|---|---|
| [`taurine`](https://github.com/john-athan/taurine) | Keep your Mac awake, with a reason, menu bar caffeine tool. |
| [`sesam`](https://github.com/john-athan/sesam) | One search bar over 1Password, KeePassXC and the Apple Keychain. |
| [`linkrouter`](https://github.com/john-athan/linkrouter) | Default browser that picks the browser and profile by the folder you clicked in. |
| [`monet`](https://github.com/john-athan/monet) | Menu bar agent of a self-hosted photo library, and a viewer that opens sheets, Word files, PDFs and photos without uploading them. |
| [`sucher`](https://github.com/john-athan/sucher) | Fast terminal viewer for markdown, spreadsheets, PDF, images, video & docx. |

```bash
brew install john-athan/tap/taurine
brew install john-athan/tap/sucher
brew install john-athan/tap/sesam
brew install john-athan/tap/linkrouter
brew install john-athan/tap/monet
```

The Mac apps (`taurine`, `sesam`, `linkrouter`, `monet`) build into the Cellar. Run
`<name>-install` once after each install and upgrade: it copies the app to
`/Applications` and signs it with a certificate made on your Mac, so its
permissions survive upgrades.

`monet` needs the full name: Homebrew's own casks have an unrelated `monet`.

Formulae here build from source on your machine, so there's no Gatekeeper
"unidentified developer" prompt and nothing to notarize.
