-- Who a line of chat is about, and the line with that player's face in it.
local ko = client.language() == "ko_kr"
local GAP = {text = " ", font = "chat_extras:gap"}   -- two pixels wide
local FAR = 150                    -- a name further into the line is part of what was said
local now, old, asked = {names = {}, shown = {}}, {names = {}, shown = {}}, nil
local M = {}

local function read_players()
  local players = server.players{text = true}
  if not players then return end   -- the first lines arrive before the world
  old, now, asked = now, {names = {}, shown = {}}, client.time()
  for _, p in ipairs(players) do
    if p.name:find("^[%w_]+$") then
      now.names[p.name] = {name = p.name, uuid = p.uuid}
      local text = p.text and p.text:gsub("^%s+", ""):gsub("%s+$", "")
      if text and text ~= p.name and utf8.len(text) and utf8.len(text) >= 2 then now.shown[#now.shown + 1] = {text = text, name = p.name, uuid = p.uuid} end
    end
  end
end
local function age() return asked and client.time() - asked or math.huge end

local function word(text, name)    -- where the name stands by itself
  local from = 1
  while true do
    local a, b = text:find(name, from, true)
    if not a then return end
    if not (a > 1 and text:sub(a - 1, a - 1):find("[%w_]")) and not text:sub(b + 1, b + 1):find("[%w_]") then return a end
    from = b + 1
  end
end

local function seek(list, text)    -- the first player named in the text
  for at, name in text:sub(1, FAR):gmatch("()([%w_]+)") do
    if list.names[name] then return list.names[name], at end
  end
  local best, who
  for _, one in ipairs(list.shown) do
    local at = word(text, one.text)
    if at and at <= FAR and (not best or at < best) then best, who = at, one end
  end
  return who, best
end

-- The player {name, uuid} and where the name begins.
function M.find(text, info)
  if age() > 1000 then read_players() end
  if info.uuid then                -- the server says who it is; only the place is open
    local at = info.sender and word(text, info.sender)
    local name = info.sender
    for _, one in ipairs(now.shown) do
      if one.uuid == info.uuid then at, name = at or word(text, one.text), one.name end
    end
    return {name = name, uuid = info.uuid}, at
  end
  local who, at = seek(now, text)
  if not who and age() > 50 then
    read_players()
    who, at = seek(now, text)
  end
  if not who then who, at = seek(old, text) end      -- "... left the game"
  return who, at
end

function M.weight(value)           -- bytes of a part, roughly, for the client's limit
  if type(value) == "string" then return #value + 8 end
  if type(value) ~= "table" then return 8 end
  local sum = 16
  for _, inner in pairs(value) do sum = sum + 16 + M.weight(inner) end
  return sum
end

function M.read(parts)
  local text = {}
  for i, part in ipairs(parts) do text[i] = part.text or "" end
  return table.concat(text)
end

function M.face(who)               -- clicking it writes to the player
  local valid = who.name and who.name:find("^[%w_]+$")
  return {player = who.uuid or who.name, suggest = valid and "/msg " .. who.name .. " " or nil,
          hover = valid and (ko and who.name .. "에게 귓말" or "Write to " .. who.name) or nil}, GAP
end

-- The parts with the face in front of the name, or nil when the line has to stay as it is.
function M.insert(parts, at, who)
  if setting("face_place") == 2 or not at or #parts > 120 or M.weight(parts) > 3500 then return end
  local face, gap = M.face(who)
  local out = {}
  for _, part in ipairs(parts) do
    local length = #(part.text or "")
    if at and at <= length then
      local left, right = {}, {}
      for key, value in pairs(part) do left[key], right[key] = value, value end
      left.text, right.text = part.text:sub(1, at - 1), part.text:sub(at)
      if left.text ~= "" then out[#out + 1] = left end
      out[#out + 1] = face
      out[#out + 1] = gap
      out[#out + 1] = right
      at = nil
    else
      out[#out + 1] = part
      if at then at = at - length end
    end
  end
  return out
end

return M
