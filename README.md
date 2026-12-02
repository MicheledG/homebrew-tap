# MicheledG/homebrew-tap

Homebrew casks for my open-source projects.

| Cask | App |
| --- | --- |
| `openbuds` | [OpenBuds](https://github.com/MicheledG/OpenBuds) for macOS: menu bar controls for true-wireless earbuds (macOS 14 or later) |

## Install

```sh
brew tap micheledg/tap
brew trust micheledg/tap        # Homebrew 7 and later refuse untrusted taps
brew install --cask openbuds
```

In a Brewfile:

```ruby
tap "micheledg/tap"
cask "openbuds"
```

## Upgrade

```sh
brew update
brew upgrade --cask openbuds
```

The cask is updated automatically when a new macOS release of OpenBuds is
published.

## First launch

OpenBuds is ad-hoc signed and not notarized, so macOS blocks it the first time
you open it (and again after each upgrade). Either:

- open it once, then go to System Settings > Privacy & Security and click
  **Open Anyway**; or
- remove the quarantine flag:

  ```sh
  xattr -dr com.apple.quarantine /Applications/OpenBuds.app
  ```

Because the signature is ad hoc, macOS sees every new build as a different app
and asks for Bluetooth permission again after each update. Allow it, and the
earbuds reconnect as before.

## Uninstall

```sh
brew uninstall --cask openbuds          # remove the app
brew uninstall --zap --cask openbuds    # also remove its preferences
```
