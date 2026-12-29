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
