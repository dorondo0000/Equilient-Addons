# Add-ons for Equilient

[한국어](README.md)

Small add-ons for [Equilient](https://github.com/eiqq/Equilient). Each one does a single thing, so take only what you need. They are made independently and are not official Equilient add-ons.

| Add-on | What it does | Download |
| --- | --- | --- |
| **Key Search** | Search key binds by name, key or category. Show only conflicts, unbound or changed keys, or see all of them on a keyboard. Resetting every key takes two clicks. | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| **FPS and Coordinates** | Frame rate, average, 1% and 0.1% lows, position and facing in a corner. Hides the position where the server hides it in F3. | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| **Night Vision** | On and off with `H`. Leaves the brightness setting alone. | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| **Exact Crosshair** | Puts the crosshair in the exact middle of the window; the game is off by up to half a GUI pixel. Works with the crosshair of your resource pack. | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| **Chat Time** | Point at a line of chat to see when it arrived, or write the time in front of every line. | [chat_time.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_time.eqa) |
| **Chat Faces** | The face of the player in front of the name, also in chat sent by plugins and in join and death messages. | [chat_faces.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_faces.eqa) |
| **Ask before Leaving** | Asks once before Disconnect leaves the server. | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| **Server Lens** | Shows addresses in the server list, and the server you are typing in Direct Connection. | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| **Language Switch** | Goes through the languages you picked with one key. Bind its two keys in Controls first. | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |

![Chat Faces and Chat Time](pictures/chat.png)

![The keyboard of Key Search](pictures/keys.png)

![FPS and Coordinates](pictures/fps.png)

## Installing

1. Update Equilient in its launcher. The add-ons use functions added on 31 December 2026 and stop with an error in older builds.
2. Select an instance and press **Edit**.
3. Press **Add add-on...** and choose the `.eqa` file, or drag it onto the window.

Settings are in the Equilient options and keys are in Controls, both under the name of the add-on. Tested with Minecraft 26.3.

## Good to know

- **Chat Faces:** with the face right before the name, a few rare click actions of servers can get lost in that line. Set the place to "Start of the line" to keep all of them.
- **Chat Faces, Chat Time:** the game marks signed messages as modified. Chat Time does so only with "Time in front of every line".
- **Chat Faces:** lines that arrived while you looked at another session have no face.
- **Chat Time:** F3+T and changing the language forget the times of earlier lines.
- **Server Lens:** the preview needs room below the buttons. With a large GUI scale it may not show.
- None of these add-ons sends anything to the web.

## Packing them yourself

`python tools/pack.py` writes the `.eqa` files to `build`.
