#!/bin/zsh -f
set -eu
cd "${0:A:h:h}"
cache=$(git rev-parse --absolute-git-dir)/sources.git
[[ -d $cache ]] || git init -q --bare "$cache"
sourcegit() { git --git-dir="$cache" "$@" }
failed=0
for owner in mathiasbynens lewagon thoughtbot holman craftzdog; do
  url=https://github.com/$owner/dotfiles
  ref=refs/sources/$owner
  old=$(sourcegit rev-parse --verify -q "$ref" || true)
  if ! GIT_TERMINAL_PROMPT=0 sourcegit fetch -q --no-tags --no-recurse-submodules --depth=1 "$url.git" "+HEAD:$ref"; then
    print -u2 "Fetch failed for $owner"
    failed=1
    continue
  fi
  new=$(sourcegit rev-parse "$ref")
  print "$owner ${new[1,10]}"
  if [[ -z $old ]]; then
    print "  Initial snapshot $url/tree/$new"
  elif [[ $old != $new ]]; then
    sourcegit update-ref "refs/previous/$owner" "$old"
    print "  $url/compare/$old...$new"
    sourcegit diff --no-ext-diff --no-textconv --stat "$old" "$new"
  else
    print "  Unchanged"
  fi
done
exit $failed
