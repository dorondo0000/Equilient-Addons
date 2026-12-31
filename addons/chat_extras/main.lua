-- Faces, times, a menu and a counter for repeated lines in chat.
local faces, times, menu = require("faces"), require("times"), require("menu")
local KEEP = 16384                 -- as many lines as the game can hold
local GRAY = 0xaaaaaa

-- What is known about the lines, oldest first: {line, at = time, text, parts, who}
local first, last, lines = 1, 0, {}
local behind_first, behind_last, behind = 1, 0, {}   -- what arrived in other sessions: {text, at}
local waiting = {}                 -- "... joined the game" arrives before the client knows the player

local function counter(n) return {{text = " (", color = 0x555555}, {text = "x", color = GRAY}, {text = tostring(n), color = 0xffff55}, {text = ")", color = 0x555555}} end

client.on("chat", function(text, info)
  if info.overlay or not info.line then return end
  local one = {line = info.line, at = times.now(), text = text, parts = info.parts, count = 1}
  local before = lines[last]
  if setting("stack") and before and before.text == text and text:find("%S") and before.line:remove() then
    one.count = before.count + 1
    lines[last] = one
  else
    last = last + 1
    lines[last] = one
    if last - first >= KEEP then lines[first] = nil first = first + 1 end
  end

  local edit = {}
  local place
  if info.uuid or setting("face_server") then one.who, place = faces.find(faces.read(info.parts), info) end
  if one.who and setting("faces") then
    edit.text = faces.insert(info.parts, place, one.who)
    if not edit.text then edit.before = {faces.face(one.who)} end
  elseif not one.who and setting("face_server") and #waiting < 20 then
    waiting[#waiting + 1] = {one = one, ticks = 10}
  end
  if setting("always_time") then
    one.timed, edit.before = true, edit.before or {}
    table.insert(edit.before, 1, {text = "[" .. times.clock(one.at) .. "] ", color = GRAY})
  end
  if one.count > 1 then edit.after = counter(one.count) end
  if next(edit) then return edit end
end)

client.on("tick", function()
  for i = #waiting, 1, -1 do
    local wait = waiting[i]
    local data = wait.one.line:get()
    local who, at
    if data then who, at = faces.find(faces.read(data.parts), {}) end
    wait.ticks = wait.ticks - 1
    if who then
      wait.one.who = who
      if setting("faces") then
        local parts = faces.insert(data.parts, at, who)
        if not parts and #data.parts < 120 and faces.weight(data.parts) < 3500 then
          local face, gap = faces.face(who)
          parts = data.parts
          local start = wait.one.timed and 2 or 1
          table.insert(parts, start, gap)
          table.insert(parts, start, face)
        end
        if parts then wait.one.line:set(parts) end
      end
    end
    if who or not data or wait.ticks == 0 then table.remove(waiting, i) end
  end
end)

client.on("session_chat", function(_, text)
  if text == "" then return end
  behind_last = behind_last + 1
  behind[behind_last] = {text, times.now()}
  if behind_last - behind_first >= 1000 then behind[behind_first] = nil behind_first = behind_first + 1 end
end)

-- Everything about a line on the screen. Lines from before a reload or from another session are known by their text only.
local function about(line)
  for i = last, first, -1 do if lines[i].line == line then return lines[i] end end
  local data = line:get()
  if not data then return end
  local one = {line = line, text = data.text, parts = data.parts}
  if data.kind == "local" then return one end
  for i = behind_last, behind_first, -1 do
    if data.text:find(behind[i][1], 1, true) then one.at = behind[i][2] break end
  end
  one.who = faces.find(faces.read(data.parts), data)
  return one
end

-- ---- the chat screen ----
local function row(mx, my)         -- also beside the text of a line
  local line = chat.at(mx, my)
  if line then return line end
  local x, _, w = hud.box("chat")
  if x and mx >= x and mx < x + w then return chat.at(x + 6, my) end
end

client.on("screen", function(info, s)
  if info.name ~= "chat" then return end
  menu.close()
  local pointed, label, width
  s:draw(function(g, mx, my)
    if menu.is_open() then return menu.draw(g, mx, my) end
    if not setting("hover_time") then return end
    local line = row(mx, my)
    if line ~= pointed then
      pointed, label = line, nil
      local one = line and about(line)
      if one and one.at then
        label = (one.at[1] ~= client.date("%Y-%m-%d") and one.at[1] .. " " or "") .. times.clock(one.at)
        width = g:width(line:get().parts)
      end
    end
    if not label then return end
    local top = my                 -- the top of this message, so that the label stays still
    while top > 0 and my - top < 200 and row(mx, top - 1) == line do top = top - 1 end
    local w = g:size()
    local x, _, wide = hud.box("chat")
    local at = math.min(x and x + math.min(wide, width + 4) + 8 or mx + 12, w - g:width(label) - 4)
    g:fill(at - 2, top, g:width(label) + 4, 10, 0xc0000000)
    g:text(label, at, top + 1, GRAY)
  end)
end)
client.on("screen_closed", function(info) if info.name == "chat" then menu.close() end end)

client.on("screen_click", function(x, y, button, pressed, info)
  if info.name ~= "chat" or not pressed then return end
  x, y = math.floor(x), math.floor(y)
  if button == 1 and menu.click(x, y) then return false end
  if button ~= 3 or not setting("menu") then return end
  menu.close()
  local line = row(x, y)
  local one = line and about(line)
  if not one or one.text == "" then return end
  menu.open({line = line, text = one.text, parts = one.parts, time = one.at and times.full(one.at), unix = one.at and one.at.unix, who = one.who}, x, y)
  return false
end)
