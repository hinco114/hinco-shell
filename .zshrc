# ~/.zshrc for hinco-shell

# 0. PATH 환경변수 설정 (~/.local/bin 포함)
export PATH="$HOME/.local/bin:$PATH"

# 1. fzf 설정 및 키 바인딩
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --inline-info"

# 2. zsh-completions & compinit 설정
if [ -d "$HOME/.zsh/zsh-completions/src" ]; then
    fpath=($HOME/.zsh/zsh-completions/src $fpath)
fi
autoload -Uz compinit && compinit -i

# 3. kubectl & direnv & zoxide 연동
if command -v kubectl &>/dev/null; then
    source <(kubectl completion zsh)
    alias k='kubectl'
    complete -o default -F __start_kubectl k
fi

if command -v direnv &>/dev/null; then
    eval "$(direnv hook zsh)"
fi

if command -v zoxide &>/dev/null; then
    eval "$(zoxide init zsh)"
fi

# 4. Starship 프롬프트 (원치 않을 경우 아래 eval 라인을 주석 처리하면 기본 프롬프트로 복구됩니다)
if command -v starship &>/dev/null; then
    eval "$(starship init zsh)"
else
    PROMPT='%F{green}%n@%m%f:%F{cyan}%~%f$ '
fi

# 5. zsh 플러그인 로드
[ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# 6. 사용자 지정 Aliases 불러오기
[ -f ~/.aliases ] && source ~/.aliases

# 7. 히스토리 설정
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS

# 8. 기본 환경 변수
export EDITOR="vim"
export LANG="en_US.UTF-8"
