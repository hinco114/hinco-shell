#!/usr/bin/env bash
set -e

DOTFILES_DIR="$HOME/.hinco-shell"
REPO_URL="https://github.com/hinco114/hinco-shell.git"

echo "🚀 [hinco-shell] 환경 설정을 시작합니다..."

# 1. OS별 패키지 매니저 감지 및 설치 함수
install_package() {
    PACKAGE=$1
    if command -v "$PACKAGE" &>/dev/null; then
        echo "✅ $PACKAGE 이미 설치되어 있습니다."
        return
    fi

    echo "📦 $PACKAGE 설치 중..."
    if command -v apt-get &>/dev/null; then
        sudo apt-get update && sudo apt-get install -y "$PACKAGE"
    elif command -v yum &>/dev/null; then
        sudo yum install -y "$PACKAGE" 2>/dev/null || true
    elif command -v dnf &>/dev/null; then
        sudo dnf install -y --allowerasing "$PACKAGE" 2>/dev/null || true
    elif command -v brew &>/dev/null; then
        brew install "$PACKAGE"
    else
        echo "⚠️ 패키지 매니저를 찾을 수 없어 $PACKAGE 자동 설치를 건너뜁니다."
    fi
}

# 2. zsh 및 필수 툴 설치
install_package git
install_package curl
install_package zsh
install_package direnv

# direnv 바이너리 직접 설치 fallback (패키지 매니저에 direnv가 없는 배포판 대응)
if ! command -v direnv &>/dev/null; then
    echo "🔍 direnv 바이너리 직접 설치 중..."
    eval "$(curl -sfL https://direnv.net/install.sh)" || true
fi

# 3. 기본 쉘을 zsh로 변경
echo "🔄 기본 쉘을 zsh로 변경 시도..."
ZSH_PATH=$(which zsh || echo "/bin/zsh")

if command -v chsh &>/dev/null; then
    sudo chsh -s "$ZSH_PATH" "$USER" 2>/dev/null || chsh -s "$ZSH_PATH" 2>/dev/null || true
elif command -v usermod &>/dev/null; then
    sudo usermod -s "$ZSH_PATH" "$USER" 2>/dev/null || true
fi

# Fallback: sudo/chsh/usermod 실패 시 또는 bash로 최초 진입 시 zsh 자동 전환
if [ -f "$HOME/.bashrc" ] && ! grep -q "exec zsh" "$HOME/.bashrc"; then
    cat << 'EOF' >> "$HOME/.bashrc"

# Auto switch to zsh for interactive bash shells
if [ -t 1 ] && command -v zsh &>/dev/null && [ -z "$ZSH_VERSION" ]; then
    exec zsh -l
fi
EOF
fi

# 4. fzf 설치
if [ ! -d "$HOME/.fzf" ]; then
    echo "🔍 fzf 설치 중..."
    git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
    "$HOME/.fzf/install" --all --key-bindings --completion --no-update-rc
else
    echo "✅ fzf 이미 설치되어 있습니다."
fi

# 5. zsh 플러그인 설치 (zsh-autosuggestions & zsh-syntax-highlighting)
mkdir -p "$HOME/.zsh"

if [ ! -d "$HOME/.zsh/zsh-autosuggestions" ]; then
    echo "🔌 zsh-autosuggestions 설치 중..."
    git clone --depth 1 https://github.com/zsh-users/zsh-autosuggestions "$HOME/.zsh/zsh-autosuggestions"
else
    echo "✅ zsh-autosuggestions 이미 설치되어 있습니다."
fi

if [ ! -d "$HOME/.zsh/zsh-syntax-highlighting" ]; then
    echo "🔌 zsh-syntax-highlighting 설치 중..."
    git clone --depth 1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$HOME/.zsh/zsh-syntax-highlighting"
else
    echo "✅ zsh-syntax-highlighting 이미 설치되어 있습니다."
fi

# 6. hinco-shell 저장소 클론 및 동기화
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ "$SCRIPT_DIR" != "$DOTFILES_DIR" ] && [ -d "$SCRIPT_DIR/.git" ]; then
    echo "📂 $SCRIPT_DIR 의 최신 파일들을 $DOTFILES_DIR 위치로 동기화합니다."
    mkdir -p "$DOTFILES_DIR"
    cp -f "$SCRIPT_DIR/.zshrc" "$DOTFILES_DIR/.zshrc" 2>/dev/null || true
    cp -f "$SCRIPT_DIR/.aliases" "$DOTFILES_DIR/.aliases" 2>/dev/null || true
    cp -f "$SCRIPT_DIR/install.sh" "$DOTFILES_DIR/install.sh" 2>/dev/null || true
elif [ ! -d "$DOTFILES_DIR" ]; then
    echo "📥 hinco-shell 저장소 클론 중..."
    git clone "$REPO_URL" "$DOTFILES_DIR" || true
fi

# 7. 설정 파일 백업 및 심볼릭 링크 생성
create_symlink() {
    SRC="$1"
    DEST="$2"

    if [ -f "$SRC" ]; then
        if [ -f "$DEST" ] || [ -L "$DEST" ]; then
            if [ ! -L "$DEST" ]; then
                echo "📦 기존 $DEST 백업 -> ${DEST}.bak"
                mv "$DEST" "${DEST}.bak"
            else
                rm -f "$DEST"
            fi
        fi
        ln -s "$SRC" "$DEST"
        echo "🔗 링크 완료: $DEST -> $SRC"
    fi
}

TARGET_DIR="${DOTFILES_DIR}"
if [ ! -d "$TARGET_DIR" ]; then
    TARGET_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

create_symlink "$TARGET_DIR/.zshrc" "$HOME/.zshrc"
create_symlink "$TARGET_DIR/.aliases" "$HOME/.aliases"

echo ""
echo "🎉 [hinco-shell] 설치가 성공적으로 완료되었습니다!"
echo "💡 아래 명령어로 zsh를 바로 적용해 보세요:"
echo "   exec zsh"
