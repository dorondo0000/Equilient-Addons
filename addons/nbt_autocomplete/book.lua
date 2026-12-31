-- Reads the lists of tags (tags.lua) and knows the names of the game (names.lua)
-- NBT Autocomplete: Copyright (C) 2023-2026, Damian Mazur ("mt1006") and Contributors. LGPL-3.0-only, see LICENSE. Rewritten in Lua in January 2027 by dorondo0000
--
-- a type:   {name = "list", inner = {types}, args = {texts}, fields = set, live = true when an argument has $..$ in it}
-- a field:  {name =, type =, notes = {Recommended = {"3"}}, priority =, id =, hint =}
-- a set:    {parent = set, own = {fields}}
local names = require "names"
local book = {maps = {}, items = {}, blocks = {}}

local function full(id) return id:find(":", 1, true) and id or "minecraft:" .. id end
local function plain(id) return (id:gsub("^minecraft:", "")) end
book.full, book.plain = full, plain

function book.type(name, args, inner) return {name = name, args = args or {}, inner = inner or {}} end
local make = book.type

function book.get(set, key)
  if not set then return nil end
  local found = book.get(set.parent, key)
  if found then return found end
  for _, f in ipairs(set.own) do
    if f.name == key or f.id and f.id == full(key) then return f end
  end
end
function book.each(set, fn)
  if set.parent then book.each(set.parent, fn) end
  for _, f in ipairs(set.own) do fn(f) end
end

-- ---- one line ----
local line, at
local function take(c)
  if line:sub(at, at) ~= c then return false end
  at = at + 1
  return true
end
local function word()
  local from = at
  if take('"') then
    local stop = line:find('"', at, true) or #line + 1
    at = stop + 1
    return line:sub(from + 1, stop - 1)
  end
  at = line:match("^[%w_%-%.:/%$!]*()", at)
  return line:sub(from, at - 1)
end
local function list(open, close, each)
  if not take(open) then return end
  while at <= #line and not take(close) do each() take(",") take(" ") end
