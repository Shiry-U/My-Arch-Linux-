

# pnpm
export PNPM_HOME='/home/marcus/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Histórico persistente (essencial para as sugestões funcionarem)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Menu interativo ao apertar Tab
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select

# Plugins de produtividade
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Navegação rápida (substitui o cd com o comando 'z')
eval "$(zoxide init zsh)"

# --- 1. Busca interativa (fzf: Ctrl+R para histórico, Ctrl+T para arquivos) ---
source <(fzf --zsh)

# --- 2. Substitutos modernos e Aliases ---
alias ls='eza --icons --group-directories-first'
alias ll='eza -lh --icons --group-directories-first'
alias tree='eza --tree --icons'
alias cat='bat --paging=never'

# Manutenção do Arch
alias up='paru -Syu'
alias clean='paru -Yc'

# --- 3. Integração Yazi (digite 'y' para navegar e sair já dentro da pasta) ---
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

#starship
eval "$(starship init zsh)"
