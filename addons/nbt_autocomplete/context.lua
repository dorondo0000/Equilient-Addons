-- Finds out where in a command the player is typing
local lines = require "commands"
local context = {}

local places = {}
local function place(name)
  if places[name] then return places[name] end
  local p = {words = {}, args = {}}
  places[name] = p
  local source = lines[tonumber(name) or name]
  if type(source) == "number" then source = lines[source] end
  for one in source:gmatch("%S+") do
    local what, to = one:match("^(.*)=(%w+)$")
    local arg, kind, count = what:match("^<([%w_]+):([%w_]+):?(%d*)>$")
    if arg then p.args[#p.args + 1] = {name = arg, kind = kind, words = tonumber(count) or 1, to = to}
    else p.words[what] = to end
  end
  return p
end

-- where the word that begins at `from` ends: at the first space outside brackets and quotes. nil when it goes on to the end
local function stop(text, from)
  local depth, quote, i = 0, nil, from
  while i <= #text do
    local c = text:sub(i, i)
    if quote then
      if c == "\\" then i = i + 1 elseif c == quote then quote = nil end
    elseif (c == '"' or c == "'") and (depth > 0 or i == from or text:sub(i - 1, i - 1) == ".") then quote = c
    elseif c == "{" or c == "[" or c == "(" then depth = depth + 1
    elseif c == "}" or c == "]" or c == ")" then depth = depth - 1
    elseif c == " " and depth <= 0 then return i end
    i = i + 1
  end
end

-- before: what stands before it, {name =, text =, jumps = "e" or "r"}; kinds: what can stand here; from: its first byte
function context.read(text)
  local before, here, at = {}, place("r"), 2
  if text:sub(at, at + 9) == "minecraft:" then at = at + 10 end
  while true do
    while text:sub(at, at) == " " do at = at + 1 end
    local till = stop(text, at)
    if not till then return {before = before, args = here and here.args or {}, known = here ~= nil, from = at} end
    local word = text:sub(at, till - 1)
    local to, entry = here and here.words[word], {name = word, text = word}
    if here and not to and here.args[1] then
      local arg = here.args[1]
      for _ = 2, arg.words do
        till = stop(text, till + 1)
        if not till then return {before = before, args = {}, known = true, from = at} end
      end
      to, entry = arg.to, {name = arg.name, text = text:sub(at, till - 1)}
    end
    if to == "e" or to == "r" then entry.jumps = to end
    before[#before + 1] = entry
    here = to and place(to) or nil
    at = till + 1
  end
end

return context
