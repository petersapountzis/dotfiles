typeset -U path
path=("$HOME/.local/bin" "$HOME/go/bin" $path)
export ZSH="$HOME/.oh-my-zsh"
if [[ -r $ZSH/oh-my-zsh.sh ]]; then
  ZSH_THEME=robbyrussell
  plugins=(git)
  source "$ZSH/oh-my-zsh.sh"
fi

export NVM_DIR="$HOME/.nvm"
if [[ -s $NVM_DIR/nvm.sh ]]; then source "$NVM_DIR/nvm.sh"; fi
export PYENV_ROOT="$HOME/.pyenv"
if [[ -x $PYENV_ROOT/bin/pyenv ]]; then path=("$PYENV_ROOT/bin" $path); fi
if (( $+commands[pyenv] )); then eval "$(pyenv init - zsh)"; fi

alias projects='cd "$HOME/Projects"'
alias gs='git status -sb'
alias k=kubectl
alias ur='uv run'
alias usync='uv sync'
alias tl='task --list'
mcd() {
  (( $# == 1 )) || { print -u2 'usage: mcd directory'; return 2; }
  mkdir -p -- "$1" && builtin cd -- "$1"
}
serve() { python3 -m http.server "${1:-8000}" --bind 127.0.0.1; }
if [[ -r $HOME/.zshrc.local ]]; then source "$HOME/.zshrc.local"; fi

if [[ -o interactive ]]; then
  if (( ! $+functions[compdef] )); then
    autoload -Uz compinit
    compinit -i
  fi
  zstyle ':completion:*' menu select
  if (( $+commands[uv] )); then eval "$(uv generate-shell-completion zsh)"; fi
  if (( $+commands[uvx] )); then eval "$(uvx --generate-shell-completion zsh)"; fi
  if (( $+commands[kubectl] )); then compdef k=kubectl; fi

  if (( $+commands[fzf] )); then source <(fzf --zsh); fi
  if (( $+commands[zoxide] )); then eval "$(zoxide init zsh)"; fi

  suggestions="${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  if [[ -r $suggestions ]]; then source "$suggestions"; fi
  highlighting="${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
  if [[ -r $highlighting ]]; then source "$highlighting"; fi
  unset suggestions highlighting
fi
