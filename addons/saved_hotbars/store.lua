-- The saved items: rows of nine, each row a file. An item is kept as text, so that one this server does not know is not lost.
local M = {}
local rows, count = {}, 0          -- rows[n] = nine cells {text, stack, tried}, or false before it is read
local dirty, undo = {}, {}
local step

for _, name in ipairs(file.list("rows") or {}) do
  local n = math.tointeger(tonumber(name:match("^(%d+)%.json$")))
  if n and n > 0 then rows[n], count = false, math.max(count, n) end
end

local function row(n)
  if rows[n] == false then
    local ok, list = pcall(function() return json.decode(file.read(("rows/%04d.json"):format(n))) end)
    rows[n] = {}
    if ok and type(list) == "table" then
      for i = 1, 9 do rows[n][i] = {text = type(list[i]) == "string" and list[i] or ""} end
    else rows[n].broken = true end -- never written again, so that nothing is lost
  end
  return rows[n]
end
local function cell(i)
  local line = row((i - 1) // 9 + 1)
  return line and line[(i - 1) % 9 + 1]
end

function M.rows() return count end
function M.text(i) local one = cell(i) return one and one.text or "" end
function M.free(i)                 -- something can be put here
  local line = row((i - 1) // 9 + 1)
  return i <= 9000 and not (line and line.broken) and M.text(i) == ""
end
function M.stack(i)                -- the item, or nil; the second result tells whether something is there at all
  local one = cell(i)
  if not one or one.text == "" then return nil, false end
  if not one.tried then one.tried, one.stack = true, item.load(one.text) end
  return one.stack, true
end
function M.forget()                -- another server knows other items
  for _, line in pairs(rows) do if line then for i = 1, 9 do if line[i] then line[i].tried, line[i].stack = nil, nil end end end end
end
function M.search_ready()          -- reads the rest bit by bit; true when everything is there
  local stop = client.time(true) + 5
  for n = 1, count do
    if rows[n] == false then
      row(n)
      if client.time(true) > stop then return false end
    end
  end
  return true
end

local function write(i, text)
  local n = (i - 1) // 9 + 1
  if not row(n) then rows[n] = {} end
  if rows[n].broken then return end
  for k = 1, 9 do rows[n][k] = rows[n][k] or {text = ""} end
  rows[n][(i - 1) % 9 + 1] = {text = text}
  dirty[n] = true
  if text ~= "" then count = math.max(count, n) end
  while count > 0 do               -- no empty rows at the end
    local line, full = row(count), false
    if line then full = line.broken for k = 1, 9 do full = full or line[k].text ~= "" end end
    if full then break end
    count = count - 1
  end
end
function M.begin() step = {} undo[#undo + 1] = step if #undo > 50 then table.remove(undo, 1) end end
function M.put(i, text)
  step[#step + 1] = {i, M.text(i)}
  write(i, text)
end
function M.undo()                  -- takes the last step back and gives the first cell it touched
  local last = table.remove(undo)
  if not last or not last[1] then return end
  for k = #last, 1, -1 do write(last[k][1], last[k][2]) end
  return last[1][1]
end
function M.find(text)              -- where this very item is saved
  for i = 1, count * 9 do if M.text(i) == text then return i end end
end
function M.free_cell()
  for i = 1, count * 9 + 1 do if M.free(i) then return i end end
end
function M.free_row()
  for n = 1, count + 1 do
    local line = row(n)
    local empty = not line or not line.broken
    if line and empty then for k = 1, 9 do empty = empty and line[k].text == "" end end
    if empty then return n end
  end
end

-- Writes what changed; the client allows a few files a second
function M.flush(most)
  for n in pairs(dirty) do
    if most == 0 then return end
    most = most - 1
    local name, line, full = ("rows/%04d.json"):format(n), rows[n], false
    local list = {}
    for k = 1, 9 do list[k] = line[k].text full = full or list[k] ~= "" end
    local ok, why
    if full then ok, why = pcall(file.write, name, json.encode(list)) else ok, why = pcall(file.remove, name) end
    if not ok then return why end
    dirty[n] = nil
  end
end

return M
