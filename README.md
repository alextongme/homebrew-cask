# homebrew-cask

Homebrew Cask formulas by [@alextongme](https://github.com/alextongme). Today it holds one app: [Count Tongula's Eye Break](https://github.com/alextongme/count-tongulas-eye-break-releases), a macOS menu bar app for the 20-20-20 rule.

## Install

```bash
brew tap alextongme/cask
brew install --cask count-tongulas-eye-break
```

## Available Casks

| Cask | Description |
|------|-------------|
| `count-tongulas-eye-break` | Menu bar app that reminds you to rest your eyes using the 20-20-20 rule |

## How it works

The cask downloads the app's `.zip` from the matching version on [count-tongulas-eye-break-releases](https://github.com/alextongme/count-tongulas-eye-break-releases/releases) and checks it against the SHA-256 in [`Casks/count-tongulas-eye-break.rb`](./Casks/count-tongulas-eye-break.rb). After install it opens the app once, which is what sets up its login item. `brew uninstall` quits the app and unloads that login item, and `--zap` also deletes its settings and support files.

## Status

Active. Each release of the app updates the version and checksum here.

## License

[MIT](./LICENSE)

---

Built by [Alex Tong](https://alextong.me/?utm_source=github&utm_medium=bio&utm_campaign=evergreen&utm_content=footer).
