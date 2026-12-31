-- A typed command in, the entries for it out
-- NBT Autocomplete: Copyright (C) 2023-2026, Damian Mazur ("mt1006") and Contributors. LGPL-3.0-only, see LICENSE. Rewritten in Lua in January 2027 by dorondo0000
local book = require "book"
local context = require "context"
local Engine = require "engine"
local full, plain, make = book.full, book.plain, book.type

local now = {}
-- does the server have it? What it says nothing about counts as there
local kinds = {item = "item", block = "block", entity_type = "entity", enchantment = "enchantment"}
function now.exists(key, name)
  local kind = kinds[key]
  return not kind or world.tagged(kind, full(name), "minecraft:none") ~= nil or world.dimension() == nil
end

-- the components that make sense on an item
local function words(text) local s = {} for w in text:gmatch("%S+") do s[w] = true end return s end
local vehicles = words "painting item_frame glow_item_frame armor_stand"
local placers = words "bone_meal brush compass debug_stick end_crystal ender_eye fire_charge firework_rocket flint_and_steel honeycomb lead filled_map potion splash_potion lingering_potion shears"
local own = {
  debug_stick = "debug_stick_state", ominous_bottle = "ominous_bottle_amplifier", enchanted_book = "stored_enchantments", firework_star = "firework_explosion",
  firework_rocket = "fireworks", goat_horn = "instrument", crossbow = "charged_projectiles", arrow = "intangible_projectile", spectral_arrow = "intangible_projectile",
  tipped_arrow = "intangible_projectile potion_contents potion_duration_scale", compass = "lodestone_tracker", knowledge_book = "recipes",
  writable_book = "writable_book_content", written_book = "written_book_content", potion = "potion_contents potion_duration_scale",
  splash_potion = "potion_contents potion_duration_scale", lingering_potion = "potion_contents potion_duration_scale", filled_map = "map_decorations map_id",
}
function now.suits(id)
  local name, out = plain(id), {}
  local fine, usual = pcall(item.components, id)
  for _, c in ipairs(fine and usual or {}) do out[plain(c)] = true end
  local function add(text) for w in text:gmatch("%S+") do out[w] = true end end
  if world.tagged("item", id, "minecraft:dyes") then add "dyed_color" end
  local places = name:find("_spawn_egg$") or name:find("minecart$") or name:find("_boat$") or name:find("_raft$") or vehicles[name]
  if places then add "entity_data" end
  if book.is("block", name) then
    add "can_place_on"
    if book.states(name)[1] then add "block_state" end
    local tags = Engine.lookup("block/" .. id)
    if tags then
      add "block_entity_data"
      if book.get(tags, "Items") and book.get(tags, "lock") then
        add "container lock"
        if book.get(tags, "LootTable") then add "container_loot" end
      end
    end
    if name == "decorated_pot" then add "pot_decorations" elseif name == "player_head" then add "note_block_sound profile" end
    return out
  end
  add(own[name] or "")
  if out.equippable then add "trim" end
  if places or placers[name] or name:find("_axe$") or name:find("_hoe$") or name:find("_shovel$") then add "can_place_on" end
  return out
end

-- ---- whose tags are they ----
local function entityRoot(id)
  if not id then return make("AnyEntity") end
  return make("Tags", {"entity/" .. full(id)}), full(id)
