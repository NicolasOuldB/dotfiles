# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# ---------------------
# Path and Environment
# ---------------------
export NVM_DIR="$HOME/.nvm"
# Resolving the default version via nvm is slow, so put the newest installed
# match for the default alias (e.g. "22") on PATH directly and load nvm with --no-use.
() {
  local default
  [[ -r "$NVM_DIR/alias/default" ]] && default="$(<"$NVM_DIR/alias/default")"
  local -a matches=("$NVM_DIR"/versions/node/v${default#v}(|.*)(N/nOn))
  if [[ -n "$default" && -n "$matches" ]]; then
    path=("$matches[1]/bin" $path)
    [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh" --no-use
  else
    [[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
  fi
}

export VISUAL=nvim
export EDITOR=nvim

# ---------------------
# Keybings
# ---------------------
# Set vi mode explicitly: zsh only infers it from $VISUAL when that is already
# inherited (not the case in Rex). Must run before the other bindkey calls.
bindkey -v
KEYTIMEOUT=1
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# ---------------------
# History settings
# ---------------------
HISTFILE=~/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
HISTDUP=erase

setopt NO_BEEP
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS
setopt SHARE_HISTORY
setopt APPEND_HISTORY

# ---------------------
# zinit (Plugin manager)
# ---------------------
if [[ ! -f ~/.zinit/bin/zinit.zsh ]]; then
  mkdir -p ~/.zinit && \
  git clone https://github.com/zdharma-continuum/zinit.git ~/.zinit/bin
fi

source ~/.zinit/bin/zinit.zsh

# ---------------------
# Zinit plugins 
# ---------------------
# Powerlevel10k settings
zinit ice depth=1; zinit light romkatv/powerlevel10k
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Completion
zinit light zsh-users/zsh-completions

# Autosuggestions
zinit light zsh-users/zsh-autosuggestions

# FZF and related
zinit light Aloxaf/fzf-tab

# Highlighting (should be last plugin)
zinit light zsh-users/zsh-syntax-highlighting

# ---------------------
# Zinit snippets
# ---------------------
# Command not found
zinit snippet OMZP::command-not-found

# ---------------------
# Customization
# ---------------------
# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no

# FZF styling
if command -v gls &>/dev/null; then
  zstyle ':fzf-tab:complete:cd:*' fzf-preview 'gls -a --color=always -F $realpath 2>/dev/null'
else
  zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls -a -G -F $realpath 2>/dev/null'
fi

autoload -Uz compinit && compinit # should stay after zinits and zstyles
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"

# Aliases
if command -v gls &>/dev/null; then
  alias ls='gls --color=auto -F'
else
  alias ls='ls -G -F'
fi

# Load local overrides (not tracked by stow/dotfiles)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

. "$HOME/.local/bin/env"

# Rex CLI: inside Rex keep the server's own rex first; elsewhere use the app bundle's copy
if [[ -n "$REX_BIN_DIR" ]]; then
  path=("$REX_BIN_DIR" $path)
else
  for _rex_dir in "/Applications/Rex Beta.app" "/Applications/Rex.app"; do
    _rex_dir="$_rex_dir/Contents/Helpers/Rex Server.rex/Contents/MacOS"
    [[ -x "$_rex_dir/rex" ]] && { path+=("$_rex_dir"); break; }
  done
  unset _rex_dir
fi
