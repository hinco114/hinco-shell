# ~/.zshrc for hinco-shell

# 1. fzf 설정 및 키 바인딩
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
export FZF_DEFAULT_OPTS="--height 40% --layout=reverse --border --inline-info"

# 2. kubectl 및 git 자동완성/완성 기능 로드
if command -v kubectl &>/dev/null; then
    source <(kubectl completion zsh)
    alias k='kubectl'
    complete -o default -F __start_kubectl k
fi

# direnv hook zsh
if command -v direnv &>/dev/null; then
    eval "$(direnv hook zsh)"
fi

# git zsh completion (zsh 내장 compinit 사용)
autoload -Uz compinit && compinit -i

# 3. zsh 플러그인 로드
[ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# 3. 사용자 지정 Aliases 불러오기
[ -f ~/.aliases ] && source ~/.aliases

# 4. 히스토리 설정 (fzf 및 상단 키 조합 연동)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_ALL_DUPS

# 5. 기본 프롬프트 및 환경 변수
export EDITOR="vim"
export LANG="en_US.UTF-8"
PROMPT='%F{green}%n@%m%f:%F{cyan}%~%f$ '
