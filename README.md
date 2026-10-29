# hinco-shell

사용자 개인 쉘 환경 설정을 위한 경량 Dotfiles 및 원라인 배포 저장소입니다.

새로운 Linux 머신(Ubuntu, Debian, Amazon Linux 등)이나 macOS 환경에서 한 줄의 명령어로 동일한 쉘 개발 환경을 구축할 수 있습니다.

---

## ⚡ 빠른 설치 (One-line Bootstrap)

새로운 환경의 터미널에서 아래 명령어를 실행하세요:

```bash
curl -fsSL https://raw.githubusercontent.com/hinco114/hinco-shell/main/install.sh | bash
```

설치가 완료된 후 쉘을 재시작하거나 아래 명령어로 즉시 적용합니다:

```bash
exec zsh
```

> **참고**: 저장소가 Private인 경우에는 `git clone https://github.com/hinco114/hinco-shell.git ~/.hinco-shell && ~/.hinco-shell/install.sh` 방식을 사용하세요.

---

## 📦 포함된 도구 및 플러그인

* **기본 쉘**: `zsh` 자동 설치 및 기본 쉘 지정
* **프롬프트**: [Starship](https://starship.rs/) (Git 브랜치, 실행 상태 등 표시)
* **스마트 디렉토리 이동**: [zoxide](https://github.com/ajeetdsouza/zoxide) (`z <키워드>`, `zi` fzf 대화형 검색)
* **모던 ls 대체**: [eza](https://github.com/eza-community/eza) (`ll`, `tree` 등)
* **Fuzzy Finder**: [fzf](https://github.com/junegunn/fzf) (Ctrl+R, Ctrl+T 등)
* **환경변수 관리**: [direnv](https://direnv.net/) 자동 로드
* **Zsh 플러그인**:
  * `zsh-autosuggestions` (명령어 자동 제안)
  * `zsh-syntax-highlighting` (구문 강조)
  * `zsh-completions` (추가 CLI 자동완성 확장)
* **단축 명령어 (.aliases)**:
  * Git: `g`, `gs`, `ga`, `gc`, `gp`, `gco`, `ggpush`
  * Kubectl: `k`, `kgp`, `kgs`, `kgd`, `kd`, `kl`, `ke`
  * 파일 관리: `ll`, `la`, `l`, `tree` (eza 연동)
