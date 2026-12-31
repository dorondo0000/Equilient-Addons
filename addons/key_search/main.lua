-- Key Binds: search, filter, order and a keyboard. The rows are the game's own, only moved or hidden.
local board = require("board")
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end

local TOP = 36                     -- where the game puts the first row of the list
local query, filter, order, drawn = "", 1, 1, false
local rows, title, field, flip, picture, only

local function collect(s)
  rows, title = {}, nil
  local group, scroll
  for _, widget in ipairs(s:widgets()) do
    local at = widget:get()
    if at.kind == "label" and at.id:find("^key%.categor") then
      scroll = scroll or TOP - at.y
      group = {widget = widget, text = at.text, y = at.y + scroll}
      rows[#rows + 1] = group
    elseif at.kind == "label" and not group then title = title or widget
    elseif group and at.kind == "button" and at.id:find("^key%.") and not at.id:find("%.reset$") then
      rows[#rows + 1] = {widget = widget, reset = s:find(at.id .. ".reset"), id = at.id, y = at.y + scroll,
                         name = client.translate(at.id), group = group}
    end
  end
  for i, row in ipairs(rows) do row.index, row.now = i, row.y end
end

local function read()              -- what is bound to what, now
  local unbound = client.translate("key.keyboard.unknown")
  for _, row in ipairs(rows) do
    if row.id then
      local text = row.widget:get().text
      local twice = text:match("^%[ (.+) %]$")      -- how the game marks a key with several uses
      row.key, row.clash = twice or text, twice ~= nil
      row.free = row.key == unbound
      row.changed = row.reset and row.reset:get().active
    end
  end
end

local function wanted(row)
  if filter == 2 and not row.clash or filter == 3 and not row.free or filter == 4 and not row.changed then return false end
  if only then return row.key == only and not row.free end
  if query == "" then return true end
  local where = row.name
  if setting("search_in") >= 2 then where = where .. "\n" .. row.key end
  if setting("search_in") >= 3 then where = where .. "\n" .. row.group.text end
  return where:lower():find(query, 1, true) ~= nil
end

local function put(row, y)          -- no y hides the row
  for _, widget in ipairs{row.widget, row.reset} do widget:set{visible = y ~= nil, y = y and widget:get().y + y - row.now} end
  row.now = y or row.now
end

local found = 0
local function arrange()
  if not rows or not rows[1] then return end
  read()
  local list, height = {}, 0
  found = 0
  if not drawn then
    for _, row in ipairs(rows) do
      if row.id and wanted(row) then
        found = found + 1
        if order == 1 and not row.group.used then
          row.group.used, list[#list + 1] = true, row.group
        end
        list[#list + 1] = row
      end
    end
  end
  if order > 1 then
    local by = order == 2 and "name" or "key"
    table.sort(list, function(a, b)
      if by == "key" and a.free ~= b.free then return b.free end
      if a[by] ~= b[by] then return a[by]:lower() < b[by]:lower() end
      return a.index < b.index
    end)
  end
  -- The game keeps the scroll of its list. Short results start where the player is looking.
  local all = rows[#rows].y + 20 - TOP
  local start = #list == #rows and 0 or math.max(0, math.min(rows[1].now - rows[1].widget:get().y, all - #list * 20))
  for _, row in ipairs(list) do
    row.goal = TOP + start + height + (row.id and -1 or 0)
    height = height + 20
  end
  for _, row in ipairs(rows) do put(row, row.goal) row.goal, row.used = nil, nil end
end

local function remember()
  if setting("remember") then save.set{filter = filter, order = order} end
end

-- ---- the keyboard ----
local function plan(w, h)
  local u = math.max(8, math.min(24, (w - 12) // board.w, (h - 74) // board.h))
  return u, (w - math.floor(u * board.w)) // 2, 36 + (h - 70 - math.floor(u * board.h)) // 2
end

local function box(cap, u, x0, y0)
  local x, y = math.floor(cap.x * u), math.floor(cap.y * u)
  return x0 + x, y0 + y, math.floor((cap.x + cap.w) * u) - x - 1, math.floor((cap.y + cap.h) * u) - y - 1
end

local function uses()              -- key text to rows
  local map = {}
  for _, row in ipairs(rows) do
    if row.id and not row.free then
      local list = map[row.key] or {}
      map[row.key], list[#list + 1] = list, row
    end
  end
  return map
end

local function name(cap)           -- as Controls writes it
  if cap.id:find("^key%.mouse%.%d") then return client.translate("key.mouse", cap.id:match("%d")) end
  local text = client.translate(cap.id)
  return text == cap.id and cap.id:match("[^.]*$"):upper() or text
end

local hovered
local function turn(on)            -- the keyboard or the list
  drawn, hovered = on, nil
  flip:set{text = on and tr("List", "목록") or tr("Keyboard", "키보드")}
  arrange()
  picture = uses()
end

local function paint(g, mx, my)
  local w, h = g:size()
  if not drawn then
    if found == 0 then
      local text = tr("No key bind matches", "맞는 키가 없습니다")
      g:text(text, (w - g:width(text)) // 2, h // 2 - 4, 0xa0a0a0)
    end
    return
  end
  local u, x0, y0 = plan(w, h)
  hovered = nil
  for _, cap in ipairs(board.caps) do
    local x, y, cw, ch = box(cap, u, x0, y0)
    cap.text = cap.text or name(cap)
    local used = picture[cap.text]
    local clash = false
    for _, row in ipairs(used or {}) do clash = clash or row.clash end
    local over = mx >= x and mx < x + cw and my >= y and my < y + ch
    if over then hovered = used and {cap = cap, used = used} end
    g:sprite(used and (over and "widget/button_highlighted" or "widget/button") or "widget/button_disabled", x, y, cw, ch)
    local label = cap.label or cap.text
    local size = math.min(1, (cw - 3) / math.max(1, g:width(label)))
    g:push()
    g:move(x + (cw - g:width(label) * size) / 2, y + (ch - 8 * size) / 2)
    g:scale(size)
    g:text(label, 0, 0, clash and 0xff5555 or used and 0xffffff or 0x707070)
    g:pop()
  end
  if hovered then
    local lines, wide = {hovered.cap.text}, g:width(hovered.cap.text)
    for _, row in ipairs(hovered.used) do
      lines[#lines + 1] = (row.id:find("^key%.debug%.") and "F3 + " or "") .. row.name
      wide = math.max(wide, g:width(lines[#lines]))
    end
    local high = #lines * 10 + 6
    local x, y = math.min(mx + 10, w - wide - 10), my + 14
    if y + high > h then y = my - high - 4 end
    g:fill(x, y, wide + 8, high, 0xf0100010)
    g:outline(x, y, wide + 8, high, 0xff28007f)
    for i, line in ipairs(lines) do g:text(line, x + 4, y + 4 + (i - 1) * 10, i == 1 and 0xffff55 or 0xffffff) end
  end
end

client.on("screen", function(info, s)
  if info.name ~= "options" or info.type ~= "keys" then return end
  collect(s)
  if not rows[1] then return end
  local reset = s:find("controls.resetAll")
  if reset and setting("confirm_reset") then
    local usual = reset:get().text
    local sure
    sure = s:button{at = reset, text = usual, on = function()
      if sure:get().text == usual then sure:set{text = tr("Click again: reset all", "한 번 더 누르면 모두 초기화")}
      else sure:set{text = usual} reset:press() end
    end}
  end
  if not setting("search") and not setting("board") then return end
  local middle = rows[2].reset:get().x - 118
  local x, right = middle - 170, middle + 170
  if title then title:set{visible = false} end
  if setting("board") then
    right = right - 54
    flip = s:button{x = right + 2, y = 8, w = 52, on = function() turn(not drawn) end}
  end
  if setting("search") then
    s:choice{x = right - 82, y = 8, w = 82, value = order, options = {tr("By category", "분류 순서"), tr("By name", "이름 순서"), tr("By key", "키 순서")},
             on = function(i) order = i remember() arrange() end}
    s:choice{x = right - 166, y = 8, w = 82, value = filter, options = {tr("All", "모든 키"), tr("Conflicts", "겹친 키"), tr("Not bound", "빈 키"), tr("Changed", "바꾼 키")},
             on = function(i) filter = i remember() arrange() end}
    field = s:field{x = x, y = 8, w = right - 170 - x, hint = client.translate("gui.recipebook.search_hint"), text = query, max = 60,
                    on = function(text) query, only = text:lower(), nil arrange() end}
  end
  if setting("board") then turn(drawn) else arrange() end
  s:draw(paint)
end)

client.on("screen_click", function(_, _, button, down, info)
  if info.name ~= "options" or info.type ~= "keys" then return end
  if drawn and hovered and button == 1 and down then
    only = hovered.cap.text
    if field then field:set{text = only} end
    turn(false)
    return false
  end
end)

client.on("screen_closed", function(info)
  if info.name ~= "options" or info.type ~= "keys" then return end
  rows, field, hovered, only = nil, nil, nil, nil
  query, drawn = "", false
  if not setting("remember") then filter, order = 1, 1 end
end)

if setting("remember") then filter, order = save.get().filter or 1, save.get().order or 1 end
