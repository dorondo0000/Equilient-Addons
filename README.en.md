# Add-ons for Equilient

[한국어](README.md)

Add-ons for [Equilient](https://github.com/eiqq/Equilient). Take only what you need. They are made independently and are not official Equilient add-ons.

| Add-on | In short | Download |
| --- | --- | --- |
| [Chat Extras](#chat_extras) | Faces, times, a menu on right click, repeated lines joined | [chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa) |
| [Key Search](#key_search) | Search, filters and a keyboard in Controls | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| [FPS and Coordinates](#fps_coords) | Frame rate, lows, position and facing in a corner | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| [Night Vision](#night_vision) | See in the dark with `H` | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| [Exact Crosshair](#exact_crosshair) | The crosshair in the exact middle of the window | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| [Ask before Leaving](#ask_before_leaving) | A question before Disconnect | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| [Server Lens](#server_lens) | Addresses in the server list, a preview in Direct Connection | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| [Language Switch](#language_switch) | Change between chosen languages with one key | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |

## Installing

1. Update Equilient in its launcher. The add-ons use functions added on 31 December 2026 and stop with an error in older builds.
2. Select an instance and press **Edit**.
3. Press **Add add-on...** and choose the `.eqa` file, or drag it onto the window.

Settings are in the Equilient options and keys are in Controls, both under the name of the add-on. Tested with Minecraft 26.3. None of the add-ons sends anything to the web.

---

<a id="chat_extras"></a>

## Chat Extras

- **Faces:** the face of the player in front of the name, also in join and death messages and in chat sent by plugins. Click a face to write to that player.
- **Time:** point at a line to see when it arrived, or write the time in front of every line.
- **Menu on right click:** copy the text, time, links or sender, or delete the line from your screen.
- **Repeated lines:** the same line twice in a row becomes one with a counter.

Each part can be switched off in the settings.

![Faces, the time of a line and a joined line](pictures/en/chat.png)

![The menu on right click](pictures/en/menu.png)

**Good to know**

- With the face right before the name, a few rare click actions of servers can get lost in that line. Set the place to "Start of the line" to keep all of them.
- The game marks signed messages as modified when a face or a time is added.
- Lines that arrived while you looked at another session have no face. F3+T and changing the language forget the times of earlier lines.

[Download chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa)

---

<a id="key_search"></a>

## Key Search

Search by name, key or category. Show only conflicts, unbound or changed keys, and change the order.

**Keyboard** shows which keys are in use, with conflicts in red. Click a key there to list only what it does.

The button that resets every key has to be clicked twice.

![Searching](pictures/en/list.png)

![The keyboard](pictures/en/keys.png)

[Download key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa)

---

<a id="fps_coords"></a>

## FPS and Coordinates

The average, 1% low and 0.1% low of the last five seconds, your position and where you look. Choose the corner, distance, decimals and color. A key hides all of it.

Where the server hides the position in F3, it is hidden here too.

![FPS and Coordinates](pictures/en/fps.png)

[Download fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa)

---

<a id="night_vision"></a>

## Night Vision

On and off with `H`. Your brightness setting stays as it is. The settings hold how bright it gets and whether it stays on for the next start.

![Off on the left, on on the right](pictures/night_vision.png)

*Off on the left, on on the right.*

[Download night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa)

---

<a id="exact_crosshair"></a>

## Exact Crosshair

The crosshair of the game is off by up to half a GUI pixel, depending on the size of the window. This add-on places it on the pixels of the window instead. It works with the crosshair of your resource pack.

![The game on the left, the add-on on the right. The red lines are the middle of the window](pictures/exact_crosshair.png)

*The game on the left, the add-on on the right. The red lines are the middle of the window.*

[Download exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa)

---

<a id="ask_before_leaving"></a>

## Ask before Leaving

Pressing Disconnect by accident no longer leaves the server at once. Closing the window does not ask.

![The question](pictures/en/leave.png)

[Download ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa)

---

<a id="server_lens"></a>

## Server Lens

Shows the address next to the name in the server list, and the server you are typing in Direct Connection and Add Server.

![Addresses in the server list](pictures/en/servers.png)

![The preview in Direct Connection](pictures/en/preview.png)

**Good to know**

- The preview needs room below the buttons. With a large GUI scale it may not show.

[Download server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa)

---

<a id="language_switch"></a>

## Language Switch

Bind its two keys in Controls first. One changes to the next language, the other opens the list of languages to switch between.

![Choosing the languages](pictures/en/lang.png)

[Download language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa)

---

## Packing them yourself

`python tools/pack.py` writes the `.eqa` files to `build`.
