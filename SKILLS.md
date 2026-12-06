# 게임 제작용 스킬 (Claude + GPT 공용)

모든 스킬은 무료(MIT)이고, GPT 이미지는 유료 API 대신 ChatGPT 계정(Codex 로그인)으로 생성합니다.

## 폴더 구조

```
.agents/skills/          ← 원본. Codex(GPT)가 읽는 표준 위치
  pixel-art-studio/
  pixeltamer/
  pixelize/
.claude/skills  →  ../.agents/skills   (링크. Claude Code가 읽음)
```

스킬은 양쪽 모두 `SKILL.md` 형식이라 한 폴더를 같이 씁니다. 이 저장소를 열면 Claude Code와 Codex 모두 자동으로 인식합니다.

## 내 컴퓨터 전역 설치

```bash
git clone -b ccr-c31ee43a-8h43v9 https://github.com/zaboozaboo/zaboozaboo_git.git
cd zaboozaboo_git && bash install-skills.sh
python3 -m pip install pillow
npm install -g @openai/codex && codex login
```

`~/.agents/skills`(Codex)에 복사하고, `~/.claude/skills`(Claude)에는 링크를 만듭니다.

Windows(PowerShell, 링크 대신 복사):

```powershell
New-Item -ItemType Directory -Force $HOME\.agents\skills, $HOME\.claude\skills | Out-Null
Copy-Item -Recurse -Force .agents\skills\* $HOME\.agents\skills\
Copy-Item -Recurse -Force .agents\skills\* $HOME\.claude\skills\
```

## 스킬

| 스킬 | 하는 일 | 비용 | 출처 (MIT) |
| --- | --- | --- | --- |
| `pixel-art-studio` | AI가 도트를 한 픽셀씩 직접 찍고 결과를 보며 수정. 스프라이트, 타일셋, 애니메이션, 스프라이트시트+JSON | 무료 (Pillow) | [Gamezxz/pixel-art-studio](https://github.com/Gamezxz/pixel-art-studio) |
| `pixeltamer` | GPT 이미지 생성·편집·합성. `codex` 백엔드로 ChatGPT 계정 사용 | API 비용 없음 (ChatGPT 계정 한도 사용) | [gabelul/pixeltamer-gpt-image-skill](https://github.com/gabelul/pixeltamer-gpt-image-skill) |
| `pixelize` | 생성한 이미지를 진짜 도트로 변환 (Nearest 축소, 팔레트 제한, 알파 정리, 외곽선) | 무료, 오프라인 | [ianlintner/ai-pixel-art-image-generation](https://github.com/ianlintner/ai-pixel-art-image-generation)의 pixelize.py만 분리 |

추천 흐름: `pixeltamer`로 생성 → `pixelize`로 32x32·db32 도트화 → 기존 타일 옆에서 1배율로 확인. 처음부터 도트로 그릴 땐 `pixel-art-studio`.

## 무료로 쓰기 위한 주의

- pixeltamer의 `SKILL.md` 맨 위에 "항상 `--backend codex`, 유료 API 금지, 한도 도달 시 멈추고 알릴 것" 규칙을 넣어 고정했습니다.
- 추가로 셸 설정에 `export PIXELTAMER_BACKEND=codex`를 넣으면 직접 실행할 때도 고정됩니다. `OPENAI_API_KEY`는 만들지 마세요(종량제 과금).
- 한도를 다 쓰면 ChatGPT/Codex 화면에서 추가 크레딧 구매를 권할 수 있는데, 구매하지 않으면 다음 한도 초기화까지 기다리기만 하면 됩니다.
- `--backend codex-images`는 쓰지 마세요. ChatGPT 내부 경로를 직접 호출하는 비공식 방식입니다. 기본 `codex` 백엔드는 공식 Codex CLI의 이미지 생성 기능을 씁니다.
- Codex 이미지 생성은 ChatGPT 요금제의 사용 한도 안에서 동작합니다. 플랜별 한도는 OpenAI 정책을 따릅니다.

## 검토했지만 넣지 않은 것

| 스킬 | 이유 |
| --- | --- |
| ai-pixel-art-image-generation (전체) | 생성 부분이 유료 API 키 전용. 무료인 도트화 부분만 `pixelize`로 분리 |
| [crsolver/claude-pxl](https://github.com/crsolver/claude-pxl) | pixel-art-studio와 역할이 겹치고 Node 22.18+ 필요 |
| [kitao/pyxel-skill](https://github.com/kitao/pyxel-skill) | Pyxel 엔진 전용 |
| [dshark3y/gpt-image-2-skill](https://github.com/dshark3y/gpt-image-2-skill) | 유료 API 전용, 라이선스 표기 없음 |
