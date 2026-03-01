# Claude Code Paper Commands

논문 프로젝트를 빠르게 시작하기 위한 Claude Code 커스텀 슬래시 명령어 모음.

Overleaf + GitHub 연동 기반의 LaTeX 논문 프로젝트를 한 번에 생성합니다.

## 설치 방법

```bash
# 1. 이 레포를 클론
git clone https://github.com/jihoyeo/claude-paper-commands.git

# 2. commands 디렉토리에 복사
mkdir -p ~/.claude/commands
cp claude-paper-commands/commands/*.md ~/.claude/commands/
```

또는 한 줄로:

```bash
curl -sL https://raw.githubusercontent.com/jihoyeo/claude-paper-commands/main/install.sh | bash
```

## 사용법

Claude Code 실행 후:

### `/user:new-paper` — 새 논문 프로젝트 생성

```
/user:new-paper 제목: "Deep Learning for Urban Mobility", 저널: "TRC"
```

이 명령어가 하는 일:
1. LaTeX 템플릿 생성 (Elsevier `elsarticle` 기반)
2. `CLAUDE.md`, `.gitignore`, `README.md` 자동 생성
3. GitHub private repo 생성 및 push
4. Overleaf 연동 가이드 안내

**매개변수:**
| 항목 | 필수 | 기본값 |
|------|------|--------|
| 제목 (title) | O | - |
| 저널 (journal) | O | - |
| 저자 (authors) | X | "Jiho Yeo" |
| 소속 (affiliation) | X | "Gachon University" |
| 레포명 (repo) | X | 제목에서 자동 생성 |
| 경로 (path) | X | `~/research/` |

### 저널 약어

| 약어 | 저널 |
|------|------|
| TRC | Transportation Research Part C |
| TRB | Transportation Research Part B |
| TRR | Transportation Research Record |
| CEUS | Computers, Environment and Urban Systems |
| JTG | Journal of Transport Geography |

## Overleaf 연동

1. Overleaf → "New Project" → "Import from GitHub"
2. 생성된 GitHub repo 선택
3. 이후 Overleaf 메뉴에서 GitHub pull/push 사용

> **참고:** Overleaf Premium 이상 플랜 필요

## 커스터마이징

`~/.claude/commands/new-paper.md`를 직접 편집하여:
- 기본 저자/소속 변경
- 섹션 구조 변경
- 다른 저널 템플릿 추가

## 요구사항

- [Claude Code](https://claude.ai/code) 설치
- `gh` CLI 설치 및 인증 (`gh auth login`)
- Git 설치
