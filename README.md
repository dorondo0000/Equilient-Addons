# Equilient 애드온

[English](README.en.md)

[Equilient](https://github.com/eiqq/Equilient)에 넣는 애드온 모음입니다. 필요한 것만 받으면 됩니다. 따로 만든 것이고 Equilient 공식 애드온은 아닙니다.

| 애드온 | 한 줄 요약 | 받기 |
| --- | --- | --- |
| [채팅 꾸미기](#chat_extras) | 얼굴, 시각, 우클릭 메뉴, 되풀이된 말 묶기 | [chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa) |
| [키 검색](#key_search) | 키 설정 화면에서 검색, 거르기, 키보드 그림 | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| [FPS와 좌표](#fps_coords) | 구석에 FPS, 하위 1%, 좌표, 방향 | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| [야간 투시](#night_vision) | `H`로 어두운 곳을 밝게 | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| [조준점 정확히 가운데](#exact_crosshair) | 조준점을 창의 정확한 가운데에 | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| [나가기 전에 묻기](#ask_before_leaving) | 연결 끊기를 누르면 한 번 확인 | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| [서버렌즈](#server_lens) | 서버 목록에 주소, 직접 연결에 미리 보기 | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| [언어 바꾸기](#language_switch) | 골라 둔 언어를 키 하나로 바꾸기 | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |

## 넣는 법

1. 런처에서 Equilient를 최신으로 업데이트합니다. 2026년 12월 31일에 들어간 기능을 쓰기 때문에 그 전 것에서는 오류가 납니다.
2. 인스턴스를 고르고 **편집**을 누릅니다.
3. **애드온 추가...** 를 누르고 받은 `.eqa` 파일을 고릅니다. 창에 끌어다 놓아도 됩니다.

설정은 게임의 Equilient 설정에, 키는 조작에 애드온 이름으로 나옵니다. 마인크래프트 26.3에서 시험했습니다. 웹에 무언가를 보내는 애드온은 없습니다.

---

<a id="chat_extras"></a>

## 채팅 꾸미기

- **얼굴:** 이름 앞에 그 플레이어의 얼굴이 나옵니다. 접속·사망 메시지와 플러그인이 보낸 채팅에도 나옵니다. 얼굴을 클릭하면 그 사람에게 귓말을 적습니다.
- **시각:** 줄에 마우스를 올리면 언제 온 말인지 나옵니다. 모든 줄 앞에 적을 수도 있습니다.
- **우클릭 메뉴:** 글, 시각, 링크, 보낸 사람을 복사하거나 내 화면에서 그 줄을 지웁니다.
- **묶기:** 같은 말이 이어서 오면 한 줄로 묶고 횟수를 적습니다.

기능마다 설정에서 따로 끌 수 있습니다.

![얼굴, 시각, 되풀이된 말 묶기](pictures/ko/chat.png)

![우클릭 메뉴](pictures/ko/menu.png)

**알아 둘 것**

- 이름 바로 앞에 얼굴을 넣으면 서버가 쓰는 드문 클릭 기능 몇 가지가 그 줄에서 빠질 수 있습니다. 얼굴 자리를 "줄 맨 앞"으로 바꾸면 모두 원래대로입니다.
- 서명된 채팅에 얼굴이나 시각을 넣으면 게임이 "수정됨" 표시를 붙입니다.
- 다른 세션을 보는 동안 온 말에는 얼굴이 없습니다. F3+T를 누르거나 언어를 바꾸면 그 전에 온 말의 시각은 잊습니다.

[받기: chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa)

---

<a id="key_search"></a>

## 키 검색

이름, 키, 분류로 찾습니다. 겹친 키, 빈 키, 바꾼 키만 볼 수 있고 순서도 바꿀 수 있습니다.

**키보드**를 누르면 어떤 키를 쓰고 있는지 그림으로 보여 줍니다. 겹친 키는 빨간색입니다. 그림의 키를 누르면 그 키의 기능만 목록에 나옵니다.

키를 모두 초기화하는 버튼은 두 번 눌러야 동작합니다.

![검색](pictures/ko/list.png)

![키보드 그림](pictures/ko/keys.png)

[받기: key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa)

---

<a id="fps_coords"></a>

## FPS와 좌표

최근 5초의 평균, 하위 1%, 하위 0.1% FPS와 좌표, 바라보는 방향을 보여 줍니다. 놓을 구석, 거리, 소수점, 글자색을 고를 수 있고, 키를 정해 두면 한 번에 숨깁니다.

서버가 F3의 좌표를 감추면 여기서도 감춥니다.

![FPS와 좌표](pictures/ko/fps.png)

[받기: fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa)

---

<a id="night_vision"></a>

## 야간 투시

`H`로 켜고 끕니다. 게임의 밝기 설정은 바꾸지 않습니다. 얼마나 밝게 할지와 다음에도 켜 둘지를 설정에서 고릅니다.

![왼쪽은 끈 것, 오른쪽은 켠 것](pictures/night_vision.png)

*왼쪽은 끈 것, 오른쪽은 켠 것*

[받기: night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa)

---

<a id="exact_crosshair"></a>

## 조준점 정확히 가운데

원래 조준점은 창 크기에 따라 GUI 반 픽셀까지 비껴 있습니다. 이 애드온은 창의 픽셀에 맞춰 정확히 가운데에 놓습니다. 리소스팩의 조준점도 됩니다.

![왼쪽은 원래, 오른쪽은 애드온. 빨간 선이 창의 한가운데입니다](pictures/exact_crosshair.png)

*왼쪽은 원래, 오른쪽은 애드온. 빨간 선이 창의 한가운데입니다*

[받기: exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa)

---

<a id="ask_before_leaving"></a>

## 나가기 전에 묻기

ESC 화면에서 실수로 연결 끊기를 눌러도 바로 나가지 않습니다. 창을 닫을 때는 묻지 않습니다.

![확인 화면](pictures/ko/leave.png)

[받기: ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa)

---

<a id="server_lens"></a>

## 서버렌즈

서버 목록에서 이름 옆에 주소를 보여 줍니다. 직접 연결과 서버 추가에서는 적고 있는 주소의 서버를 미리 보여 줍니다.

![서버 목록의 주소](pictures/ko/servers.png)

![직접 연결의 미리 보기](pictures/ko/preview.png)

**알아 둘 것**

- 미리 보기는 버튼 아래에 자리가 있을 때만 나옵니다. GUI 크기가 크면 안 보일 수 있습니다.

[받기: server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa)

---

<a id="language_switch"></a>

## 언어 바꾸기

조작에서 키 두 개를 정해 주세요. 하나는 다음 언어로 바꾸고, 하나는 바꿔 가며 쓸 언어를 고르는 화면을 엽니다.

![언어 고르기](pictures/ko/lang.png)

[받기: language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa)

---

## 직접 묶기

`python tools/pack.py`를 돌리면 `build` 폴더에 `.eqa` 파일이 생깁니다.
