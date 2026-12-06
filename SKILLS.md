# 게임 제작용 Claude 스킬

`.claude/skills/` 안의 스킬은 이 저장소를 연 Claude Code 세션에서 자동으로 쓸 수 있습니다.
모든 프로젝트(전역)에서 쓰려면 내 컴퓨터에서 아래를 실행하세요.

```bash
git clone https://github.com/zaboozaboo/zaboozaboo_git.git
cd zaboozaboo_git && bash install-skills.sh
python3 -m pip install pillow openai
```

Windows(PowerShell):

```powershell
Copy-Item -Recurse -Force .claude\skills\* $HOME\.claude\skills\
```

## 설치한 스킬

| 스킬 | 하는 일 | 필요한 것 | 출처 (MIT) |
| --- | --- | --- | --- |
| `pixel-art-studio` | Claude가 도트를 한 픽셀씩 직접 찍고, 결과를 보고 고치기를 반복. 스프라이트, 타일셋, 애니메이션, 스프라이트시트+JSON 출력 | Python, Pillow | [Gamezxz/pixel-art-studio](https://github.com/Gamezxz/pixel-art-studio) |
| `ai-pixel-art-image-generation` | GPT 이미지(gpt-image-2)로 생성한 뒤 도트화(Nearest 축소, 팔레트 제한, 알파 정리). Tiled 맵 출력 | `OPENAI_API_KEY`, openai, Pillow (배경 제거는 rembg 선택) | [ianlintner/ai-pixel-art-image-generation](https://github.com/ianlintner/ai-pixel-art-image-generation) |

사용 예: "32x32 기사 캐릭터 걷기 애니메이션 도트로 그려줘", "GPT로 숲 타일셋 만들어서 16x16 도트로 바꿔줘"

## 검토했지만 설치하지 않은 것

| 스킬 | 이유 |
| --- | --- |
| [gabelul/pixeltamer](https://github.com/gabelul/pixeltamer-gpt-image-skill) | 범용 이미지 생성은 우수. 단 API 키 없이 쓰는 모드가 ChatGPT 내부 경로(chatgpt.com/backend-api)를 Codex 로그인 토큰으로 호출하는 비공식 방식이라 제외. 포스터·UI 등 일반 이미지가 필요하면 추가 고려 |
| [crsolver/claude-pxl](https://github.com/crsolver/claude-pxl) | 좋은 도트 DSL이지만 pixel-art-studio와 역할이 겹치고 Node 22.18+ 필요 |
| [kitao/pyxel-skill](https://github.com/kitao/pyxel-skill) | Pyxel 엔진 전용. Pyxel로 레트로 게임을 만들 때만 추가 |
| [dshark3y/gpt-image-2-skill](https://github.com/dshark3y/gpt-image-2-skill) | 라이선스 표기 없음 |

모든 스킬은 무료(MIT)입니다. 단 GPT 이미지 생성은 OpenAI API 사용료가 따로 듭니다.
