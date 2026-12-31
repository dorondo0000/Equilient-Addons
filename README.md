# Equilient 애드온

[English](README.en.md)

[Equilient](https://github.com/eiqq/Equilient)에 넣는 작은 애드온 모음입니다. 기능 하나가 애드온 하나라서 필요한 것만 받으면 됩니다. 따로 만든 것이고 Equilient 공식 애드온은 아닙니다.

| 애드온 | 하는 일 | 받기 |
| --- | --- | --- |
| **키 검색** | 키 설정 화면에서 이름, 키, 분류로 찾습니다. 겹친 키, 빈 키, 바꾼 키만 볼 수 있고, 키보드 그림으로도 봅니다. 모두 초기화 버튼은 두 번 눌러야 합니다. | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| **FPS와 좌표** | 구석에 FPS, 평균, 하위 1%·0.1%, 좌표, 방향을 보여 줍니다. 서버가 F3 좌표를 감추면 여기서도 감춥니다. | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| **야간 투시** | `H`로 켜고 끕니다. 게임의 밝기 설정은 바꾸지 않습니다. | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| **조준점 정확히 가운데** | 조준점을 창의 정확한 가운데에 놓습니다. 원래는 GUI 반 픽셀까지 비껴 있습니다. 리소스팩의 조준점도 됩니다. | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| **채팅 시간** | 채팅 줄에 마우스를 올리면 언제 온 말인지 나옵니다. 모든 줄 앞에 적을 수도 있습니다. | [chat_time.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_time.eqa) |
| **채팅 얼굴** | 이름 앞에 그 플레이어의 얼굴이 나옵니다. 플러그인이 보낸 채팅과 접속·사망 메시지에도 나옵니다. | [chat_faces.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_faces.eqa) |
| **나가기 전에 묻기** | 연결 끊기를 누르면 한 번 묻습니다. | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| **서버렌즈** | 서버 목록에 주소를 보여 주고, 직접 연결에 적고 있는 주소의 서버를 미리 보여 줍니다. | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| **언어 바꾸기** | 골라 둔 언어들을 키 하나로 바꿉니다. 조작에서 키 두 개를 정해 주세요. | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |

![채팅 얼굴과 채팅 시간](pictures/chat.png)

![키 검색의 키보드 그림](pictures/keys.png)

![FPS와 좌표](pictures/fps.png)

## 넣는 법

1. 런처에서 Equilient를 최신으로 업데이트합니다. 2026년 12월 31일에 들어간 기능을 쓰기 때문에 그 전 것에서는 오류가 납니다.
2. 인스턴스를 고르고 **편집**을 누릅니다.
3. **애드온 추가...** 를 누르고 받은 `.eqa` 파일을 고릅니다. 창에 끌어다 놓아도 됩니다.

설정은 게임의 Equilient 설정에, 키는 조작에 애드온 이름으로 나옵니다. 마인크래프트 26.3에서 시험했습니다.

## 알아 두면 좋은 것

- **채팅 얼굴:** 이름 바로 앞에 얼굴을 넣으면 서버가 쓰는 드문 클릭 기능 몇 가지가 그 줄에서 빠질 수 있습니다. 설정에서 얼굴 자리를 "줄 맨 앞"으로 바꾸면 모두 원래대로입니다.
- **채팅 얼굴, 채팅 시간:** 서명된 채팅은 게임이 "수정됨" 표시를 붙입니다. 채팅 시간은 "모든 줄 앞에 시각 적기"를 켰을 때만 그렇습니다.
- **채팅 얼굴:** 다른 세션을 보는 동안 온 말에는 얼굴이 없습니다.
- **채팅 시간:** F3+T를 누르거나 언어를 바꾸면 그 전에 온 말의 시각은 잊습니다.
- **서버렌즈:** 미리 보기는 버튼 아래에 자리가 있을 때만 나옵니다. GUI 크기가 크면 안 보일 수 있습니다.
- 이 애드온들은 웹에 아무것도 보내지 않습니다.

## 직접 묶기

`python tools/pack.py`를 돌리면 `build` 폴더에 `.eqa` 파일이 생깁니다.