end
local function options(s)  -- what stands in @e[...]
  local out, depth, from, quote, value, i = {}, 0, 4, nil, false, 4
  while i <= #s do
    local c = s:sub(i, i)
    if quote then
      if c == "\\" then i = i + 1 elseif c == quote then quote = nil end
    elseif value and (c == '"' or c == "'") then quote = c
    elseif c == "{" or c == "[" then depth = depth + 1
    elseif (c == "}" or c == "]") and depth > 0 then depth = depth - 1
    elseif depth == 0 and c == "=" and not value then
      out[#out + 1] = {key = (s:sub(from, i - 1):gsub(" ", "")), at = i + 1, stop = #s, open = true}
      value = true
    elseif depth == 0 and (c == "," or c == "]") then
      if value then out[#out].stop, out[#out].open = i - 1, false end
      value, from = false, i + 1
      if c == "]" then break end
    end
    i = i + 1
  end
  return out
end
local function typeOption(s, all)
  for _, o in ipairs(all) do
    if o.key == "type" then
      local v = (s:sub(o.at, o.stop):gsub(" ", ""))
      if v ~= "" and not v:find("^[!#]") then return full(v) end
    end
  end
end
local entity
local function executor(before, upto)  -- the kind of entity that runs the command: the player, or what execute says
  for i = upto, 2, -1 do
    if before[i].jumps then
      local word = before[i - 1].name
      if word == "as" and before[i - 2] and before[i - 2].name ~= "positioned" and before[i - 2].name ~= "rotated" then return entity(before, before[i].text, i - 2) end
      if word == "summon" then return full(before[i].text) end
      if word == "on" then return nil end
    end
  end
  return "minecraft:player"
end
function entity(before, chosen, upto)  -- what a selector picks, or nil
  if chosen:find("^@.") then
    local told = chosen:sub(3, 3) == "[" and typeOption(chosen, options(chosen))
    if told then return told end
    local c = chosen:sub(2, 2)
    if c == "s" then return executor(before, upto) end
    return c ~= "e" and c ~= "n" and "minecraft:player" or nil
  end
  if #chosen == 36 and select(2, chosen:gsub("%-", "")) == 4 then
    for _, e in ipairs(world.entities() or {}) do
      local more = world.entity(e.number)
      if more and more.uuid == chosen:lower() then return e.id end
    end
    return nil
  end
  return "minecraft:player"
end
local function target(before, i)  -- before[i] is block, entity or storage and the next one tells which
  if not before[i + 1] then return nil end
  local kind, what = before[i].name, before[i + 1].text
  if kind == "entity" then return entityRoot(entity(before, what, i - 1)) end
  if kind ~= "block" then return nil end
  local x, y, z = what:match("^(%-?%d+) +(%-?%d+) +(%-?%d+)$")
  if not x then return nil end  -- ~ depends on who runs it
  local id = world.block(tonumber(x), tonumber(y), tonumber(z))
  if not id or not Engine.lookup("block/" .. id) then return nil end
  return make("Tags", {"block/" .. id}), id
end
local function begin(before, any)  -- after the last run; any: after the last step of execute
  local from = 1
  for i, one in ipairs(before) do if one.jumps and (any or one.jumps == "r") then from = i + 1 end end
  return from
end

local read = {}
function read.nbt_compound_tag(e, before)
  local c, t, id = begin(before), nil, nil
  local function at(i) return before[i] and before[i].name end
  if at(c) == "summon" then
    for i = c + 1, #before do if at(i) == "entity" then t, id = entityRoot(before[i].text) end end
  elseif at(c) == "data" and at(c + 1) == "merge" then t, id = target(before, c + 2) end
  return t and e:tree(t, 1, id)
end
function read.nbt_path(e, before)
  local c, t, id = begin(before), nil, nil
  local function at(i) return before[i] and before[i].name end
  if at(c) == "data" then
    local kind = c + 2
    if at(c + 1) == "modify" then for i = c + 5, #before do if at(i) == "from" or at(i) == "string" then kind = i + 1 end end end
    t, id = target(before, kind)
  elseif at(c) == "function" then t, id = target(before, c + 3)
  else
    c = begin(before, true)
    if at(c) == "execute" then c = c + 1 end
    if at(c) == "store" or at(c + 1) == "data" then t, id = target(before, c + 2) end
  end
  if t then return (e:path(t, id)) end
end
function read.nbt_tag(e, before, text, style)  -- data modify ... value
  local c = begin(before)
  local t, id = target(before, c + 2)
  if not t or not before[c + 5] then return nil end
  local _, last = Engine.new(before[c + 4].text, style, now):path(t, id)
  local op = before[c + 5].name
  if op == "append" or op == "prepend" or op == "insert" then last = Engine.element(last, last and Engine.isArray(last)) end
  return last and e:tree(last, 1)
end
function read.component(e) return e:tree(make("TextComponent"), 1) end
function read.style(e) return e:tree(make("Tags", {"text/nbtac:style"}), 1) end
function read.particle(e, _, text)
  local open = text:find("{", 1, true)
  local id = full(text:sub(1, (open or 0) - 1))
  if not Engine.lookup("particle/" .. id) then return nil end
  if not open then
    e.halt.at = #text + 1
    return e:ops("{")
  end
  return e:tree(make("Tags", {"particle/" .. id}), open)
end
function read.block_state(e, _, text)
  local open = text:find("{", 1, true)
  local id = open and full(text:match("^[^%[{]*"))
  if not id or not Engine.lookup("block/" .. id) then return nil end
  return e:tree(make("Tags", {"block/" .. id}), open, id)
end
read.block_predicate = read.block_state
function read.item_stack(e, _, text) return e:item(false, book.is("item", text:match("^[^%[]*"))) end
function read.item_predicate(e) return e:item(true) end
local function selector(e, before, text)
  if not text:find("^@.%[") then return nil end
  local all = options(text)
  local last = all[#all]
  if not last or not last.open or last.key ~= "nbt" then return nil end
  local at = text:match("^ *!? *()", last.at)
  if at <= #text and text:sub(at, at) ~= "{" then return nil end
  local t, id = entityRoot(typeOption(text, all) or entity(before, text:sub(1, 2), #before))
  return (e:tree(t, at, id))
end

return function(text, style)
  local here = context.read(text)
  local word = text:sub(here.from)
  local e, found = Engine.new(word, style, now), nil
  if word:find("^@") then found = selector(e, here.before, word)
  else
    for _, arg in ipairs(here.args) do if not found and read[arg.kind] then found = read[arg.kind](e, here.before, word, style) end end
    if not here.known and word:find("^[a-z0-9_%-%./:]+%[") and book.is("item", word:match("^[^%[]*")) then found = e:item(false) end  -- a command of a plugin
  end
  if not found or not found.list[1] then return nil end
  for i, one in ipairs(found.list) do one.order, one.low = i, one.text:lower() end
  table.sort(found.list, function(a, b)
    if a.priority ~= b.priority then return a.priority > b.priority end
    if a.low ~= b.low then return a.low < b.low end
    return a.order < b.order
  end)
  return here.from + found.at - 1, found.list
end
