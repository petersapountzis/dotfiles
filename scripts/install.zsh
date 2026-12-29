#!/bin/zsh -f
set -eu
root=${0:A:h:h}
case ${1:-plan} in
  plan|apply) mode=${1:-plan} ;;
  *) print -u2 'usage: install.zsh [plan|apply]'; exit 2 ;;
esac
backup=''
for name in .zshenv .zprofile .zshrc .inputrc .tmux.conf; do
  src=$root/home/$name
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
      mv "$dest" "$backup/$name"
    fi
  fi
  print "Link $dest -> $src"
  if [[ $mode == apply ]]; then ln -s "$src" "$dest"; fi
done
if ! git config --global --no-includes --get-all include.path | grep -Fxq "$root/gitconfig"; then
  print "Include $root/gitconfig in global Git settings"
  if [[ $mode == apply ]]; then
    git config --global --add include.path "$root/gitconfig"
  fi
fi
print "$mode complete"
