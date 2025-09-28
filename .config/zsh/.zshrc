[ -f "${ZDOTDIR}/aliasrc" ] && source "${ZDOTDIR}/aliasrc"
[ -f "${ZDOTDIR}/optionrc" ] && source "${ZDOTDIR}/optionrc"
[ -f "${ZDOTDIR}/pluginrc" ] && source "${ZDOTDIR}/pluginrc"

# history
HISTSIZE=110000
SAVEHIST=100000
HISTFILE=~/.histfile

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

export VISUAL=/usr/local/bin/nvim
export EDITOR=/usr/local/bin/nvim

zmodload zsh/terminfo
bindkey "$terminfo[kcuu1]" history-substring-search-up
bindkey "$terminfo[kcud1]" history-substring-search-down
bindkey '^[[A' history-substring-search-up
bindkey '^[OA' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[OB' history-substring-search-down
bindkey -M vicmd '^[[A' history-substring-search-up 
bindkey -M vicmd '^[OA' history-substring-search-up 
bindkey -M vicmd '^[[B' history-substring-search-down
bindkey -M vicmd '^[OB' history-substring-search-down
bindkey -M viins '^[[A' history-substring-search-up 
bindkey -M viins '^[OA' history-substring-search-up 
bindkey -M viins '^[[B' history-substring-search-down 
bindkey -M viins '^[OB' history-substring-search-down

# Enable colors and completions (unchanged)
autoload -U colors && colors
autoload -U compinit && compinit
autoload -U compinit colors zcalc

# Tab completion (unchanged)
zstyle ':completion:*' matcher-list 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}'
zstyle ':completion:*' list-colors "${(s.:.)--color=auto}"
zstyle ':completion:*' rehash true
zstyle ':completion:*' menu select

# ===== CYBERPUNK PROMPT SETUP ===== #
# Enable Git info in prompt
autoload -Uz vcs_info
precmd() { vcs_info }

# Git formatting (branch + status)
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:*' check-for-changes true
zstyle ':vcs_info:*' unstagedstr ' ✗'  # Red "✗" for unstaged changes
zstyle ':vcs_info:*' stagedstr ' ✓'    # Green "✓" for staged changes
zstyle ':vcs_info:git:*' formats '  %b%u%c'  # Git icon + branch + status

# Cyberpunk-themed prompt (neon purple/blue/pink)
# Cyberpunk-themed prompt (neon purple/blue/pink)
setopt prompt_subst
PROMPT='%F{cyan}%~ %F{magenta}❯ %f'

findfile() {
    echo -n "🔍 What file? "; read f
    [[ -f "./$f" ]] && echo "✅ $(pwd)/$f" || echo "❌ Not found."
}
