{{- /* Shared by .bashrc and .zshrc. Included with the shell name ("bash" or "zsh") as its data. */ -}}
has() { command -v "$1" >/dev/null 2>&1; }

# Tool versions (node, python, go, kubectl, terraform, ...) come from mise.
has mise && eval "$(mise activate {{ . }})"
has kubectl && source <(kubectl completion {{ . }})

# Prompt and navigation
has starship && eval "$(starship init {{ . }})"
has zoxide && eval "$(zoxide init {{ . }})"
has fzf && source <(fzf --{{ . }})   # Ctrl+R history, Ctrl+T files

# Debian/Ubuntu ship bat and fd under different names
has batcat && ! has bat && alias bat='batcat'
has fdfind && ! has fd && alias fd='fdfind'

# Aliases
if has eza; then
  alias ls='eza --group-directories-first --icons=auto'
  alias ll='eza -lh --group-directories-first --icons=auto'
  alias la='eza -lah --group-directories-first --icons=auto'
fi
alias k='kubectl'
alias d='docker'
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gc='git commit'
alias gp='git pull'
alias gpush='git push'
alias gl='git log --oneline --graph --decorate --all'
