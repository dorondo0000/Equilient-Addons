# Add-ons for Equilient

[한국어](README.md)

Add-ons for [Equilient](https://github.com/eiqq/Equilient). Take only what you need. They are made independently and are not official Equilient add-ons.

| Add-on | In short | Download |
| --- | --- | --- |
| [Chat Extras](#chat_extras) | Faces, times, a menu on right click, repeated lines joined | [chat_extras.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_extras.eqa) |
| [Chat Kick Guard](#chat_guard) | Type fast without being kicked for spamming | [chat_guard.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_guard.eqa) |
| [Key Search](#key_search) | Search, filters and a keyboard in Controls | [key_search.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/key_search.eqa) |
| [FPS and Coordinates](#fps_coords) | Frame rate, lows, position and facing in a corner | [fps_coords.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/fps_coords.eqa) |
| [Night Vision](#night_vision) | See in the dark with `H` | [night_vision.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/night_vision.eqa) |
| [Exact Crosshair](#exact_crosshair) | The crosshair in the exact middle of the window | [exact_crosshair.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/exact_crosshair.eqa) |
| [Ask before Leaving](#ask_before_leaving) | A question before Disconnect | [ask_before_leaving.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_leaving.eqa) |
| [Server Lens](#server_lens) | Addresses in the server list, a preview in Direct Connection | [server_lens.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/server_lens.eqa) |
| [Language Switch](#language_switch) | Change between chosen languages with one key | [language_switch.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/language_switch.eqa) |
| [Endless Saved Hotbars](#saved_hotbars) | A chest without an end for items and hotbars | [saved_hotbars.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/saved_hotbars.eqa) |
| [NBT Autocomplete](#nbt_autocomplete) | Suggests NBT tags and values in commands | [nbt_autocomplete.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/nbt_autocomplete.eqa) |
| [Screencopy](#screencopy) | Copies screenshots and sends them to Discord | [screencopy.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/screencopy.eqa) |
| [Session Sounds and Alerts](#session_alerts) | Hear the sessions behind the screen, get told when someone needs you | [session_alerts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/session_alerts.eqa) |
| [Ask before a Transfer](#ask_before_transfer) | A question before a server sends you to another one | [ask_before_transfer.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_transfer.eqa) |
| [DCinside New Posts](#dc_new_posts) | New posts of a DCinside gallery in chat | [dc_new_posts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/dc_new_posts.eqa) |
| [Rebrand](#rebrand) | Changes the client name that servers see | [rebrand.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/rebrand.eqa) |

## Installing

1. Update Equilient in its launcher. The add-ons use functions added on 31 December 2026 and stop with an error in older builds.
2. Select an instance and press **Edit**.
3. Press **Add add-on...** and choose the `.eqa` file, or drag it onto the window.

Settings are in the Equilient options and keys are in Controls, both under the name of the add-on. Tested with Minecraft 26.3. Only Screencopy and DCinside New Posts use the web, and the game asks before they do.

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

<a id="chat_guard"></a>

## Chat Kick Guard

A server kicks you for sending ten messages in a row. This add-on keeps count like the server does, holds only the messages that would get you kicked and sends them one each second.

- **What is left:** with three or fewer to go, the right end of the chat box says how many more you can send. When messages are waiting, it says how many.
- **When you are too fast:** send a moment later, do not send, or only warn.
- **Commands:** counted apart from messages, as on the server.

![Three messages waiting for their turn](pictures/en/chat_guard.png)

**Good to know**

- It follows the normal limit of Minecraft servers. If a plugin is stricter, lower the number of messages in a row in the settings.
- Messages that are still waiting when you leave the server are not sent.

[Download chat_guard.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/chat_guard.eqa)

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

<a id="saved_hotbars"></a>

## Endless Saved Hotbars

The game keeps nine saved hotbars. This chest has room for a thousand rows. Open it with the ender chest next to the inventory, or with a key you choose in Controls.

- **Saving:** Shift+click an item to save a copy. Your item stays where it is. The arrow left of a row saves the whole row.
- **Taking out:** Shift+click a saved item to get it, or click the arrow left of its row to get the row into your hotbar. This works in creative mode only.
- **Tidying up:** Delete removes, Ctrl+Z brings back, and there is a search by name.

Tooltips show what is inside a shulker box. All servers and sessions share the same chest.

![The saved hotbars](pictures/en/saved_hotbars.png)

![The button at the inventory](pictures/en/saved_hotbars_button.png)

**Good to know**

- An item that the server does not know cannot be taken out there, but it stays saved.
- Written from scratch after the idea of the mod Infinite Saved Hotbars by Kevin Stefan.

[Download saved_hotbars.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/saved_hotbars.eqa)

---

<a id="nbt_autocomplete"></a>

## NBT Autocomplete

Shows the NBT tags and values you can use while you type `/give`, `/summon`, `/data` and other commands in chat. It also knows the values of item components, text components and the options of particles.

Tags that fit come first, and tags that do nothing there go to the end. Point at a suggestion to see what kind of value it takes. It works after `/execute ... run` too.

![Tags for a creeper](pictures/en/nbt.png)

![The color of an item name](pictures/en/nbt_value.png)

**Good to know**

- It holds the names and tags of Minecraft 26.3 and leaves out what the server does not have.
- At most 100 suggestions show at once. A few more letters shorten the list.
- A port of the mod [NBT Autocomplete](https://github.com/mt1006/mc-nbtac-mod) by mt1006. This add-on alone is under LGPL-3.0, like the original.

[Download nbt_autocomplete.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/nbt_autocomplete.eqa)

---

<a id="screencopy"></a>

## Screencopy

The screenshot key puts the picture on the clipboard, ready to paste into a chat.

Enter a webhook address in the settings and switch on **Send to Discord** to send every picture to that channel. One line in chat tells how it went.

![After taking a picture](pictures/en/screencopy.png)

**Good to know**

- Sending to Discord is off at first. Once it is on, the game asks whether the add-on may use the web.
- Treat the webhook address like a password. The settings hide it.
- Pictures sent to Discord are saved as files too. Above 1 MB they are sent as a smaller JPEG.
- Written from scratch after the idea of the mod Screencopy by ImUrX.

[Download screencopy.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/screencopy.eqa)

---

<a id="session_alerts"></a>

## Session Sounds and Alerts

For everyone who keeps several servers open in sessions.

- **Sounds:** hear the sessions you are not looking at, with a volume of their own.
- **Alerts:** a note in the corner when your name, a word of your choice or a whisper appears in another session, and when a session has joined or lost its connection.
- **Going there:** bind a key in Controls to jump to the session of the last alert.

Click a session with the right mouse button to choose sounds and alerts for that server. While you are in another window, the game flashes in the taskbar.

![The menu of a session and alerts](pictures/en/session_alerts.png)

**Good to know**

- The sounds of the sessions behind the screen are off at first.

[Download session_alerts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/session_alerts.eqa)

---

<a id="ask_before_transfer"></a>

## Ask before a Transfer

When a server wants to send you to another one, the game asks first.

- **Wait for room:** keeps asking the other server how full it is and goes by itself when there is room. The settings hold how many players may be there.
- **New session:** opens the other server in a session of its own while you stay on this one.

![The question](pictures/en/transfer.png)

**Good to know**

- Networks that switch servers behind one address (Velocity, BungeeCord) do not use transfers, so there is no question.

[Download ask_before_transfer.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/ask_before_transfer.eqa)

---

<a id="dc_new_posts"></a>

## DCinside New Posts

Paste the address of a gallery of the Korean forum DCinside into the settings. Every new post then shows with its subject, title and writer, and a click opens it. Regular, minor and mini galleries all work.

It can also show above the hotbar or in the corner. The settings hold how often it looks, the sound, the IP of guests, the ID of accounts and red for accounts with few posts.

![New posts in chat (made up for the picture)](pictures/en/dc_new_posts.png)

**Good to know**

- It only reads the public lists of DCinside. The game asks once whether it may use the web.

[Download dc_new_posts.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/dc_new_posts.eqa)

---

<a id="rebrand"></a>

## Rebrand

Servers can see the name of your client. Choose `vanilla`, `fabric` or a name of your own. It counts from the next connection.

![The settings](pictures/en/rebrand.png)

**Good to know**

- Only the name changes. The rules of a server still apply.

[Download rebrand.eqa](https://github.com/dorondo0000/Equilient-Addons/releases/latest/download/rebrand.eqa)

---

## Packing them yourself

`python tools/pack.py` writes the `.eqa` files to `build`.

## License

[MIT](LICENSE), except for NBT Autocomplete, which is under [LGPL-3.0](addons/nbt_autocomplete/LICENSE) like the original mod.
