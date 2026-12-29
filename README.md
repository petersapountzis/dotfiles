# Dotfiles

## Setup

Requires macOS, Git and [Homebrew](https://brew.sh). Keep the checkout in place after installation so the symlinks keep working.

```sh
git clone https://github.com/petersapountzis/dotfiles.git ~/Projects/dotfiles
cd ~/Projects/dotfiles
brew bundle
task           # Preview changes
task install   # Back up existing files and link dotfiles
exec zsh -l
```

## Other tasks

```sh
task test        # Test the installer in a temporary home directory
task update      # Fetch upstream changes for review
task extensions  # Install missing VSCodium extensions (requires codium)
```
