# Dotfiles

The repository uses [chezmoi](https://www.chezmoi.io/) with `home/` as its
source state. Chezmoi itself is the only bootstrap prerequisite. After cloning
or initializing the repository, run:

```sh
chezmoi init --apply <repository>
```

On an existing checkout:

```sh
chezmoi --source "$HOME/.dotfiles" init --apply
```

On Windows, run the equivalent commands from PowerShell.

## What happens during apply

Chezmoi renders files for the current operating system and ignores files for
the other platforms. Scripts named `run_once_*` execute once for a given
rendered script content. If a bootstrap script changes, it runs once again on
the next `chezmoi apply`.

- macOS uses Homebrew, Xcode Command Line Tools, Oh My Zsh, `fnm`, Python,
  `rustup` and the native Apple Silicon or Intel build of OpenJDK 25 LTS.
- Ubuntu and WSL use APT, GCC/G++, `fnm`, Python, `rustup` and the distribution
  build of OpenJDK 25 LTS. WSL additionally
  installs `wslu` and verifies that `wslview` is available. Both Linux and
  macOS verify the complete Oh My Zsh installation.
- Windows uses WinGet, `fnm`, Python, `rustup`, Microsoft Build of OpenJDK 25
  LTS and Visual Studio Build Tools with the C++ workload. The PowerShell
  profile activates the Visual Studio developer environment so that `cl.exe`
  is available.

Haskell is installed through GHCup on macOS and Linux. Node.js is installed
through `fnm`, which selects the current LTS release as the default.

Inspect pending changes before applying them with:

```sh
chezmoi diff
```

Apply later source changes with:

```sh
chezmoi apply
```
