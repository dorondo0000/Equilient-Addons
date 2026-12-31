-- The menu of one line: big buttons on the left, the ways to copy it to the right of the one under the mouse.
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local HIGH = 18
local CODES = {[0x000000] = "0", [0x0000aa] = "1", [0x00aa00] = "2", [0x00aaaa] = "3", [0xaa0000] = "4", [0xaa00aa] = "5", [0xffaa00] = "6", [0xaaaaaa] = "7",
               [0x555555] = "8", [0x5555ff] = "9", [0x55ff55] = "a", [0x55ffff] = "b", [0xff5555] = "c", [0xff55ff] = "d", [0xffff55] = "e", [0xffffff] = "f"}
local LOOKS = {{"obfuscated", "k"}, {"bold", "l"}, {"strikethrough", "m"}, {"underlined", "n"}, {"italic", "o"}}
local M = {}
local menu

local function coded(parts)        -- the text with & codes for colours and styles
  local out, before = {}, ""
  for _, part in ipairs(parts) do
    if part.text and part.text ~= "" then
      local now = part.color and "&" .. (CODES[part.color & 0xffffff] or ("#%06x"):format(part.color & 0xffffff)) or ""
      for _, look in ipairs(LOOKS) do if part[look[1]] then now = now .. "&" .. look[2] end end
      if now ~= before then out[#out + 1] = (part.color or before == "") and now or "&r" .. now end
      before = now
      out[#out + 1] = part.text
    end
  end
  return table.concat(out)
end

local function links(parts, text)
  local out, known = {}, {}
  local function add(url) if url and not known[url] and #out < 8 then known[url] = true out[#out + 1] = url end end
  for _, part in ipairs(parts) do add(part.url) end
  for url in text:gmatch("https?://[^%s<>\"]+") do add((url:gsub("[.,;:!?)%]}']+$", ""))) end
  return out
end

-- what = {line, text, parts, time, full, unix, who}
function M.open(what, x, y)
  menu = {line = what.line, x = x, y = y, groups = {}, sure = false}
  local function group(label, icon, ways, run) menu.groups[#menu.groups + 1] = {label = label, icon = icon, ways = ways or {}, run = run} end
  group(tr("Copy Text", "텍스트 복사"), "minecraft:oak_sign", {{tr("Raw", "원문"), what.text}, {tr("Formatted", "포맷됨"), coded(what.parts)}})
  if what.time then group(tr("Copy Time", "시각 복사"), "minecraft:clock", {{tr("Time", "시각"), what.time}, {"Unix", tostring(what.unix)}}) end
  local urls = links(what.parts, what.text)
  if urls[1] then
    local ways = {}
    for i, url in ipairs(urls) do ways[i] = {tr("Link ", "링크 ") .. i, url} end
    group(tr("Copy Links", "링크 복사"), "minecraft:iron_chain", ways)
  end
  if what.who and what.who.name then
    local ways = {{tr("Name", "이름"), what.who.name}}
    if what.who.uuid then ways[2] = {"UUID", what.who.uuid} end
    group(tr("Copy Sender", "보낸 사람 복사"), "minecraft:name_tag", ways)
    menu.groups[#menu.groups].face = what.who.uuid or what.who.name
  end
  group(tr("Delete", "삭제"), "minecraft:barrier", nil, function()
    if setting("ask_delete") and not menu.sure then menu.sure, menu.placed = true, false return true end
    what.line:remove()
  end)
end

function M.close() menu = nil end
function M.is_open() return menu ~= nil end

local function place(g)            -- once the widths are known
  local w, h = g:size()
  local first, second, rows = 0, 0, #menu.groups
  if menu.sure then menu.groups[#menu.groups].label = tr("Click again to delete", "한 번 더 누르면 삭제") end
  for i, group in ipairs(menu.groups) do
    first = math.max(first, g:width(group.label) + 26)
    group.wide = 0
    for _, way in ipairs(group.ways) do group.wide = math.max(group.wide, g:width(way[1]) + 10) end
    second, rows = math.max(second, group.wide), math.max(rows, i - 1 + #group.ways)
  end
  menu.x = math.max(0, math.min(menu.x, w - first - second - 2))
  menu.y = math.max(0, math.min(menu.y, h - rows * HIGH - 2))
  menu.first, menu.placed = first, true
end

local function under(mx, my)       -- the group and the way at a point
  if not menu.placed or mx < menu.x then return end
  local row = (my - menu.y) // HIGH + 1
  if my < menu.y then return end
  if mx < menu.x + menu.first then return menu.groups[row] and row end
  local group = menu.groups[menu.open or 0]
  local way = group and row - menu.open + 1
  if group and mx < menu.x + menu.first + group.wide and group.ways[way] then return menu.open, way end
end

local function hint(g, text, x, y) -- what will be copied
  local lines, rest = {}, text:gsub("\n", " ")
  while rest ~= "" and #lines < 6 do
    local cut = #rest
    if g:width(rest) > 170 then
      local low, high = 1, utf8.len(rest) or 1
      while low < high do
        local middle = (low + high + 1) // 2
        if g:width(rest:sub(1, utf8.offset(rest, middle + 1) - 1)) <= 170 then low = middle else high = middle - 1 end
      end
      cut = utf8.offset(rest, low + 1) - 1
    end
    lines[#lines + 1], rest = rest:sub(1, cut), rest:sub(cut + 1)
  end
  local wide = 0
  for _, line in ipairs(lines) do wide = math.max(wide, g:width(line)) end
  local w, h = g:size()
  if x + 16 + wide > w then x = math.max(0, x - wide - 24) end
  x, y = x + 12, math.max(4, math.min(y - 12, h - #lines * 10 - 6))
  g:fill(x - 4, y - 4, wide + 8, #lines * 10 + 6, 0xf0100010)
  g:outline(x - 4, y - 4, wide + 8, #lines * 10 + 6, 0xff28007f)
  for i, line in ipairs(lines) do g:text(line, x, y + (i - 1) * 10) end
end

function M.draw(g, mx, my)
  if not menu then return end
  if not menu.line:get() then menu = nil return end
  if not menu.placed then place(g) end
  local at, way = under(mx, my)
  if at then menu.open = at end
  local function button(x, y, w, label, over)
    g:sprite(over and "widget/button_highlighted" or "widget/button", x, y, w, HIGH)
    return x, y
  end
  for i, group in ipairs(menu.groups) do
    local x, y = button(menu.x, menu.y + (i - 1) * HIGH, menu.first, group.label, i == at and not way)
    if group.face then g:face(group.face, x + 2, y + 1, 16) else g:item(group.icon, x + 1, y + 1) end
    g:text(group.label, x + 20 + (menu.first - 24 - g:width(group.label)) // 2, y + 5)
  end
  local group = menu.groups[menu.open or 0]
  if not group then return end
  for i, one in ipairs(group.ways) do
    local x, y = button(menu.x + menu.first, menu.y + (menu.open + i - 2) * HIGH, group.wide, one[1], i == way)
    g:text(one[1], x + (group.wide - g:width(one[1])) // 2, y + 5)
  end
  if at and group.ways[way or 1] then hint(g, group.ways[way or 1][2], way and mx or menu.x + menu.first + group.wide, my) end
end

-- true when the click was for the menu
function M.click(mx, my)
  if not menu then return false end
  local at, way = under(mx, my)
  if not at then menu = nil return false end
  sound.play("minecraft:ui.button.click", {volume = 0.25})
  local group = menu.groups[at]
  if group.run then
    if not group.run() then menu = nil end
    return true
  end
  local text = group.ways[way or 1][2]
  client.copy(text)
  local short = utf8.len(text) and utf8.len(text) > 60 and text:sub(1, utf8.offset(text, 61) - 1) .. "..." or text
  hud.toast{title = {{text = tr("Copied to the clipboard", "클립보드에 복사했습니다"), color = 0x55ff55}}, text = #short < 1000 and short or nil, time = 3}
  menu = nil
  return true
end

return M
