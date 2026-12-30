# WLKR.SI Homebrew tap

## Shatter

[Shatter](https://wlkr.si/shatter) captures, marks up and shares screenshots on Apple silicon Macs running macOS 15 or later. Homebrew installs the [signed, notarized app](https://github.com/wlkr-si/shatter/releases/latest) in Applications and links the `shatter` command.

```sh
brew install --cask wlkr-si/tap/shatter
```

Open Shatter from Applications and press **Command–Shift–2** to [take a picture](https://github.com/wlkr-si/shatter/blob/main/docs/guide.md). To update, quit Shatter and run `brew upgrade --cask wlkr-si/tap/shatter`. If you enabled launch at login, run `shatter down` before uninstalling.

## Knell

[Knell](https://wlkr.si/knell) is an auto clicker for Apple silicon Macs running macOS 15 or later. The cask installs the signed, notarized app from the [official release](https://github.com/wlkr-si/knell/releases/latest).

```sh
brew install --cask wlkr-si/tap/knell
```

Open Knell from Applications and follow the [setup instructions](https://github.com/wlkr-si/knell#try-it). If you already have a manual install, quit Knell and move that copy aside before switching to Homebrew.

```sh
brew upgrade --cask wlkr-si/tap/knell
```

## Agents View

[Agents View](https://github.com/wlkr-si/agents-view) is a local editor and source browser for AGENTS.md files.

```sh
brew install wlkr-si/tap/agents-view
```

## Lull

[Lull](https://github.com/wlkr-si/lull) covers an unused Mac with painted worlds lit by the real sun and moon. It needs Apple silicon and macOS 15 or later.

```sh
brew install wlkr-si/tap/lull
```

Then run `lull start`, and `lull login on` to open it whenever you sign in. Before uninstalling, run `lull login off` and `lull stop`.

## bgit

[bgit](https://github.com/wlkr-si/bgit) runs Git's everyday commands and splits big reads between your cores. It needs an Apple silicon Mac with macOS 15 or later, or 64-bit Intel or AMD Linux. If you have 0.4.1 or older, update: 0.4.1 can commit more than was named, 0.4.0 can give a stored password to the wrong server, and the versions before it can lose work.

```sh
brew install wlkr-si/tap/bgit
```

## Publishing a Knell update

On a Mac with Xcode and GitHub CLI, run `./scripts/update-knell.sh` from this checkout after publishing a stable Knell release. It verifies the ZIP checksum, app version, signing team and notarization before updating the cask. It leaves the commit and push to you.

Review the two changed fields in [Casks/knell.rb](Casks/knell.rb). After publishing, refresh the tap with `brew update` and check it with `brew audit --strict --online --cask wlkr-si/tap/knell` and `brew livecheck --cask wlkr-si/tap/knell`.

[Report a packaging issue](https://github.com/wlkr-si/homebrew-tap/issues) · [Report a Shatter issue](https://github.com/wlkr-si/shatter/issues) · [Report a Knell issue](https://github.com/wlkr-si/knell/issues)
