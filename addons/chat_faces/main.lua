-- The face of a player in front of the name in chat.
local GAP = {text = " ", font = "chat_faces:gap"}   -- two pixels wide
local FAR = 150                    -- a name further into the line is part of what was said
local now, old, asked = {names = {}, shown = {}}, {names = {}, shown = {}}, nil

local function read_players()
  old, now, asked = now, {names = {}, shown = {}}, client.time()
  for _, p in ipairs(server.players{text = true}) do
    if p.name:find("^[%w_]+$") then
      now.names[p.name] = p.uuid
      local text = p.text and p.text:gsub("^%s+", ""):gsub("%s+$", "")
      if text and text ~= p.name and utf8.len(text) and utf8.len(text) >= 2 then now.shown[#now.shown + 1] = {text = text, uuid = p.uuid, name = p.name} end
    end
  end
end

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
    if at and at <= FAR and (not best or at < best) then best, who = at, one.uuid end
  end
  return who, best
end

local function find(text, info)
  if info.uuid then                -- the server says who it is; only the place is open
    local at = info.sender and word(text, info.sender)
    if not at then for _, one in ipairs(now.shown) do if one.uuid == info.uuid then at = word(text, one.text) end end end
    return info.uuid, at
  end
  if not setting("server") then return end
  local who, at = seek(now, text)
  if not who and client.time() - asked > 50 then
    read_players()
    who, at = seek(now, text)
  end
  if not who then who, at = seek(old, text) end      -- "... left the game"
  return who, at
end

local function weight(value)       -- bytes of a part, roughly, for the client's limit
  if type(value) == "string" then return #value + 8 end
  if type(value) ~= "table" then return 8 end
  local sum = 16
  for _, inner in pairs(value) do sum = sum + 16 + weight(inner) end
  return sum
end

-- The line with the face in front of the name, or nil when it has to stay as it is.
local function insert(parts, at, face)
  if setting("where") == 2 or not at or #parts > 120 or weight(parts) > 3500 then return end
  local out = {}
  for _, part in ipairs(parts) do
    local length = #(part.text or "")
    if at and at <= length then
      local left, right = {}, {}
      for key, value in pairs(part) do left[key], right[key] = value, value end
      left.text, right.text = part.text:sub(1, at - 1), part.text:sub(at)
      if left.text ~= "" then out[#out + 1] = left end
      out[#out + 1] = face
      out[#out + 1] = GAP
      out[#out + 1] = right
      at = nil
    else
      out[#out + 1] = part
      if at then at = at - length end
    end
  end
  return out
end

local function read(parts)
  local text = {}
  for i, part in ipairs(parts) do text[i] = part.text or "" end
  return table.concat(text)
end

local waiting = {}                 -- "... joined the game" arrives before the client knows the player

client.on("chat", function(_, info)
  if info.overlay then return end
  if not asked or client.time() - asked > 1000 then read_players() end
  local who, at = find(read(info.parts), info)
  if not who then
    if info.line and setting("server") and #waiting < 20 then waiting[#waiting + 1] = {line = info.line, ticks = 10} end
    return
  end
  local face = {player = who}
  local text = insert(info.parts, at, face)
  if text then return {text = text} end
  return {before = {face, GAP}}
end)

client.on("tick", function()
  if not waiting[1] then return end
  if client.time() - asked > 100 then read_players() end
  for i = #waiting, 1, -1 do
    local one = waiting[i]
    local data = one.line:get()
    local who, at
    if data then who, at = seek(now, read(data.parts)) end
    one.ticks = one.ticks - 1
    if who then
      local face = {player = who}
      local text = insert(data.parts, at, face)
      if not text and #data.parts < 120 and weight(data.parts) < 3500 then text = data.parts table.insert(text, 1, GAP) table.insert(text, 1, face) end
      if text then one.line:set(text) end
    end
    if who or not data or one.ticks == 0 then table.remove(waiting, i) end
  end
end)
