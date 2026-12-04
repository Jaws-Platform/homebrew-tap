# JAWS Homebrew tap

Install JAWS V2 Core on Apple Silicon or Intel macOS.

```sh
brew install jaws-platform/tap/jaws-core
pkg=$(brew --prefix jaws-platform/tap/jaws-core)
"$pkg/bin/jaws" --help
```

The formula is keg-only so an existing JAWS V1 `jaws` keeps its place on `PATH`. To select V2 for the current Bash or Zsh shell, run `previous_jaws_path=$PATH`, `export PATH="$pkg/bin:$PATH"` and `hash -r`. Restore the previous selection with `export PATH="$previous_jaws_path"` and `hash -r`. V2 scripts can also run `"$pkg/bin/jaws-core"` by absolute path.

The matching release of Core provides the native executable, legacy invocation and a generic local preview fixture. The formula pins the release URL and SHA-256 for each macOS architecture. [Core releases](https://github.com/Jaws-Platform/core/releases) · [Run a local preview](https://github.com/Jaws-Platform/core#run-a-preview)
