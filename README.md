# Pyrus CLI for Homebrew

Install Pyrus CLI on macOS and Linux, supporting Intel/AMD x64 and arm64:

```sh
brew install simplygoodsoftware/tap/pyrus
pyrus --version
```

Update and uninstall:

```sh
brew update
brew upgrade pyrus
brew uninstall pyrus
```

The formula downloads a prebuilt binary from a versioned directory on the Pyrus CDN and verifies its SHA-256 checksum. Installation does not require Go, GitHub CLI, or a GitHub account. macOS binaries are signed with the company's Developer ID and notarized by Apple.

## Migrating from the install script

If you previously installed Pyrus CLI using the install script, another copy may remain at `~/.local/bin/pyrus`. Check which copies are available:

```sh
type -a pyrus
"$(brew --prefix)/bin/pyrus" --version
```

Rename the old `~/.local/bin/pyrus` to keep it as a backup, or place the Homebrew binary directory before `~/.local/bin` in PATH. Open a new terminal and run `type -a pyrus` again. Use Homebrew for subsequent updates. Uninstalling the package preserves your Pyrus settings and projects.

Install and update the VS Code extension separately; this formula installs only the CLI.

## Testing

```sh
brew test simplygoodsoftware/tap/pyrus
```

[Pyrus Help](https://pyrus.com/en/help) · [CLI releases](https://github.com/simplygoodsoftware/pyrus-cli/releases).
