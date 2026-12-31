-- Reads the NBT written so far and collects what can follow. After NBT Autocomplete 2.1 for Minecraft 26.3
-- NBT Autocomplete: Copyright (C) 2023-2026, Damian Mazur ("mt1006") and Contributors. LGPL-3.0-only, see LICENSE. Rewritten in Lua in January 2027 by dorondo0000
local book = require "book"
local full, plain, make, get = book.full, book.plain, book.type, book.get
local Engine = {}
Engine.__index = Engine

local function begins(text, head) return text:sub(1, #head):lower() == head:lower() end
local function set(words) local s = {} for w in words:gmatch("%S+") do s[w] = true end return s end

-- ---- kinds of values ----
local kinds = {}
for w in ("unknown boolean byte short int long float double string byte_array int_array long_array compound list"):gmatch("%S+") do kinds[w] = w end
for w in ("either Depends RegistryId empty"):gmatch("%S+") do kinds[w] = "unknown" end
for w in ("UUID RandomUUID BlockPos"):gmatch("%S+") do kinds[w] = "int_array" end
for w in ("ArmorStandSlots TropicalFishExtendedVariant HorseExtendedVariant"):gmatch("%S+") do kinds[w] = "int" end
for w in ("TextComponent InnerTextComponent EmptyCompound Tags TagsWithId TagsFromId ParticleType ItemComponents BlockStateTags Brain Enchantments MapDecorations FurnaceRecipesUsed AnyEntity"):gmatch("%S+") do kinds[w] = "compound" end
kinds.LongSeed = "long"
local numbers = set "byte short int long float double"
local arrays = {byte_array = "[B;", int_array = "[I;", long_array = "[L;"}
local function basis(t)
  if t.name:sub(1, 1) == "#" then return "compound" end
  return kinds[t.name] or t.inner[1] and t.name:find("Enum$") and basis(t.inner[1]) or "string"
end
local function isText(t) return t.name == "TextComponent" or t.name == "InnerTextComponent" end
local function hintOf(t)
  if t.name == "UUID" or t.name == "RandomUUID" then return "uuid" end
  if t.name == "either" or t.name == "Depends" then return "" end
  if isText(t) then return "text component" end
  if t.name:sub(1, 1) == "#" then return t.name:sub(2) end
  if t.name:find("^Registry") and t.args[1] then return plain(t.args[1]) end
  local kind = basis(t)
  return kind == "unknown" and "" or kind
end

local enums = {
  ArmadilloState = "idle rolling scared unrolling", AttributeModifierOperation = "add_value add_multiplied_base add_multiplied_total", AxolotlVariant = "lucy wild gold cyan blue",
  Direction = "down up north south west east", DisplayBillboardConstraints = "fixed vertical horizontal center", DisplayTextDisplayAlign = "center left right",
  DyeColor = "white orange magenta light_blue yellow lime pink gray light_gray cyan purple blue brown green red black", EquineVariant = "white creamy chestnut brown black gray dark_brown",
  EquipmentSlot = "mainhand offhand feet legs chest head body saddle", EquipmentSlotGroup = "any mainhand offhand hand feet legs chest head armor body saddle",
  FireworkExplosionShape = "small_ball large_ball star creeper burst", FoxVariant = "red snow", GossipType = "major_negative minor_negative minor_positive major_positive trading",
  HumanoidArm = "left right", ItemAttributeModifiersDisplayType = "default hidden override",
  ItemDisplayContext = "none thirdperson_lefthand thirdperson_righthand firstperson_lefthand firstperson_righthand head gui ground fixed on_shelf",
  ItemUseAnimation = "none eat drink block bow trident crossbow spyglass toot_horn brush bundle spear", JigsawJointType = "rollable aligned", LlamaVariant = "creamy white brown gray",
  MushroomCowVariant = "red brown", PandaGene = "normal lazy worried playful brown weak aggressive", ParrotVariant = "red_blue blue green yellow_blue gray",
  PlayerModelPart = "cape jacket left_sleeve right_sleeve left_pants_leg right_pants_leg hat",
  Pose = "standing fall_flying sleeping swimming spin_attack crouching long_jumping dying croaking using_tongue sitting roaring sniffing emerging digging sliding shooting inhaling",
  RabbitVariant = "brown white black white_splotched gold salt evil", Rarity = "common uncommon rare epic", SalmonVariant = "small medium large", SwingAnimationType = "none whack stab",
  TestBlockMode = "start log fail accept", TropicalFishPattern = "kob sunstreak snooper dasher brinely spotty flopper stripey glitter blockfish betty clayfish",
  WeatheringCopperWeatherState = "unaffected exposed weathered oxidized",
}
local colors = "black 000000 dark_blue 0000AA dark_green 00AA00 dark_aqua 00AAAA dark_red AA0000 dark_purple AA00AA gold FFAA00 gray AAAAAA dark_gray 555555 blue 5555FF green 55FF55 aqua 55FFFF red FF5555 light_purple FF55FF yellow FFFF55 white FFFFFF"
local atlases = "banner_patterns blocks items chests decorated_pot gui map_decorations paintings particles shield_patterns shulker_boxes celestials"

-- ---- reading ----
-- a value: {shape = "word", "compound", "list" or "array", owner = tag, at =, stop =, last =, closed =, quoted =, text =, tags =, items =}
-- a tag:   {home = value, key =, val = value}
local function tagOf(value, key)
  for _, t in ipairs(value.tags) do if t.key == key then return t end end
end
local function wordOf(value, key)
  local t = tagOf(value, key)
  return t and t.val and t.val.shape == "word" and t.val.text or nil
end
local function newValue(shape, owner, at) return {shape = shape, owner = owner, at = at or 1, tags = {}, items = {}} end
local function addTag(home, key)
  local t = {home = home, key = key}
  home.tags[#home.tags + 1] = t
  return t
end
local function addWord(home, key, text)
  local t = addTag(home, key)
  t.val = newValue("word", t)
  t.val.closed, t.val.text = true, text
end

function Engine.new(text, style, now)
  return setmetatable({text = text, style = style, now = now, pos = 1, depth = 0, halt = {at = 1, expect = ""}}, Engine)
end
function Engine:ended() return self.pos > #self.text end
function Engine:peek() return self.text:sub(self.pos, self.pos) end
function Engine:spaces() self.pos = self.text:match("^[ \n]*()", self.pos) end
function Engine:stop(expect) error({halt = true, at = self.pos, expect = expect or ""}, 0) end
function Engine:expect(c)
  if self:peek() ~= c then self:stop(c) end
  self.pos = self.pos + 1
end
local function guard(fn, ...)  -- true, or false and where it stopped
  local fine, why = pcall(fn, ...)
  if fine then return true end
  if type(why) ~= "table" or not why.halt then error(why, 0) end
  return false, why
end
function Engine:word(holder, field, dots)
  local q = self:peek()
  if q ~= '"' and q ~= "'" then
    local from = self.pos
    self.pos = self.text:match(dots and "^[%w_%-%+%.]*()" or "^[%w_%-%+]*()", from)
    if self.pos == from then self:stop() end
    holder[field] = self.text:sub(from, self.pos - 1)
    return
  end
  if field == "text" then holder.quoted = true end
  local out, i = {}, self.pos + 1
  while i <= #self.text do
    local j = self.text:find("[\\" .. q .. "]", i) or #self.text + 1
    out[#out + 1] = self.text:sub(i, j - 1)
    if self.text:sub(j, j) == q then
      self.pos, holder[field] = j + 1, table.concat(out)
      return
    end
    local after = self.text:sub(j + 1, j + 1)
    if after ~= q and after ~= "\\" then out[#out + 1] = self.text:sub(j, j) end
    out[#out + 1] = after
    i = j + 2
  end
  self.pos, holder[field] = #self.text + 1, table.concat(out)
  self:stop(q)
end
function Engine:next(owner)
  local c = self:peek()
  local shape = c == "{" and "compound" or c == "[" and (self.text:find("^%[[A-Z];", self.pos) and "array" or "list") or "word"
  return newValue(shape, owner, self.pos)
end
function Engine:read(v)
  self.depth = self.depth + 1
  if self.depth > 100 then self:stop() end
  if v.shape == "word" then
    self:word(v, "text", true)
    v.stop, v.closed = self.pos, true
  else
    local close = v.shape == "compound" and "}" or "]"
    self.pos = self.pos + (v.shape == "array" and 3 or 1)
    self:spaces()
    while self:peek() ~= close do
      v.last = self.pos
      if v.shape == "compound" then
        local t = addTag(v)
        self:word(t, "key", true)
        self:spaces() self:expect(":") self:spaces()
        t.val = self:next(t)
        self:read(t.val)
      else
        local item = self:next()
        v.items[#v.items + 1] = item
        self:read(item)
      end
      self:spaces()
      if self:peek() == "," then self.pos = self.pos + 1
      elseif self:peek() ~= close then self:stop("," .. close) end
      self:spaces()
    end
    self.pos, v.closed = self.pos + 1, true
  end
  self.depth = self.depth - 1
end

-- ---- collecting ----
-- an answer: {at = first byte to replace, list = {{text, hint, priority}}}; nil when the value is finished
local Lister = {}
Lister.__index = Lister
function Engine:lister(at, typed)
  local quote = typed:match("^[\"']")
  return setmetatable({style = self.style, at = at, typed = typed, quote = quote, bare = quote and typed:sub(2) or typed, list = {}}, Lister)
end
function Lister:add(text, hint, priority)
  priority = priority or 0
  if priority < 0 and not self.style.others then return end
  self.list[#self.list + 1] = {text = text, hint = hint or "", priority = priority}
end
function Lister:raw(text, hint, priority)
  if text == self.typed then self.exact = true
  elseif begins(text, self.typed) then self:add(text, hint, priority) end
end
function Lister:put(inside, hint, priority)
  local q = self.quote or '"'
  local escaped = inside:gsub("[\\" .. q .. "]", "\\%0")
  local quotes = self.quote or self.style.quotes or inside == "" or inside == "true" or inside == "false" or inside:find("[^%w_%-%+]")
  if not quotes and inside == self.typed then self.exact = true
  else
    local text = quotes and q .. escaped .. q or inside
    if begins(text, self.typed) then self:add(text, hint, priority) end
  end
end
function Lister:id(name, hint, priority, tag)  -- name is without minecraft:
  if #self.list >= 100 then return end
  local mark = tag and "#" or ""
  local bare = self.bare
  if tag and bare:sub(1, 1) == "#" then bare = bare:sub(2) end
  local whole = full(name)
  if bare ~= "" and begins(name, bare) then self:put(mark .. name, hint, priority)
  elseif begins(whole, bare) then self:put(mark .. whole, hint, priority) end
end
function Lister:done() if not self.exact then return self end end

function Engine:ops(chars)  -- characters for the end. Nothing follows wrong text
  local out = {at = #self.text + 1, list = {}}
  if self.halt.at > #self.text then
    for c in chars:gmatch(".") do out.list[#out.list + 1] = {text = c, hint = "", priority = 0} end
  end
  return out
end

-- ---- the tags of a type ----
local function lookup(key)
  local kind, name = key:match("^([^/]*/)(.*)$")
  if kind == "entity/" or kind == "block/" or kind == "particle/" then
    name = full(name)
    key = kind == "block/" and book.blocks[name] or kind .. name
  end
  return book.maps[key] or kind == "entity/" and book.is("entity_type", name) and book.stranger or nil
end
Engine.lookup = lookup
local function field(name, t, priority) return {name = name, type = t, notes = {}, priority = priority} end
local function with(f, more) return {parent = more, own = {f}} end

function Engine:components(item)  -- item is nil when it is not known: everything fits
  local out, suits = {own = {}}, item and self.now.suits(full(item))
  for _, name in ipairs(book.names("data_component_type")) do
    local id = full(name)
    local known = book.items[id]
    if name == "creative_slot_lock" or name == "map_post_processing" then  -- have no text form
    elseif not known then out.own[#out.own + 1] = {name = name, id = id, type = make("unknown"), notes = {}, priority = 0}
    else
      local fits = not item or known.notes.AlwaysRelevant or suits[name]
      for _, one in ipairs(known.notes.RelevantComponentForItem or {}) do fits = fits or full(one) == full(item) end
      out.own[#out.own + 1] = {name = name, id = id, type = known.type, notes = known.notes, priority = self:rank(known, nil, not fits)}
    end
  end
  return out
end
function Engine:rank(f, home, idle)
  if f.priority then return f.priority end
  local n = f.notes
  local best = n.Recommended or n.OptRecommended
  if best then return 100 + (tonumber(best[1]) or 0) end
  local named = false
  if home then
    local eq, none = n.RelevantIfEq, n.RelevantIfNotDef
    local told = eq and eq[1] and wordOf(home, eq[1])
    if told then
      for i = 2, #eq do named = named or eq[i] == told or eq[i] == "minecraft:" .. told end
      idle = not named
    end
    if none and not named then
      for _, one in ipairs(none) do idle = idle or tagOf(home, one) ~= nil end
    end
  end
  if idle then return -1 end
  return n.RecommendedIfRelevant and (named or not home or not n.RelevantIfEq) and 100 or 0
end
local function textTags(v)
  local first, out = lookup("text/nbtac:initial_content"), {own = {}}
  local kind = v and wordOf(v, "type")
  if kind == "translatable" then kind = "translate" end
  if v and not kind then
    book.each(first, function(f) if not kind and f.name ~= "type" and tagOf(v, f.name) then kind = f.name end end)
  end
  book.each(first, function(f)
    out.own[#out.own + 1] = {name = f.name, type = f.type, notes = f.notes, priority = (not kind or f.name == kind) and 100 or -1}
  end)
  for _, key in ipairs {"text/nbtac:common", "text/nbtac:style"} do
    book.each(lookup(key), function(f) out.own[#out.own + 1] = f end)
  end
  return out
end
local function holding(own) local t = make("compound") t.fields = {own = own} return t end
function Engine:fields(t, v)
  local n, a = t.name, t.args
  if n == "compound" then return t.fields end
  if n:sub(1, 1) == "#" then return lookup("compound/nbtac:" .. n:sub(2)) end
  if n == "AnyEntity" then return book.stranger end
  if n == "Tags" then return a[1] and lookup(a[1]) end
  if n == "TagsWithId" then
    if not a[1] then return nil end
    local id = full(a[1]:match("/(.*)$") or a[1])
    if a[1]:sub(1, 6) == "block/" and book.blocks[id] then id = book.blocks[id]:sub(7) end
    return with(field("id", make("Id", {id}), 200), lookup(a[1]))
  end
  if n == "TagsFromId" then return with(field("id", make("RegistryKey", {a[1]}), 200), a[2] and lookup(a[2])) end
  if n == "ParticleType" then return with(field("type", make("RegistryKey", {"minecraft:particle_type"}), 200), a[1] and lookup(a[1])) end
  if n == "Brain" then
    local known, all = a[1] and lookup("_entity/minecraft:_brain/" .. plain(a[1])), {}
    if known then
      book.each(known, function(f) all[#all + 1] = field(f.name, holding {field("value", f.type, 200), field("ttl", make("long"))}) end)
    end
    return with(field("memories", holding(all), 200))
  end
  if n == "BlockStateTags" then
    local out = {own = {}}
    for _, one in ipairs(a[1] and book.states(a[1]) or {}) do out.own[#out.own + 1] = field(one[1], make("Enum", one[2])) end
    return out
  end
  if n == "ItemComponents" then return self:components(a[1]) end
  if n == "Enchantments" then
    local out = {own = {}}
    for _, name in ipairs(book.names("enchantment")) do
      if self.now.exists("enchantment", name) then
        out.own[#out.own + 1] = {name = name, id = full(name), type = make("int"), notes = {}, priority = 0}
      end
    end
    return out
  end
  if n == "MapDecorations" then
    local out = {own = {}}
    for _, t in ipairs(v and v.tags or {}) do if t.key then out.own[#out.own + 1] = field(t.key, make("#map_decoration"), 0) end end
    return out
  end
  if isText(t) then return textTags(v) end
  if n == "list" or n == "either" then
    for _, i in ipairs(t.inner) do
      local m = self:fields(i, v)
      if m then return m end
    end
  end
end

-- ---- $..$ is filled from what is written already ----
local function dynamic(path, v)
  if not v then return nil end
  if path:sub(1, 1) == "@" then  -- @action@show_item;minecraft:item;...
    local key, rest = path:match("^@([^@]*)@(.*)$")
    local told = key and v.owner and wordOf(v.owner.home, key)
    if told then for from, to in rest:gmatch("([^;]*);([^;]*);?") do if from == told then return to end end end
    return nil
  end
  local upward = false
  for part in path:gmatch("[^/]+") do
    upward = part == ".."
    if upward then v = v.owner and v.owner.home
    else
      local t = v.shape == "compound" and (tagOf(v, part) or part == "Name" and tagOf(v, "id"))
      v = t and t.val
    end
    if not v then return nil end
  end
  if upward then return v.owner and v.owner.key end
  return v.shape == "word" and v.text or nil
end
function Engine:settle(t, v, shape, empty)
  for _ = 1, 8 do
    if not t then return nil end
    if t.live then
      local own = {name = t.name, inner = t.inner, args = {}, fields = t.fields}
      for _, arg in ipairs(t.args) do
        local failed = false
        local made = arg:gsub("%$([^$]*)%$", function(path)
          local found = dynamic(path, v)
          failed = failed or not found
          return found or ""
        end)
        if failed then break end
        own.args[#own.args + 1] = made
      end
      t = own
    elseif t.name == "Depends" then
      local told, chosen = v and v.owner and t.args[1] and wordOf(v.owner.home, t.args[1]), nil
      for i, one in ipairs(t.inner) do
        if told and not chosen and (t.args[i + 1] == told or t.args[i + 1] == "minecraft:" .. told) then chosen = one end
      end
      t = chosen
    elseif t.name == "either" and not (shape == "word" and empty) then
      local chosen
      for _, i in ipairs(t.inner) do
        local b = basis(i)
        local want = b == "compound" and "compound" or b == "list" and "list" or arrays[b] and "array" or "word"
        if not chosen and (want == shape or shape == "word" and isText(i)) then chosen = i end
      end
      t = chosen or shape ~= "word" and t.inner[1] or nil
    else return t end
  end
  return t
end
local function element(t, array)
  if not t then return nil end
  if isText(t) then return t end
  if t.name == "list" then return t.inner[1] end
  local b = basis(t)
  return array and make(b == "byte_array" and "byte" or b == "long_array" and "long" or "int") or nil
end
local function length(t)
  if not t then return 0 end
  return t.name == "UUID" and 4 or t.name == "BlockPos" and 3 or (t.name == "list" or t.name == "int_array") and tonumber(t.args[1]) or 0
end

-- ---- values ----
function Engine:value(raw, v)
  local typed = v.shape == "word" and self.text:sub(v.at) or ""
  local t = self:settle(raw, v, v.shape, typed == "")
  if v.shape == "word" then
    if v.closed and self.text:find("^[ \n]*$", v.stop) and (v.quoted or v.stop <= #self.text) then return nil end
    return self:plainValue(t, v, typed)
  end
  if v.closed then return nil end
  if v.shape == "compound" then
    if t and t.name == "EmptyCompound" then return self:only(v, "{}") end
    return self:compound(t and self:fields(t, v), v)
  end
  if v.shape == "list" and t and arrays[basis(t)] then return self:only(v, arrays[basis(t)]) end
  if not v.items[1] then return self:ops("]") end
  local found = self:value(element(t, v.shape == "array"), v.items[#v.items])
  if found then return found end
  local most, size = length(t), #v.items
  local exact = most > 0 and v.shape == "array"
  return self:ops((most > 0 and size >= most and "" or ",") .. (exact and size < most and "" or "]"))
end
function Engine:only(v, text, hint)
  local l = self:lister(v.at, self.text:sub(v.at))
  l:raw(text, hint)
  return l
end
function Engine:compound(map, v)
  local last = v.tags[#v.tags]
  if not last or #v.tags == 1 and not v.last then return self:ops("}") end
  if not last.val then
    if last.key and get(map, last.key) then return self:ops(self.halt.expect) end
    local found = map and self:keys(map, v, v.last, true) or {at = 1, list = {}}
    if not found.list[1] and last.key then return self:ops(self.halt.expect) end
    return found
  end
  local f = get(map, last.key)
  return self:value(f and f.type, last.val) or self:ops(",}")
end
function Engine:keys(map, home, at, hideUsed)
  local l = self:lister(at, self.text:sub(at))
  book.each(map, function(f)
    if hideUsed then
      for i = 1, #home.tags - 1 do
        local key = home.tags[i].key
        if key and (key == f.name or f.id and full(key) == f.id) then return end
      end
    end
    local name = f.name
    if f.id and l.bare:find(":", 1, true) then name = f.id end
    if begins(name, l.bare) then l:put(name, hintOf(f.type), self:rank(f, home)) end
  end)
  return l
end

local function digits(s)  -- "part" of a number, a "whole" one, or nil
  local rest = s:gsub("^[%+%-]", "")
  if rest:find("^0[xb]") then return rest == "0x" and "part" or "whole" end
  local count, after = rest:match("^([%d_]*%.?[%d_]*)()")
  if not count:find("%d") then return after > #rest and "part" or nil end
  rest = rest:sub(after)
  if rest:find("^[eE]") then
    local more = rest:match("^[eE][%+%-]?%d+()")
    if not more then return rest:find("^[eE][%+%-]?$") and "part" or nil end
    rest = rest:sub(more)
  end
  return (rest == "" or rest:lower():find("^[us]?[bsilfd]$")) and "whole" or nil
end
function Engine:free(v, typed, hint)
  local l = self:lister(v.at, typed)
  if typed == "" then l:raw('"', hint) elseif not l.quote and v.closed then return nil end
  return l
end
function Engine:plainValue(t, v, typed)
  local over = self.halt.at > #self.text
  if not t then
    if v.closed and over then return nil end
    return {at = v.at, list = {}}
  end
  local l, n = self:lister(v.at, typed), t.name
  if n == "either" then  -- nothing is written yet: both
    for _, i in ipairs(t.inner) do
      local one = self:plainValue(self:settle(i, v, "word", true), v, typed)
      for _, s in ipairs(one and one.list or {}) do
        if s.hint == "" then s.hint = hintOf(i) end
        l.list[#l.list + 1] = s
      end
    end
    return l
  end
  local b = basis(t)
  if isText(t) then
    if typed ~= "" then return self:free(v, typed) end
    l:raw('"', "text", 3) l:raw("{", "text component", 2) l:raw("[", "list of text components", 1)
    return l
  end
  if n == "EmptyCompound" then return self:only(v, "{}") end
  if n == "RandomUUID" then
    local part = {}
    for i = 1, 4 do part[i] = tostring(math.random(-0x80000000, 0x7fffffff)) end
    return self:only(v, "[I;" .. table.concat(part, ",") .. "]", "uuid")
  end
  if b == "compound" or b == "list" or arrays[b] then return self:only(v, b == "compound" and "{" or b == "list" and "[" or arrays[b]) end
  if n == "DescribedEnum" then
    for i = 1, #t.args - 1, 2 do
      if b == "string" then l:put(t.args[i], t.args[i + 1], 99 - i // 2) else l:raw(t.args[i], t.args[i + 1], 99 - i // 2) end
    end
  elseif n == "Enum" or n == "OrderedEnum" then
    for i, one in ipairs(t.args) do
      local priority = n == "Enum" and math.max(0, 100 - i) or 99
      if b == "string" then l:put(one, "", priority) else l:raw(one, "", priority) end
    end
  elseif n == "DynamicEnum" or n == "DynamicOrderedEnum" then
    for one in (enums[t.args[1]] or ""):gmatch("%S+") do l:put(one, "", 99) end
  elseif n == "LongSeed" then
    if digits(typed) == "whole" then return nil end
    l:raw("0", "random", 1)
  elseif b == "boolean" then
    if typed == "1b" or typed == "0b" or typed == "true" or typed == "false" then return nil end
    for _, one in ipairs(self.style.short and {"1b", "0b"} or {"true", "false"}) do l:raw(one, "boolean") end
  elseif numbers[b] then
    if typed ~= "" and digits(typed) == "whole" then return nil end
  elseif b == "unknown" then
    if typed ~= "" and v.closed and over then return nil end
  elseif n == "string" then return self:free(v, typed, "string")
  elseif n == "EntitySelector" then
    if typed ~= "" and not l.quote then return v.closed and nil or l end
    for c in ("aenprs"):gmatch(".") do l:put("@" .. c, "selector") end
  else
    local hint, known = self:ids(t, l)
    if not l.list[1] and not l.exact and (typed == "" or l.quote and not known) then return self:free(v, typed, hint) end
  end
  return l:done()
end
function Engine:ids(t, l)  -- names from a list of the game. Gives the hint, and whether there is a list
  local n, arg = t.name, t.args[1]
  local function all(words, hint)
    for one in words:gmatch("%S+") do l:id(one, hint) end
    return hint, true
  end
  if n == "Id" then return all(plain(arg or ""), "id") end
  if n == "TextColor" then
    for name, rgb in colors:gmatch("(%S+) (%S+)") do l:put(name, {text = "#" .. rgb, color = tonumber(rgb, 16)}) end
    return "color", true
  end
  if n == "Font" then return all("alt default illageralt uniform", "font") end
  if n == "Atlas" then return all(atlases, "atlas") end
  if n == "Keybind" then
    for _, name in ipairs(book.keys()) do l:put(name, client.translate(name)) end
    return "key", true
  end
  if n == "ScoreboardTeam" then return "team" end
  local key = n == "LootTable" and "loot_table" or n == "PotDecoration" and "decorated_pot_pattern" or n == "MapDecorationType" and "map_decoration_type"
    or n == "ItemModel" and "item" or arg and plain(arg)
  if not key then return "string" end
  local names, marks = book.names(key), (n == "RegistryTagKey" or n == "RegistryBoth") and book.tags(key)
  local tagsOnly = n == "RegistryTagKey"
  for _, name in ipairs(not tagsOnly and names or {}) do
    if self.now.exists(key, name) then l:id(name, key) end
  end
  for _, name in ipairs(marks or {}) do l:id(name, key .. " tag", 0, true) end
  return key, names ~= nil
end

-- ---- from the start ----
function Engine:tree(t, from, self_, owner)  -- self_: the id of this entity or block. Gives an answer, or nil and whether it went well
  self.pos, self.depth = from, 0
  local v = self:next(owner)
  if self_ and v.shape == "compound" then addWord(v, "id", self_) end
  local fine, why = guard(self.read, self, v)
  if fine and v.shape ~= "word" then return nil, true end
  self.halt = why or {at = self.pos, expect = ""}
  if v.shape == "word" and v.closed then  -- the next one has begun: [damage=5,
    self:spaces()
    if self:peek():find("[,%]|]") then return nil, true end
    self.pos = self.halt.at
  end
  local found = self:value(t, v)
  if found then return found end
  return nil, self.halt.at > #self.text or v.closed
end
-- a path. Gives an answer and the type of the place where it ends
function Engine:path(root, self_)
  local top = newValue("compound")
  if self_ then addWord(top, "id", self_) end
  local here, t, map, inside, last = top, root, root and self:fields(root, top), false, nil
  local function walk()
    while true do
      local tag = addTag(here)
      here.last = self.pos
      if self:ended() then tag.key = "" else self:word(tag, "key") end
      local f = get(map, tag.key)
      t = f and f.type
      local list, body, sub = false, false, nil
      if self:peek() == "[" then
        tag.val = newValue("list", tag, self.pos)
        self.pos = self.pos + 1
        local of = t and t.name ~= "either" and t or nil
        for _, i in ipairs(t and not of and t.inner or {}) do if not of and basis(i) == "list" then of = i end end
        t, list = element(of), true
        sub = newValue("compound", nil, self.pos)
        tag.val.items[1] = sub
      else
        sub = newValue("compound", tag, self.pos)
        tag.val = sub
      end
      if self:peek() == "{" then
        inside = true
        self:read(sub)
        inside, body = false, true
      end
      local function shape(want)
        if not t then return false end
        if basis(t) == want then return true end
        for _, i in ipairs(t.name == "either" and t.inner or {}) do if basis(i) == want then return true end end
        return false
      end
      if list then
        if not body then
          if self:ended() and shape("compound") then self.halt = {at = self.pos, expect = ""} return self:ops("{") end
          if self:peek() ~= "]" then self:word({}, "index") end
        end
        self:expect("]")
      end
      if self:peek() ~= "." then
        if self:ended() then last = self:settle(t, sub, "compound", false) end
        self.halt = {at = self.pos, expect = ""}
        local nothing = {at = self.pos, list = {}}
        if not self:ended() or not map then return nothing end
        if not f then return (list or body) and nothing or self:keys(map, here, here.last, false) end
        if not t then return nothing end
        if not list and (shape("list") or arrays[basis(t)]) then return self:ops(shape("compound") and "[{." or "[") end
        return shape("compound") and self:ops(body and "." or "{.") or nothing
      end
      here = sub
      local sure = self:settle(t, sub, "compound", false)
      map = sure and self:fields(sure, sub)
      self.pos = self.pos + 1
    end
  end
  local out
  local fine, why = guard(function() out = walk() end)
  if fine then return out, last end
  self.halt = why
  local tag = here.tags[#here.tags]
  if inside and tag then
    local v = tag.val
    local found = self:value(t, v.shape == "list" and v.items[#v.items] or v)
    if found then return found end
  end
  return self:ops(why.expect)
end

-- item[...]. official: the client completes the names of the components itself
function Engine:item(predicate, official)
  local open = self.text:find("[", 1, true)
  if not open then return nil end
  local id = self.text:sub(1, open - 1)
  id = id ~= "" and not id:find("^[#*]") and full(id) or nil
  local all, stack, parts = self:components(id), newValue("compound"), newValue("compound")
  if id then addWord(stack, "id", id) end
  local holder, slot, used = addTag(stack, "components"), addTag(parts), {}
  parts.owner = holder
  local function close() self.halt = {at = self.pos, expect = ""} return self:ops(predicate and ",|]" or ",]") end
  self.pos = open + 1
  while true do
    self:spaces()
    local negated = self:peek() == "!"
    if negated then self.pos = self.pos + 1 self:spaces() end
    local from = self.pos
    self.pos = self.text:match("^[a-z0-9_%-%./:]*()", from)
    local name = self.text:sub(from, self.pos - 1)
    if self:ended() then
      if official then return nil end
      local l, tail = self:lister(from, name), negated and not predicate and "" or "="
      local function one(short, whole, hint, priority)
        if used[whole] then return end
        local n = begins(short, name) and short or begins(whole, name) and whole
        if n and n .. tail == name then l.exact = true elseif n then l:add(n .. tail, hint, priority) end
      end
      book.each(all, function(f) one(f.name, f.id, hintOf(f.type), self:rank(f)) end)
      if predicate then one("count", "minecraft:count", "int", 0) end
      if name == "" and not negated then l:raw("!", predicate and "without" or "remove", 80) end
      if l.exact and not l.list[1] then return close() end
      return l
    end
    used[full(name)] = true
    self:spaces()
    local mark = self:peek()
    if not (negated and not predicate) and (mark == "=" or predicate and mark == "~") then
      self.pos = self.pos + 1
      self:spaces()
      local f, t = get(all, name), nil
      if mark == "=" then t = f and f.type or full(name) == "minecraft:count" and make("int") or nil end
      slot.key = name
      local found, whole = self:tree(t, self.pos, nil, slot)
      if not whole then return found end
      self:spaces()
    elseif self:ended() and not negated then
      self.halt = {at = self.pos, expect = ""}
      return self:ops(predicate and "=~,|]" or "=")
    end
    if self:ended() then return close() end
    if self:peek() ~= "," and not (predicate and self:peek() == "|") then return nil end
    self.pos = self.pos + 1
  end
end

Engine.element, Engine.isArray = element, function(t) return arrays[basis(t)] ~= nil end
return Engine
