#!/bin/zsh -f
set -eu
cd "${0:A:h:h}"
for file in scripts/*.zsh home/.z*; do zsh -fn "$file"; done
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
export HOME=$tmp ZDOTDIR=$tmp XDG_CONFIG_HOME=$tmp/.config GIT_CONFIG_GLOBAL=$tmp/.gitconfig
ghost="$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
editor="$HOME/Library/Application Support/VSCodium/User/settings.json"
mkdir -p "${ghost:h}"
print previous > "$ghost"
print original > "$HOME/.zshrc"
git config --global user.name Example
zsh -f scripts/install.zsh plan >/dev/null
[[ ! -L $HOME/.zshrc && ! -e $HOME/.inputrc ]]
zsh -f scripts/install.zsh apply >/dev/null
[[ $(cat "$HOME"/.dotfiles-backup.*/.zshrc) == original ]]
[[ -L $ghost && $ghost -ef ghostty/config.ghostty ]]
[[ $(cat "$HOME"/.dotfiles-backup.*/Library/Application\ Support/com.mitchellh.ghostty/config.ghostty) == previous ]]
[[ -f $editor && ! -L $editor ]]
cmp "$editor" vscodium/settings.json
print '{}' > "$editor"
[[ $(zsh -f scripts/install.zsh apply) == 'apply complete' ]]
[[ $(git config --global --includes user.name) == Example ]]
[[ $(git config --global --includes alias.s) == status ]]
[[ $(cat "$editor") == '{}' ]]
[[ $(env -u GIT_PAGER git var GIT_PAGER) == delta ]]
git recent >/dev/null
zsh -f -c 'set -e; source ~/.zshenv; source ~/.zprofile; source ~/.zshrc; cd "$HOME"; mcd "test directory"; [[ $PWD == "$HOME/test directory" ]]'

# Use local Git mirrors to exercise both update paths offline.
mkdir "$tmp/test"
cp -R scripts "$tmp/test/"
cd "$tmp/test"
git init -q
git init -q "$tmp/sample"
snapshot() {
  git -C "$tmp/sample" -c user.email=test@example.invalid -c commit.gpgsign=false commit -qm sample --allow-empty
}
snapshot
for owner in mathiasbynens lewagon thoughtbot holman craftzdog; do
  git config --global --add "url.file://$tmp/sample.insteadOf" "https://github.com/$owner/dotfiles.git"
done
export GIT_ALLOW_PROTOCOL=file
zsh -f scripts/upstream.zsh >/dev/null
print change > "$tmp/sample/example"
git -C "$tmp/sample" add example
snapshot
[[ $(zsh -f scripts/upstream.zsh | grep -c /compare/) == 5 ]]
[[ $(zsh -f scripts/upstream.zsh | grep -c Unchanged) == 5 ]]
print 'Tests passed'