end
local function kind()
  if take("#") then return make("#" .. word()) end
  local t = make(word())
  list("<", ">", function() t.inner[#t.inner + 1] = kind() end)
  list("(", ")", function()
    local arg = word()
    t.args[#t.args + 1] = arg
    if arg:find("$", 1, true) then t.live = true end
  end)
  if t.name == "SingleOrList" then return make("either", nil, {t.inner[1], make("list", nil, {t.inner[1]})}) end
  if t.name == "RegistrySet" then return make("either", nil, {make("RegistryBoth", t.args), make("list", nil, {make("RegistryKey", t.args)})}) end
  return t
end
local function notes(field)
  while take(" ") do
    take("@")
    local args = {}
    field.notes[word()] = args
    list("(", ")", function() args[#args + 1] = word() end)
  end
end

local function number(version)
  local a, b, c = version:match("^(%d+)%.?(%d*)%.?(%d*)")
  return (tonumber(a) or 0) * 10000 + (tonumber(b) or 0) * 100 + (tonumber(c) or 0)
end
local now = number(select(2, client.version()))
local function valid(field)
  local since, till = field.notes.Since, field.notes.Until
  return not (since and since[1] and now < number(since[1])) and not (till and till[1] and now >= number(till[1]))
end
local function under(t)  -- the set for the lines that are one step deeper
  if t.name == "compound" then
    t.fields = t.fields or {own = {}}
    return t.fields
  end
  for _, i in ipairs(t.inner) do
    local set = under(i)
    if set then return set end
  end
  return false
end

-- ---- the files ----
local depth = {}
local function tag()
  local tabs = 1
  while take("\t") do tabs = tabs + 1 end
  if not depth[tabs] or not take("+") then return end
  local field = {name = word(), notes = {}}
  take(" ") take(":")
  field.type = kind()
  notes(field)
  local lives = valid(field)  -- what this version does not have is left out, with everything below it
  for i = #depth, tabs + 1, -1 do depth[i] = nil end
  depth[tabs + 1] = lives and under(field.type)
  if lives then depth[tabs].own[#depth[tabs].own + 1] = field end
end
local function entries(text, head, deeper)
  for one in text:gmatch("[^\n]+") do
    local c = one:sub(1, 1)
    line, at = one, 1
    if c == "+" or c == "\t" then deeper() elseif c ~= "#" then head() end
  end
end
local function group(text, prefix)
  local function key(name) return (name:sub(1, 1) == "_" and "_" or "") .. prefix .. name end
  entries(text, function()
    local name = key(word())
    if not take(" ") then
      local set = {own = {}}
      book.maps[name], depth = set, {set}
      return
    end
    local same = take("=")
    if not same then take("&") end
    local from = book.maps[key(word())]
    if same then book.maps[name] = from return end
    local set = {parent = from, own = {}}
    book.maps[name], depth = set, {set}
  end, tag)
end

local tags = require "tags"
group(tags.compound, "compound/nbtac:")
group(tags.text, "text/nbtac:")
group(tags.entity, "entity/minecraft:")
group(tags.block, "block/minecraft:")
group(tags.particle, "particle/minecraft:")
entries(tags.item, function()
  local field = {name = word(), notes = {}}
  take(" ") take(":")
  field.type = kind()
  notes(field)
  field.id = full(field.name)
  local lives = valid(field)
  depth = {lives and under(field.type)}
  if lives then book.items[field.id] = field end
end, tag)
local holder
entries(tags.block2be, function() holder = "block/" .. full(line) end, function() book.blocks[full(line:sub(2))] = holder end)

local maps = book.maps
maps["compound/nbtac:item_stack_with_player_slot"] = maps["compound/nbtac:item_stack_with_slot"]
maps["entity/minecraft:player"] = {parent = maps["entity/minecraft:player"], own = {{name = "SelectedItem", type = make("#item_stack"), notes = {}}}}
-- the tags of an entity of which the kind is not known
book.stranger = {own = {}}
for _, f in ipairs(maps["_entity/minecraft:_entity"].own) do book.stranger.own[#book.stranger.own + 1] = f end
for _, from in ipairs {"_entity/minecraft:_living_entity", "_entity/minecraft:_mob"} do
  for _, f in ipairs(maps[from].own) do
    book.stranger.own[#book.stranger.own + 1] = {name = f.name, type = f.type, notes = f.notes, priority = 0, unsure = true}
  end
end

-- ---- names of the game ----
local lists, sets = {}, {}
local function split(text)
  local out = {}
  for one in text:gmatch("%S+") do out[#out + 1] = one end
  return out
end
function book.names(key)  -- without minecraft:, or nil for a list this add-on does not have
  key = plain(key)
  if lists[key] == nil then
    local text = names.names[key]
    lists[key] = text and split(text) or false
    if key == "loot_table" then
      local none = {}
      for _, b in ipairs(split(names.no_loot)) do none[b] = true end
      for _, b in ipairs(book.names("block")) do
        if not none[b] then table.insert(lists[key], "blocks/" .. b) end
      end
    end
  end
  return lists[key] or nil
end
function book.tags(key)
  key = "#" .. plain(key)
  if lists[key] == nil then lists[key] = names.tags[key:sub(2)] and split(names.tags[key:sub(2)]) or false end
  return lists[key] or nil
end
function book.is(key, id)
  key = plain(key)
  if not sets[key] then
    sets[key] = {}
    for _, one in ipairs(book.names(key) or {}) do sets[key][one] = true end
  end
  return sets[key][plain(id)] == true
end
function book.keys() return split(names.keys) end
function book.states(block)  -- {{name, {values}}, ...}
  local place
  for i, one in ipairs(book.names("block")) do if one == plain(block) then place = i break end end
  if not place then return {} end
  local i, out = 0, {}
  for n in names.state_of:gmatch("%d+") do
    i = i + 1
    if i == place then
      for name, values in names.states[n + 1]:gmatch("([^=;]+)=([^;]*)") do out[#out + 1] = {name, split(values)} end
      break
    end
  end
  return out
end

return book
