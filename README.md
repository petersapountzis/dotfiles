# Peter's dotfiles

macOS, zsh and Git. Keep the checkout in place because the links use absolute paths.

```sh
task          # preview only
task test     # offline tests in a temporary home
task install  # activate after reviewing the preview
task update   # check five upstream repositories
```

On a fresh Mac with Homebrew, run `brew bundle --file=Brewfile` for the CLI tools.
Without Task, preview with `zsh -f scripts/install.zsh plan` and replace
`plan` with `apply` to install. Start a new login shell afterward.

Oh My Zsh, NVM, pyenv and Cargo load when available. Install uv separately
in ~/.local/bin. The Git editor expects the `code` command. Keep identity,
signing, LFS and credentials in your own global Git config. Use ~/.zshrc.local
for private shell overrides. Keep secrets out of the linked files.

## Shortcuts

- `projects` opens ~/Projects. `mcd "new folder"` creates and enters a directory.
- `gs` shows Git status with the branch. `git recent` lists ten recently updated local branches.
- `git s`, `git lg`, `git br`, `git c`, `git cm` and `git a` preserve my existing aliases.
- `ur` runs uv run, `usync` runs uv sync, `tl` lists tasks and `k` calls kubectl.
- `serve 8080` serves the current directory on loopback. Defaults to port 8000.
- tmux splits keep the current directory and panes retain 50,000 lines.

## Upstream review

Selected five personal or team configurations from a GitHub search for
dotfiles by name with over 5,000 stars, skipping the curated index.
The first update fetches shallow snapshots into .git/sources.git.
Later runs print changed files and GitHub comparisons. Review changes
and adapt individual ideas by hand. No upstream files run or merge automatically.

| Source | Initial revision | Idea |
| --- | --- | --- |
| [mathiasbynens](https://github.com/mathiasbynens/dotfiles/tree/b7c7894e7bb2de5d60bfb9a2f5e46d01a61300ea) | b7c7894e7b | Create and enter a directory |
| [lewagon](https://github.com/lewagon/dotfiles/tree/c12c9f5b37fbda490b3739992fcfcbc6430ab584) | c12c9f5b37 | Quick local preview server |
| [thoughtbot](https://github.com/thoughtbot/dotfiles/tree/939a27005b2dd4ac1556e104fc91122f3aea0a6c) | 939a27005b | Separate personal and shared Git settings |
| [holman](https://github.com/holman/dotfiles/tree/99f306ed109417ab2951e07c6e9c37515b0338f8) | 99f306ed10 | Short status with branch |
| [craftzdog](https://github.com/craftzdog/dotfiles/tree/1423a435c9e0f7804ec4881c0475adb98f3c4d8b) | 1423a435c9 | Longer tmux scrollback |

Inspect the latest fetched change locally after an update, for example

```sh
git --git-dir=.git/sources.git diff refs/previous/holman refs/sources/holman
```

## Undo

The installer prints a unique ~/.dotfiles-backup.* directory when it moves
existing files. Unlink only links pointing into this checkout, then move the
corresponding originals back from that directory. Remove the Git include
from the checkout root with the following command.

```sh
git config --global --fixed-value --unset-all include.path "$PWD/gitconfig"
```

## Completion

Press Tab for command and file completions. Use the arrow keys to navigate
the completion menu. At the end of a line, press Right Arrow to accept a
dimmed suggestion from local history. Homebrew supplies zsh-autosuggestions
and completions for tools like kubectl, gh and Task. uv and uvx generate
their own completions when an interactive shell starts.

## Navigation and diffs

Run `brew bundle` before installing to provide delta, the configured Git pager.
Press Ctrl-R to search history and Ctrl-T to insert a file path with fzf.
Zoxide learns as you change directories. Try `z kohort` after visiting the
project or `zi` for an interactive picker. Syntax highlighting loads last.
In delta, use n and N to navigate files and q to exit.

## Ghostty and VSCodium

On macOS, `task install` backs up Ghostty's config.ghostty under its original
relative path and links ghostty/config.ghostty. Reload Ghostty after edits.
Keep private environment values out of this tracked file.

VSCodium gets a copy of vscodium/settings.json only if no settings file exists.
Existing settings stay local, including tool paths and trust preferences.
Manually copy any new portable preferences into the template.
Run `task extensions` with codium on PATH to install missing extensions from
vscodium/extensions.txt. It leaves additional extensions installed.
