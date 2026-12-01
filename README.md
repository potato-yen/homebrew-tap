# potato-yen Homebrew tap

Install [sidecar](https://github.com/potato-yen/my-headless-sidecar):

```sh
brew install potato-yen/tap/sidecar
sidecar setup
```

Update:

```sh
brew update
brew upgrade sidecar
sidecar restart
```

Remove the user service before removing the package:

```sh
sidecar uninstall
brew uninstall sidecar
```

Use `sidecar uninstall --purge` to also remove settings.
