#!/bin/zsh -f
set -eu
root=${0:A:h:h}
case ${1:-plan} in
  plan|apply) mode=${1:-plan} ;;
  *) print -u2 'usage: install.zsh [plan|apply]'; exit 2 ;;
esac
backup=''
ghost="Library/Application Support/com.mitchellh.ghostty/config.ghostty"
for name in .zshenv .zprofile .zshrc .inputrc .tmux.conf "$ghost"; do
  src=$root/home/$name
  if [[ $name == "$ghost" ]]; then src=$root/ghostty/config.ghostty; fi
  dest=$HOME/$name
  [[ -f $src ]] || exit 1
  if [[ -L $dest && $(readlink "$dest") == "$src" ]]; then continue; fi
  if [[ -e $dest || -L $dest ]]; then
    [[ ! -d $dest ]] || { print -u2 "Refusing directory $dest"; exit 1; }
    print "Back up $dest"
    if [[ $mode == apply ]]; then
      if [[ -z $backup ]]; then
        backup=$(mktemp -d "$HOME/.dotfiles-backup.XXXXXXXX")
        print "Backup: $backup"
      fi
      mkdir -p "$backup/${name:h}"
      mv "$dest" "$backup/$name"
    fi
  fi
  print "Link $dest -> $src"
  if [[ $mode == apply ]]; then mkdir -p "${dest:h}"; ln -s "$src" "$dest"; fi
done
# Seed only. Editors and extensions can write private values to this file.
settings="$HOME/Library/Application Support/VSCodium/User/settings.json"
if [[ ! -e $settings && ! -L $settings ]]; then
  print "Seed $settings"
  if [[ $mode == apply ]]; then
    mkdir -p "${settings:h}"
    cp -n "$root/vscodium/settings.json" "$settings"
  fi
fi
if ! git config --global --no-includes --get-all include.path | grep -Fxq "$root/gitconfig"; then
  print "Include $root/gitconfig in global Git settings"
  if [[ $mode == apply ]]; then
    git config --global --add include.path "$root/gitconfig"
  fi
fi
print "$mode complete"
