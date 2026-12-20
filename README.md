# potato-yen Homebrew tap

Small tools I built for myself and kept around.

| Formula | What it does |
| --- | --- |
| [`sidecar`](https://github.com/potato-yen/my-headless-sidecar) | Connects an iPad as a Mac display when no physical monitor is attached |
| [`lazy-git`](https://github.com/potato-yen/Lazy-Git) | A tiny Git prompt for people who would rather pick than type |

Update a formula:

```sh
brew update
brew upgrade <formula>
```

## sidecar

```sh
brew install potato-yen/tap/sidecar
sidecar setup
```

After upgrading, restart the user service:

```sh
sidecar restart
```

Remove the user service before removing the package:

```sh
sidecar uninstall
brew uninstall sidecar
```

Use `sidecar uninstall --purge` to also remove settings.

## lazy-git

```sh
brew install potato-yen/tap/lazy-git
```

Run `lazy-git` inside any Git repository, then type `help`.

```sh
brew uninstall lazy-git
```
