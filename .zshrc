. "$HOME/.cargo/env"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#
# plugins=(git zsh-autosuggestions zsh-completions zsh-nvm)
source ~/.zsh_plugins/git.plugin.zsh

if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='vim'
else
  export EDITOR='nvim'
fi

alias nn-old="nvim ."
alias nt="eza -alh --icons"
alias nn='NVIM_APPNAME="nvim-kickstart" nvim .'

if [ -f ~/.npm_token ]; then
  source ~/.npm_token
fi

export XDG_CONFIG_HOME="$HOME/.config"

export PATH="$HOME/.docker/bin:$PATH"

# Setup powerlevel10k (theme)
source $(brew --prefix)/share/powerlevel10k/powerlevel10k.zsh-theme
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh # To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.

# Setup autosuggestions
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Setup zoxide
eval "$(zoxide init zsh)"

export PATH="/opt/homebrew/opt/llvm/bin:$PATH"

eval "$(pyenv init --path)"

# fnm
FNM_PATH="/Users/$USER/.local/share/fnm"
if [ -d "$FNM_PATH" ]; then
  export PATH="/Users/$USER/.local/share/fnm:$PATH"
  eval "$(fnm env --use-on-cd --shell zsh)"
fi

export GITLAB_HOME=$HOME/gitlab
source ~/.shell/git.sh
