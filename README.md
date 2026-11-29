# Homebrew tap for Unibrow

[Unibrow](https://github.com/andriitk/cc-unibrow) shows Claude Code's permission
prompts in the MacBook notch. The app is signed with a Developer ID
certificate and notarized by Apple.

## Install

```sh
brew install --cask andriitk/unibrow/unibrow
```

Then open Unibrow once and choose **Connect**.

## Update and remove

```sh
brew upgrade --cask unibrow            # or Check for Updates… in the app's menu
brew uninstall --cask unibrow          # removes the app and its hooks
brew uninstall --cask --zap unibrow    # also its settings
```

## About this repository

`Casks/unibrow.rb` is written by Unibrow's
[release workflow](https://github.com/andriitk/cc-unibrow/blob/main/.github/workflows/release.yml)
after every signed and notarized release: the version, the download address
on GitHub Releases and its SHA-256. Nothing else lives here. Please open
issues in the [Unibrow repository](https://github.com/andriitk/cc-unibrow/issues).
