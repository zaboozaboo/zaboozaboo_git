#!/usr/bin/env bash
# 이 저장소의 .claude/skills/* 를 ~/.claude/skills 로 복사해 모든 프로젝트에서 쓰게 합니다.
# 사용법: 저장소를 받은 뒤 `bash install-skills.sh`
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/.claude/skills"
DEST="${HOME}/.claude/skills"
mkdir -p "$DEST"
for d in "$SRC"/*/; do
  name="$(basename "$d")"
  rm -rf "${DEST:?}/$name"
  cp -r "$d" "$DEST/$name"
  echo "installed: $name"
done
echo
echo "필요 패키지: python3 -m pip install pillow openai"
echo "GPT 이미지 생성: OPENAI_API_KEY 환경변수를 설정하세요."
