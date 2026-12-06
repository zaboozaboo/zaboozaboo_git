# 작업 지침 (Codex · Claude 공용)

이 저장소는 픽셀 아트 게임 제작용 스킬을 Claude Code와 Codex가 함께 쓰도록 담고 있다.
스킬 원본은 `.agents/skills/`이고, `.claude/skills`는 같은 폴더를 가리킨다. 자세한 설명은 `SKILLS.md`.

## 비용 규칙 (최우선)

- 사용자는 ChatGPT 구독만 쓴다. 종량제 API, 추가 크레딧 구매 등 **별도 요금이 드는 경로는 절대 쓰지 않는다.**
- `OPENAI_API_KEY`를 만들거나 쓰지 않는다. 발견하면 보고만 하고 삭제는 사용자에게 묻는다.
- Codex는 ChatGPT 계정으로 로그인돼 있어야 한다(`codex login status`에 "ChatGPT"). API 키 로그인 상태면 작업을 멈추고 알린다.
- 사용 한도에 도달하면 다른 방법으로 우회하지 말고 멈춘 뒤 보고한다.

## 이미지 생성 → 도트 변환

- **Codex에서**: 내장 이미지 생성 기능으로 만든다(구독에 포함). pixeltamer 스크립트는 필요 없다.
- **Claude에서**: `pixeltamer` 스킬을 `--backend codex`로만 쓴다. `api`, `codex-images` 금지.
- 도트화: `python .agents/skills/pixelize/scripts/pixelize.py --input raw.png --output sprite.png --size 32 --palette db32`
- 처음부터 손으로 찍는 도트는 `pixel-art-studio` 스킬.
- 픽셀 규칙: 하나의 픽셀 크기, 정수 배율, Nearest 필터, 게임 전체에 한 팔레트.

## 설치 작업 (사용자가 "설치해줘"라고 하면)

Windows:
1. 저장소 폴더에서 `powershell -ExecutionPolicy Bypass -File .\install-skills.ps1`
2. `python -m pip install pillow`
3. 출력의 경고(API 키, 로그인 방식, bash 없음)를 사용자에게 그대로 보고한다.

macOS/Linux: `bash install-skills.sh` 후 `python3 -m pip install pillow`.

설치 확인: `%USERPROFILE%\.agents\skills`와 `%USERPROFILE%\.claude\skills`에 `pixeltamer`, `pixel-art-studio`, `pixelize`가 모두 보여야 한다.

## 검증 작업 (사용자가 "확인해줘"라고 하면, 이미지 1장만)

1. `codex login status`가 ChatGPT 로그인인지 확인. 아니면 중단.
2. 이미지 생성: "a single knight character for a 2D game, flat pixel art style, front view, plain white background" → `test/raw.png`
3. 도트화: `pixelize.py --input test/raw.png --output test/knight_32.png --size 32 --palette db32`
4. 확인: `knight_32.png`가 32x32이고 색이 32개 이하인지 Pillow로 검사.
5. 단계별로 성공/실패와 결과 파일 경로를 보고한다. 실패하면 오류 메시지 원문을 보여 준다.
