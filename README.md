# Valkyrianlabs Tap

## How do I install these formulae?

`brew install valkyrianlabs/tap/<formula>`

Or `brew tap valkyrianlabs/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "valkyrianlabs/tap"
brew "<formula>"
```

## Vaulthalla moved

The `vaulthalla`, `vaulthalla-server` and `vaulthalla-desktop` casks live in
[vaulthalla/tap](https://github.com/vaulthalla/homebrew-tap) since 2026-12-31. If you installed them from here, switch once:

```sh
brew tap vaulthalla/tap
brew trust vaulthalla/tap
brew update
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
