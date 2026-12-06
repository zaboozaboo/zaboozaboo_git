#!/usr/bin/env bash
# 공용 스킬 폴더(.agents/skills)를 내 컴퓨터 전역에 설치합니다.
#   ~/.agents/skills/<스킬>   : 원본 (Codex/ChatGPT 쪽이 여기서 읽음)
#   ~/.claude/skills/<스킬>   : 원본을 가리키는 링크 (Claude Code가 읽음)
# 한 곳만 고치면 양쪽에 같이 반영됩니다.
# 사용법: bash install-skills.sh
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/.agents/skills"
SHARED="${HOME}/.agents/skills"
CLAUDE="${HOME}/.claude/skills"
mkdir -p "$SHARED" "$CLAUDE"
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  rm -rf "${SHARED:?}/$name"
  cp -R "$d" "$SHARED/$name"
  rm -rf "${CLAUDE:?}/$name"
  ln -s "$SHARED/$name" "$CLAUDE/$name"
  echo "installed: $name"
done
chmod +x "$SHARED"/pixeltamer/scripts/pixeltamer "$SHARED"/pixeltamer/scripts/*.sh 2>/dev/null || true

echo
echo "다음 단계 (무료 GPT 연동):"
echo "  1) python3 -m pip install pillow"
echo "  2) npm install -g @openai/codex && codex login   # ChatGPT 계정으로 로그인"
echo "  3) ~/.agents/skills/pixeltamer/scripts/pixeltamer doctor   # codex 백엔드 확인"
echo "  OPENAI_API_KEY 는 설정하지 마세요. 설정돼 있으면 유료 API가 먼저 쓰입니다."
