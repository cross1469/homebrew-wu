# Homebrew tap for Wu

Install [Wu](https://github.com/dstrml/wu) on macOS with [Homebrew](https://brew.sh):

```sh
brew install dstrml/wu/wu
```

This also adds the `wu` command to your terminal.

If Wu is already in your Applications folder, add `--force` to replace it:

```sh
brew install --force dstrml/wu/wu
```

Wu updates itself, so you don't need `brew upgrade` to stay current. To uninstall:

```sh
brew uninstall wu
```

To also remove your settings and data, use `brew uninstall --zap wu`.

## Brewfile

```ruby
tap "dstrml/wu"
cask "wu"
```
