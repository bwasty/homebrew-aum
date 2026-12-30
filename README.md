# homebrew-aum

Homebrew tap for [AUM](https://bwasty.github.io/aum/). Not in homebrew-core.

```sh
brew install bwasty/aum/aum   # aum, aumsh, am: prebuilt for Apple Silicon and Intel
```

Linux: the same formula builds from source (needs Rust). Update with `aum upgrade` or `brew upgrade aum`.

`Formula/aum.rb` is written by the release workflow of [bwasty/aum](https://github.com/bwasty/aum) on every tag push (from `packaging/homebrew/aum.rb.tmpl`); don't edit it here.
