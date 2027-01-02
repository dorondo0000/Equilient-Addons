# Equilient 애드온

[English](README.en.md)

[Equilient](https://github.com/eiqq/Equilient)에 넣는 애드온 모음입니다. 필요한 것만 받으면 됩니다. 따로 만든 것이고 Equilient 공식 애드온은 아닙니다.

| 애드온 | 한 줄 요약 | 받기 |
| --- | --- | --- |
| [채팅 꾸미기](#chat_extras) | 얼굴, 시각, 우클릭 메뉴, 되풀이된 말 묶기 | [chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa) |
| [채팅 킥 방지](#chat_guard) | 빨리 쳐도 도배로 쫓겨나지 않게 | [chat_guard.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_guard.eqa) |
| [키 검색](#key_search) | 키 설정 화면에서 검색, 거르기, 키보드 그림 | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| [FPS와 좌표](#fps_coords) | 구석에 FPS, 하위 1%, 좌표, 방향 | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| [야간 투시](#night_vision) | `H`로 어두운 곳을 밝게 | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| [조준점 정확히 가운데](#exact_crosshair) | 조준점을 창의 정확한 가운데에 | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| [나가기 전에 묻기](#ask_before_leaving) | 연결 끊기를 누르면 한 번 확인 | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| [서버렌즈](#server_lens) | 서버 목록에 주소, 직접 연결에 미리 보기 | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| [언어 바꾸기](#language_switch) | 골라 둔 언어를 키 하나로 바꾸기 | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |
| [끝없는 저장된 단축 바](#saved_hotbars) | 아이템과 단축 바를 끝없이 저장해 두는 상자 | [saved_hotbars.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/saved_hotbars.eqa) |
| [NBT 자동완성](#nbt_autocomplete) | 명령어의 NBT 태그와 값을 제안 | [nbt_autocomplete.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/nbt_autocomplete.eqa) |
| [스크린카피](#screencopy) | 스크린샷을 클립보드에 복사하고 디스코드로 보내기 | [screencopy.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/screencopy.eqa) |
| [탭 소리와 알림](#session_alerts) | 뒤에 있는 탭의 소리를 듣고, 나를 부르면 알림 | [session_alerts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/session_alerts.eqa) |
| [서버 이동 전에 묻기](#ask_before_transfer) | 서버가 다른 서버로 보내기 전에 확인 | [ask_before_transfer.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_transfer.eqa) |
| [디시 새 글](#dc_new_posts) | 디시인사이드 갤러리의 새 글을 채팅에 | [dc_new_posts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/dc_new_posts.eqa) |
| [리브랜드](#rebrand) | 서버에 보이는 클라이언트 이름 바꾸기 | [rebrand.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/rebrand.eqa) |

## 넣는 법

1. 런처에서 Equilient를 최신으로 업데이트합니다. 2026년 12월 31일에 들어간 기능을 쓰기 때문에 그 전 것에서는 오류가 납니다.
2. 인스턴스를 고르고 **편집**을 누릅니다.
3. **애드온 추가...** 를 누르고 받은 `.eqa` 파일을 고릅니다. 창에 끌어다 놓아도 됩니다.

설정은 게임의 Equilient 설정에, 키는 조작에 애드온 이름으로 나옵니다. 마인크래프트 26.3에서 시험했습니다. 웹을 쓰는 애드온은 스크린카피와 디시 새 글뿐이고, 쓰기 전에 게임이 한 번 묻습니다.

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

<a id="chat_guard"></a>

## 채팅 킥 방지

서버는 채팅을 연달아 10개 보내면 쫓아냅니다. 이 애드온은 서버와 똑같이 세다가, 쫓겨날 채팅만 잠깐 붙들었다가 1초에 하나씩 보냅니다.

- **남은 수:** 3개 아래로 남으면 채팅창 오른쪽에 몇 개를 더 보낼 수 있는지 나옵니다. 기다리는 채팅이 있으면 그 수가 나옵니다.
- **너무 빠르면:** 잠깐 뒤에 보내기, 보내지 않기, 경고만 가운데서 고릅니다.
- **명령어:** 서버처럼 채팅과 따로 셉니다.

![채팅 3개가 차례를 기다리는 중](pictures/ko/chat_guard.png)

**알아 둘 것**

- 마인크래프트 서버의 기본 기준에 맞췄습니다. 플러그인으로 더 엄하게 막는 서버라면 설정에서 연달아 보낼 수 있는 수를 낮춰 주세요.
- 서버를 나가면 기다리던 채팅은 보내지 않습니다.

[받기: chat_guard.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_guard.eqa)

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

<a id="saved_hotbars"></a>

## 끝없는 저장된 단축 바

게임에는 저장된 단축 바가 아홉 줄뿐이지만 여기에는 천 줄까지 넣을 수 있습니다. 가방 화면 옆의 엔더 상자 단추나 조작에서 정한 키로 엽니다.

- **저장:** 아이템을 Shift+클릭하면 베껴서 저장합니다. 가진 아이템은 그대로입니다. 줄 왼쪽의 화살표를 누르면 한 줄을 통째로 저장합니다.
- **꺼내기:** 저장된 아이템을 Shift+클릭하면 가방으로, 줄 왼쪽의 화살표를 누르면 한 줄이 단축 바로 나옵니다. 크리에이티브에서만 됩니다.
- **정리:** Delete로 지우고 Ctrl+Z로 되돌립니다. 이름으로 찾을 수 있습니다.

상자 안에 든 것도 설명에 나옵니다. 모든 서버와 탭이 같은 상자를 씁니다.

![저장된 단축 바](pictures/ko/saved_hotbars.png)

![가방 화면의 단추](pictures/ko/saved_hotbars_button.png)

**알아 둘 것**

- 접속한 서버에 없는 아이템은 꺼낼 수 없지만 저장된 것은 그대로 남습니다.
- Kevin Stefan의 Infinite Saved Hotbars 모드에서 생각을 얻어 새로 만들었습니다.

[받기: saved_hotbars.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/saved_hotbars.eqa)

---

<a id="nbt_autocomplete"></a>

## NBT 자동완성

채팅창에서 `/give`, `/summon`, `/data` 같은 명령어를 적을 때 쓸 수 있는 NBT 태그와 값을 보여 줍니다. 아이템 구성요소의 값과 글 구성요소, 입자의 옵션도 됩니다.

여기에 맞는 태그가 먼저 나오고, 효과가 없는 태그는 맨 뒤로 갑니다. 제안에 마우스를 올리면 어떤 값을 적는 자리인지 나옵니다. `/execute ... run` 뒤에서도 됩니다.

![크리퍼에 쓸 수 있는 태그](pictures/ko/nbt.png)

![아이템 이름의 색](pictures/ko/nbt_value.png)

**알아 둘 것**

- 마인크래프트 26.3의 이름과 태그가 들어 있습니다. 서버에 없는 것은 빼고 보여 줍니다.
- 한 번에 100개까지 나옵니다. 몇 글자를 더 적으면 줄어듭니다.
- mt1006의 [NBT Autocomplete](https://github.com/mt1006/mc-nbtac-mod) 모드를 옮긴 것입니다. 이 애드온만 원본과 같은 LGPL-3.0입니다.

[받기: nbt_autocomplete.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/nbt_autocomplete.eqa)

---

<a id="screencopy"></a>

## 스크린카피

스크린샷 키를 누르면 사진이 바로 클립보드에 들어갑니다. 디스코드 대화에 붙여 넣기만 하면 됩니다.

설정에서 웹훅 주소를 적고 **디스코드로 보내기**를 켜면 정한 채널로 바로 보냅니다. 결과는 채팅에 한 줄로 나옵니다.

![사진을 찍은 뒤](pictures/ko/screencopy.png)

**알아 둘 것**

- 디스코드로 보내기는 꺼져 있습니다. 켜면 웹에 연결해도 되는지 게임이 한 번 묻습니다.
- 웹훅 주소는 비밀번호처럼 다뤄 주세요. 설정 화면에서는 가려져 있습니다.
- 디스코드로 보내는 사진은 파일로도 남습니다. 1MB가 넘으면 JPEG로 줄여서 보냅니다.
- ImUrX의 Screencopy 모드에서 생각을 얻어 새로 만들었습니다.

[받기: screencopy.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/screencopy.eqa)

---

<a id="session_alerts"></a>

## 탭 소리와 알림

서버를 탭으로 여러 개 열어 두고 쓰는 사람을 위한 애드온입니다.

- **소리:** 보고 있지 않은 탭의 소리도 들려줍니다. 크기를 따로 정합니다.
- **알림:** 다른 탭에서 내 이름이나 정해 둔 말이 나오거나 귓말이 오면 화면 구석에 알립니다. 접속이 끝나거나 연결이 끊겨도 알려 줍니다.
- **이동:** 조작에서 키를 정해 두면 마지막으로 알린 탭으로 바로 갑니다.

탭을 우클릭하면 서버마다 소리와 알림을 따로 정할 수 있습니다. 다른 창을 보고 있을 때는 작업 표시줄에서 깜빡입니다.

![탭의 우클릭 메뉴와 알림](pictures/ko/session_alerts.png)

**알아 둘 것**

- 뒤에 있는 탭의 소리는 처음에 꺼져 있습니다.

[받기: session_alerts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/session_alerts.eqa)

---

<a id="ask_before_transfer"></a>

## 서버 이동 전에 묻기

서버가 나를 다른 서버로 보내려고 하면 먼저 묻습니다.

- **자동 이동:** 옮겨 갈 서버의 인원을 계속 확인하다가 자리가 나면 저절로 옮깁니다. 몇 명일 때 옮길지는 설정에서 정합니다.
- **새 탭으로:** 지금 서버에 남은 채로 옮겨 갈 서버를 새 탭으로 엽니다.

![확인 화면](pictures/ko/transfer.png)

**알아 둘 것**

- 한 주소 안에서 서버를 바꾸는 방식(벨로시티, 번지코드)은 게임이 이동으로 보지 않아서 묻지 않습니다.

[받기: ask_before_transfer.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_transfer.eqa)

---

<a id="dc_new_posts"></a>

## 디시 새 글

갤러리 주소를 설정에 붙여 넣으면 새 글이 올라올 때마다 말머리, 제목, 글쓴이를 알려 줍니다. 누르면 그 글이 열립니다. 일반, 마이너, 미니 갤러리 모두 됩니다.

채팅 대신 단축 바 위나 화면 구석에 띄울 수도 있습니다. 확인 간격, 소리, 유동 IP와 고정닉 ID 표시, 글이 적은 계정을 빨갛게 표시하기를 설정에서 고릅니다.

![채팅에 나온 새 글 (예시)](pictures/ko/dc_new_posts.png)

**알아 둘 것**

- 디시인사이드의 공개된 목록만 읽습니다. 처음에 웹에 연결해도 되는지 게임이 한 번 묻습니다.

[받기: dc_new_posts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/dc_new_posts.eqa)

---

<a id="rebrand"></a>

## 리브랜드

서버는 접속한 사람의 클라이언트 이름을 볼 수 있습니다. 그 이름을 `vanilla`, `fabric`, 직접 적은 이름 가운데서 고릅니다. 다음에 접속할 때부터 적용됩니다.

![설정](pictures/ko/rebrand.png)

**알아 둘 것**

- 바뀌는 것은 이름뿐입니다. 서버가 금지한 것을 써도 되는 것은 아닙니다.

[받기: rebrand.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/rebrand.eqa)

---

## 직접 묶기

`python tools/pack.py`를 돌리면 `build` 폴더에 `.eqa` 파일이 생깁니다.

## 라이선스

[MIT](LICENSE)입니다. NBT 자동완성만 원본 모드와 같은 [LGPL-3.0](addons/nbt_autocomplete/LICENSE)입니다.
