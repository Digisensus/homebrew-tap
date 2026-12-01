# Digisensus Homebrew tap

[Digisensus Recorder](https://github.com/Digisensus/digisensus-recorder) for Mac: a free, open source call recorder and bot-free AI meeting note taker.

```sh
brew install --cask digisensus/tap/digisensus-recorder
```

It needs a Mac with Apple silicon and macOS 15 Sequoia or later. The cask installs the same signed and notarized app as the [download](https://recorder.digisensus.com/download). The app keeps itself up to date; `brew upgrade` works too.

To remove it, with its settings and library (recordings in your Music folder stay):

```sh
brew uninstall --cask --zap digisensus-recorder
```

The cask is written by the app's release script ([homebrew.sh](https://github.com/Digisensus/digisensus-recorder/blob/main/homebrew.sh)) at every release.
