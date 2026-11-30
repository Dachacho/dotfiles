# ─── Path ───────────────────────────────────────────────
export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"
export PATH="$PATH:$HOME/.pub-cache/bin"
export PATH="$PATH:$HOME/.spicetify"

# ─── Node (lazy nvm) ────────────────────────────────────
# Node is on PATH immediately; nvm loads only when you call it.
export NVM_DIR="$HOME/.nvm"
export PATH="$HOME/.nvm/versions/node/v24.4.1/bin:$PATH"

nvm() {
  unset -f nvm
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
  nvm "$@"
}

# ─── Zsh Autosuggestions ────────────────────────────────
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=240'

# ─── Zsh Syntax Highlighting ────────────────────────────
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# ─── Keybindings ────────────────────────────────────────
bindkey '^[[1;3D' backward-word
bindkey '^[[1;3C' forward-word

# ─── Zoxide ─────────────────────────────────────────────
eval "$(zoxide init zsh)"

# ─── Modern CLI ─────────────────────────────────────────
alias ls='eza --icons --group-directories-first'
alias ll='eza -l --icons --group-directories-first --git'
alias la='eza -la --icons --group-directories-first --git'
alias lt='eza --tree --level=2 --icons'
alias ltt='eza --tree --level=3 --icons'

alias cat='bat --style=plain --paging=never'
alias catn='bat --style=numbers,header --paging=never'

export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT="-c"
export BAT_THEME="OneHalfDark"

# ─── Starship ───────────────────────────────────────────
eval "$(starship init zsh)"

# opencode
export PATH=/Users/mr.mgeli/.opencode/bin:$PATH
