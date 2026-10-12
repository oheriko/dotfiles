# ~/.zshrc - Zsh Configuration

# ============================================================================
# Environment Variables
# ============================================================================
export PATH="$HOME/.local/bin:$PATH"
export EDITOR=nvim
export GIT_EDITOR=nvim
export EZA_IGNORE_GLOB="node_modules|target|dist|build|.git|coverage|.next|.turbo|zig-cache|zig-out"
export STARSHIP_CONFIG=~/.config/starship/config.toml
# export MISE_NIX_ALLOW_LOCAL_FLAKES=true
export OLLAMA_KEEP_ALIVE=1h
export PNPM_HOME="$HOME/.local/share/pnpm"
export LLAMA_MODELS_DIR="$HOME/.local/share/llama.cpp/models"
# export LD_LIBRARY_PATH="/usr/lib/x86_64-linux-gnu:$LD_LIBRARY_PATH"
export PATH=/usr/local/go/bin:$PATH
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64:$LD_LIBRARY_PATH
export CUDA_HOME=/usr/local/cuda
export GOPATH=$HOME/go

# ============================================================================
# History Configuration
# ============================================================================
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000

setopt SHARE_HISTORY          # Share history between sessions
setopt HIST_IGNORE_DUPS       # Don't record duplicates
setopt HIST_IGNORE_SPACE      # Ignore commands starting with space
setopt HIST_VERIFY            # Show command before executing from history
setopt INC_APPEND_HISTORY     # Write to history immediately

# ============================================================================
# Completion System
# ============================================================================
autoload -Uz compinit && compinit

# Case-insensitive completion
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'

# Menu-style completion
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'

# Better completion behavior
zstyle ':completion:*:cd:*' ignore-parents parent pwd  # Don't offer .. as completion for cd
zstyle ':completion:*' squeeze-slashes true            # Normalize slashes in paths

# Prefix-based history search
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# ============================================================================
# Vi mode configuration
# ============================================================================
bindkey -v
export KEYTIMEOUT=1

bindkey -M viins '^P' up-line-or-beginning-search
bindkey -M viins '^N' down-line-or-beginning-search
bindkey -M vicmd '^P' up-line-or-beginning-search
bindkey -M vicmd '^N' down-line-or-beginning-search

# Vi command mode navigation
bindkey -M vicmd "k" up-line-or-history
bindkey -M vicmd "j" down-line-or-history
bindkey -M vicmd '?' history-incremental-search-backward
bindkey -M vicmd '/' history-incremental-search-forward

ZVM_CURSOR_STYLE_ENABLED=false

# ============================================================================
# Auto-suggestions
# ============================================================================
if [[ ! -d ~/.zsh-autosuggestions ]]; then
    git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh-autosuggestions
fi
source ~/.zsh-autosuggestions/zsh-autosuggestions.zsh

ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'  # Gray color for suggestions

# Accept autosuggestion with Ctrl+Y (must be after bindkey -v)
bindkey '^Y' autosuggest-accept

# ============================================================================
# FZF Configuration
# ============================================================================
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND=""
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --preview-window=right:50%'

# ============================================================================
# Tool Initialization
# ============================================================================
# Starship vi mode cursor workaround
if [[ "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select" || \
      "${widgets[zle-keymap-select]#user:}" == "starship_zle-keymap-select-wrapped" ]]; then
    zle -N zle-keymap-select "";
fi

eval "$(direnv hook zsh)"
# eval "$(fzf --zsh)"      # This sets up Ctrl+R for history search
eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# Add pnpm to PATH if not already present
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# ============================================================================
# Aliases
# ============================================================================

# Navigation
# alias cd='z'

alias bat="batcat"

# File listing (eza)
# alias l='eza -la --git --group-directories-first --sort=Name'
# alias ls='eza --icons --sort=Name'
# alias lt='eza --tree --group-directories-first --sort=Name'
# alias ll='eza -la --icons --git --sort=Name'
# alias la='eza -la --icons --sort=Name'
# alias lg='eza -la --icons --git --header --sort=Name'
alias l='eza -la --git --group-directories-first --sort=Name'
alias li='eza -la --git --group-directories-first --sort=Name --ignore-glob="node_modules|.git|dist|target"'
alias lt="eza -alT -L=5 -I '.git|node_modules' --group-directories-first"

# Git
alias lz='lazygit'
alias dotfiles='git --git-dir=$HOME/.local/share/dotfiles --work-tree=$HOME'

# Zellij
alias zj='zellij'

# Claude
alias claude-vbt="CLAUDE_CONFIG_DIR=~/.claude-vbt claude"
alias claude-me="CLAUDE_CONFIG_DIR=~/.claude-me claude"

# Avante
# alias avante='nvim -c "lua vim.defer_fn(function()require(\"avante.api\").zen_mode()end, 100)"'

# opencode
# export PATH=/home/erik/.opencode/bin:$PATH

# add Pulumi to the PATH
# export PATH=$PATH:/home/erik/.pulumi/bin


# bun completions
[ -s "/home/erik/.bun/_bun" ] && source "/home/erik/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH=/home/erik/.opencode/bin:$PATH
export PATH="$HOME/.local/zig-x86_64-linux-0.17.0-dev.657+2faf8debf:$PATH"
_styx_precmd() {
        if command -v styx &> /dev/null; then
                # Look for .styx/styx.toml in current directory or parents
                local dir="$PWD"
                while [[ "$dir" != "/" ]]; do
                        if [[ -f "$dir/.styx/styx.toml" ]]; then
                                # Found a config, load the environment
                                eval "$(styx env --export-format=shell)"
                                return 0
                        fi
                        dir="$(dirname "$dir")"
                done
        fi
        return 0
}

# pnpm
export PNPM_HOME="/home/erik/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
