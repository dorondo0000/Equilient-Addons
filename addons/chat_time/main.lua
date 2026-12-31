-- When a line of chat arrived: beside the line under the mouse, or in front of every line.
local ko = client.language() == "ko_kr"
local KEEP = 16384                 -- as many lines as the game can hold
local GRAY = 0xaaaaaa

local function stamp(at)           -- at is {date, hours, minutes, seconds}
  local hour, tail = at[2], ""
  if setting("clock") == 2 then
    local noon = hour >= 12
    hour = (hour + 11) % 12 + 1
    if ko then return (noon and "오후 " or "오전 ") .. hour .. ":" .. at[3] .. (setting("seconds") and ":" .. at[4] or "") end
    tail = noon and " PM" or " AM"
  end
  return ("%02d"):format(hour) .. ":" .. at[3] .. (setting("seconds") and ":" .. at[4] or "") .. tail
end
local function now()
  local date, h, m, s = client.date():match("^(%S+) (%d+):(%d+):(%d+)")
  return {date, tonumber(h), m, s}
end

local first, last, lines = 1, 0, {}          -- {line, time}, oldest first
local behind_first, behind_last, behind = 1, 0, {}   -- what arrived in other sessions, by its text

client.on("chat", function(_, info)
  if not info.line then return end
  local at = now()
  last = last + 1
  lines[last] = {info.line, at}
  if last - first >= KEEP then lines[first] = nil first = first + 1 end
  if setting("always") then return {before = {{text = "[" .. stamp(at) .. "] ", color = GRAY}}} end
end)

client.on("session_chat", function(_, text)
  if text == "" then return end
  behind_last = behind_last + 1
  behind[behind_last] = {text, now()}
  if behind_last - behind_first >= 1000 then behind[behind_first] = nil behind_first = behind_first + 1 end
end)

local function time_of(line)
  for i = last, first, -1 do if lines[i][1] == line then return lines[i][2] end end
  local data = line:get()
  if not data or data.kind == "local" then return end
  for i = behind_last, behind_first, -1 do if data.text:find(behind[i][1], 1, true) then return behind[i][2] end end
end

client.on("screen", function(info, s)
  if info.name ~= "chat" then return end
  local pointed, label, width
  s:draw(function(g, mx, my)
    if not setting("hover") then return end
    local line = chat.at(mx, my)
    if line ~= pointed then
      pointed, label = line, nil
      local at = line and time_of(line)
      if at then
        label = (at[1] ~= client.date("%Y-%m-%d") and at[1] .. " " or "") .. stamp(at)
        width = g:width(line:get().parts)
      end
    end
    if not label then return end
    local top = my                           -- the top of this message, so that the label stays still
    while top > 0 and my - top < 200 and chat.at(mx, top - 1) == line do top = top - 1 end
    local w = g:size()
    local x, _, wide = hud.box("chat")
    local at = math.min(x and x + math.min(wide, width + 4) + 8 or mx + 12, w - g:width(label) - 4)
    g:fill(at - 2, top, g:width(label) + 4, 10, 0xc0000000)
    g:text(label, at, top + 1, GRAY)
  end)
end)
