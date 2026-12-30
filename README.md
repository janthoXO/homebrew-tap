# Homebrew tap

Install Bridgeplay with:

```sh
brew install --cask janthoXO/tap/bridgeplay
```

Uninstalling the cask runs Bridgeplay's built-in removal command before Homebrew removes the app. Steam is restored, and game prefixes and saves are kept.

Install PoE2 Mac Controller with Steam quit:

```sh
brew install --cask janthoXO/tap/poe2-mac-controller
```

The cask runs the app's install command after installing it, and runs its uninstall command before removing it.
Steam must be quit for both commands so the game's settings can be changed or restored safely.
