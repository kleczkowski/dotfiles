# Dotfiles

This repository uses [chezmoi](https://www.chezmoi.io/) to manage only shared
Git and Zsh configuration. Chezmoi is the sole bootstrap prerequisite:

```sh
chezmoi init --apply <repository>
```

`chezmoi apply` never installs packages, language runtimes, or optional Git
tools. Install each tool explicitly through its profile. Profiles support
macOS and Ubuntu, including Ubuntu on WSL; native Windows is not supported.

```sh
./profiles/core/install-macos.sh
./profiles/rust/install-macos.sh
./profiles/git-extras/install-macos.sh
./profiles/git-extras/uninstall-macos.sh --dry-run
```

Every uninstall requires confirmation or `--yes` and only removes items owned
by that profile. It does not remove projects, caches, virtual environments, or
pre-existing tools.
