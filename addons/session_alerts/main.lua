-- Sounds and alerts of the sessions behind the screen.
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local saved = save.get()
saved.hear, saved.quiet = saved.hear or {}, saved.quiet or {}    -- by address: what the menu of a session says
local names = {}                   -- by session: who plays there
local last                         -- the session of the last alert

local function hears(session)
  local own = saved.hear[session.address]
  if own == nil then return setting("hear") end
  return own
end
local loud = {}                    -- by session: the volume that was set
local function apply()
  local front = sessions.current()
  if front and player.name() then names[front.id] = player.name() end
  for _, session in ipairs(sessions.list()) do
    local volume = hears(session) and setting("volume") / 100 or 0
    if loud[session.id] ~= volume and session:volume(volume) then loud[session.id] = volume end
  end
end
client.on("tick", apply)

client.on("session_menu", function(session)
  return {
    {text = tr("Hear it from behind", "뒤에 있을 때 소리 듣기"), checked = hears(session), on = function()
      saved.hear[session.address] = not hears(session)
      save.set(saved)
      apply()
    end},
    {text = tr("Alerts", "알림"), checked = not saved.quiet[session.address], on = function()
      saved.quiet[session.address] = not saved.quiet[session.address] or nil
      save.set(saved)
    end}
  }
end)

-- "Alex whispers to you: hi" in the player's language, as a pattern
local whisper = client.translate("commands.message.display.incoming", "\1", "\2"):gsub("%p", "%%%0"):gsub("[\1\2]", ".-")
local function has(text, word)     -- as a word of its own when it is made of Latin letters
  local from = 1
  while true do
    local a, b = text:find(word, from, true)
    if not a then return false end
    if not (word:find("^[%w_]") and text:sub(a - 1, a - 1):find("[%w_]")) and not (word:find("[%w_]$") and text:sub(b + 1, b + 1):find("[%w_]")) then return true end
    from = a + 1
  end
end
local function matters(session, text, info)
  if info.overlay then return false end
  local me = names[session.id]
  if me and info.sender == me then return false end
  text = text:lower()
  local said = info.sender and text or text:match("^.-[:>»]%s*(.*)$") or text    -- without the writer in front
  if setting("mine") and (text:find("^" .. whisper:lower() .. "$") or me and has(said, me:lower())) then return true end
  for word in setting("words"):lower():gmatch("[^,]+") do
    word = word:match("^%s*(.-)%s*$")
    if word ~= "" and has(said, word) then return true end
  end
  return false
end

local function signal()
  if setting("flash") and not window.focused() then window.flash() end
  if setting("ding") then sound.play("minecraft:entity.experience_orb.pickup", {volume = 0.6}) end
end
local function alert(session, text, color)
  last = session.id
  if #text > 300 then text = text:sub(1, utf8.offset(text, 0, 300) - 1) .. "..." end
  hud.toast{title = {{text = session.name, color = color or 0xffff55}}, text = text, icon = "minecraft:bell", time = 6}
  signal()
end

client.on("session_chat", function(session, text, info)
  if not saved.quiet[session.address] and matters(session, text, info) then alert(session, text) end
end)
client.on("chat", function(text, info)
  if window.focused() or not setting("flash") then return end
  local front = sessions.current()
  if front and not saved.quiet[front.address] and matters(front, text, info) then signal() end
end)

client.on("session", function(session)
  if session.kind == "closed" then names[session.id], loud[session.id] = nil, nil return end
  apply()
  if session.front or saved.quiet[session.address] or not setting("state") then return end
  if session.kind == "playing" then alert(session, tr("Joined", "접속했습니다"), 0x55ff55)
  elseif session.kind == "lost" then alert(session, tr("Connection lost", "연결이 끊겼습니다") .. (session.reason and session.reason ~= "" and ": " .. session.reason or ""), 0xff5555) end
end)

client.on("key", function(id, pressed)
  if id == "go" and pressed and last then sessions.show(last) end
end)
