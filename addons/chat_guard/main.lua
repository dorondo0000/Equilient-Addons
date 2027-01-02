-- The server gives you 20 points for a message and takes one away in each tick. At 200 points it disconnects you.
-- So the tenth message in a row is the one that hurts, and after a pause of a second there is room for one more.
-- Commands are counted in the same way, but apart from messages. This add-on keeps both counts and stays one message below.
local POINTS, MOST_WAITING = 20, 30
local ko = client.language():find("^ko") ~= nil
local function say(en, kr) return ko and kr or en end

local counts = {}                  -- [command] = {points, at}
local waiting = {}                 -- {text, command}, oldest first
local told                         -- what the action bar says

local function fresh() counts = {[false] = {0, client.time()}, [true] = {0, client.time()}} end
fresh()

local function points(command)
  local count, now = counts[command], client.time()
  -- a little slower than 20 per second, because a busy server is
  count[1], count[2] = math.max(0, count[1] - (now - count[2]) * 0.019), now
  return count[1]
end
local function room(command) return math.floor((setting("most") * POINTS - points(command)) / POINTS + 0.001) end
local function add(command) counts[command][1] = points(command) + POINTS end
local function held(command)
  for _, one in ipairs(waiting) do if one.command == command then return true end end
  return false
end
local function bar(text)
  if text ~= told then told = text if text then hud.actionbar(text) end end
end

client.on("chat_send", function(text, command)
  if not setting("on") then return end
  if setting("way") == 3 or room(command) > 0 and not held(command) then
    add(command)
    local left = room(command)
    told = nil
    if left <= 0 then bar(say("Wait a second before the next message", "다음 채팅은 1초쯤 뒤에"))
    elseif left <= 2 then bar(say(left .. " more in a row", "연달아 " .. left .. "개 더 가능")) end
    return
  end
  if setting("way") == 1 and #waiting < MOST_WAITING then
    waiting[#waiting + 1] = {text = (command and "/" or "") .. text, command = command}
  else
    told = nil
    bar(say("Not sent: too fast", "너무 빨라서 보내지 않았습니다"))
  end
  return false
end)

client.on("tick", function()
  local blocked = {}
  for i = 1, #waiting do
    local one = waiting[i]
    if not blocked[one.command] then
      if room(one.command) > 0 and chat.send(one.text) then
        add(one.command)
        table.remove(waiting, i)
        break                      -- one in a tick
      end
      blocked[one.command] = true
    end
  end
  if #waiting > 0 then
    if not screen.is_open() then bar(say("Sending " .. #waiting .. " more, one each second", "채팅 " .. #waiting .. "개 대기 중 · 1초에 하나씩 보냄")) end
  else told = nil end
end)

client.on("screen", function(info, s)
  if info.name ~= "chat" then return end
  s:draw(function(g)
    if not setting("on") then return end
    local left = math.min(room(false), room(true))
    if left > 3 and #waiting == 0 then return end
    local box                      -- the line you type in: the lowest field
    for _, widget in ipairs(s:widgets()) do
      local w = widget:get()
      if w.kind == "field" and w.visible and (not box or w.y > box.y) then box = w end
    end
    if not box then return end
    local text = #waiting > 0 and say(#waiting .. " waiting", #waiting .. "개 대기 중")
      or left > 0 and say(left .. " more", left .. "개 더 가능") or say("Wait a second", "1초 기다리기")
    local wide = g:width(text)
    local x, y = box.x + box.w - wide - 4, box.y + (box.h - 8) // 2
    g:fill(x - 3, box.y, wide + 6, box.h, 0xc0000000)
    g:text(text, x, y, (#waiting > 0 or left <= 0) and 0xff5555 or 0xffff55)
  end)
end)

client.on("join", function(returning) if not returning then fresh() end end)
client.on("leave", function() waiting, told = {}, nil end)
