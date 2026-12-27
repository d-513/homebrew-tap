# d-513/homebrew-tap

Homebrew tap for [Turnout Code](https://github.com/d-513/TurnoutCode) rolling macOS (Apple Silicon) builds.

## Install

```sh
brew tap d-513/tap
brew install --cask turnout-code
```

Or in one command:

```sh
brew install --cask d-513/tap/turnout-code
```

## Upgrade

```sh
brew upgrade --cask turnout-code
```

## Declarative `nix-darwin`

```nix
homebrew.taps = [ "d-513/tap" ];
homebrew.casks = [ "d-513/tap/turnout-code" ];
```

`Casks/turnout-code.rb` is updated automatically by GitHub Actions on every rolling release from `d-513/TurnoutCode` `main`.
