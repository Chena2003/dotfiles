# Keep this near the top. It speeds up shell startup with Powerlevel10k.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="${HOME}/.oh-my-zsh"

add_path() {
  local dir="$1"
  if [[ -d "$dir" ]]; then
    path=("$dir" $path)
  fi
}

# Cross-platform PATH setup
add_path "${HOME}/.local/bin"
add_path "${HOME}/bin"

case "$(uname -s)" in
  Darwin)
    add_path "/opt/homebrew/bin"
    add_path "/usr/local/bin"
    if [[ -d "/Applications/Visual Studio Code.app/Contents/Resources/app/bin" ]]; then
      add_path "/Applications/Visual Studio Code.app/Contents/Resources/app/bin"
    fi
    ;;
  Linux)
    add_path "/usr/local/bin"
    ;;
esac
export PATH

# Theme fallback: use p10k if present, else use a default theme.
if [[ -f "${HOME}/.p10k.zsh" ]]; then
  ZSH_THEME="powerlevel10k/powerlevel10k"
else
  ZSH_THEME="robbyrussell"
fi

plugins=(
  git
  z
  sudo
  zsh-autosuggestions
  zsh-syntax-highlighting
)

if [[ -f "${ZSH}/oh-my-zsh.sh" ]]; then
  source "${ZSH}/oh-my-zsh.sh"
fi

# Load prompt config when available.
[[ -f "${HOME}/.p10k.zsh" ]] && source "${HOME}/.p10k.zsh"

# Local overrides for per-machine secrets or aliases.
[[ -f "${HOME}/.zshrc.local" ]] && source "${HOME}/.zshrc.local"
