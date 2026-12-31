-- A chest without an end for saved items. Everything in it and everything it gives is a copy.
local store, tip = require("store"), require("tip")
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local LINES, CELLS = 6, 54         -- the saved cells on the screen; after them come the backpack and the hotbar
local CHEST = "minecraft:textures/gui/container/generic_54.png"

local top = 0                      -- the first row on the screen
local query, found = "", nil       -- while searching: the numbers of the cells that fit
local ready = true                 -- every row has been read for the search
local held, from                   -- the text of what the mouse holds, and the saved cell it came from
local held_stack
local shift, control = false, false
local said, said_until = nil, 0
local glow, glow_until             -- the cell that has just changed
local sliding, searching = false, false
local left, up = 0, 0              -- the corner of the chest
local at_x, at_y = -1, -1          -- the mouse when the screen was last drawn

local function creative() return player.gamemode() == "creative" end
local function tell(text) said, said_until = text, client.time() + 2500 end
local function hold(text, stack, cell) held, held_stack, from = text, stack, cell end

local function place(i)            -- where the cell i of the screen is
  local x = 8 + (i - 1) % 9 * 18
  if i <= CELLS then return x, 18 + (i - 1) // 9 * 18 end
  if i <= CELLS + 27 then return x, 140 + (i - CELLS - 1) // 9 * 18 end
  return x, 198
end
local function hit(mx, my)
  mx, my = mx - left, my - up
  for i = 1, CELLS + 36 do
    local x, y = place(i)
    if mx >= x - 1 and mx < x + 17 and my >= y - 1 and my < y + 17 then return i end
  end
end
local function slot(i)             -- the inventory slot 1 to 36 under a cell of the screen
  if i > CELLS + 27 then return i - CELLS - 27 end
  if i > CELLS then return i - CELLS + 9 end
end
local function saved(i)            -- the number of the saved cell under a cell of the screen
  if i > CELLS then return end
  if found then return found[top * 9 + i] end
  return top * 9 + i
end

local function most() return math.max(0, (found and (#found + 8) // 9 or store.rows() + 1) - LINES) end
local function scroll(to) top = math.max(0, math.min(most(), to)) end
local function show(cell)          -- makes a cell visible and lights it up
  if found then for i, one in ipairs(found) do if one == cell then cell = i break end end end
  local line = (cell - 1) // 9
  if line < top then scroll(line) elseif line >= top + LINES then scroll(line - LINES + 1) end
  glow, glow_until = cell, client.time() + 800
end
local function filter()
  found = nil
  if query:find("%S") then
    local words, all = query:lower(), {}
    ready = store.search_ready()
    for i = 1, store.rows() * 9 do
      local stack, there = store.stack(i)
      if there and ((stack and stack.name:lower() or "") .. " " .. store.text(i):lower()):find(words, 1, true) then all[#all + 1] = i end
    end
    found = all
  end
  scroll(top)
end

local function keep(stack)         -- saves a copy in the first free cell
  local text = stack and item.save(stack)
  if not text then return end
  local cell = store.find(text)
  if not cell then
    cell = store.free_cell()
    if not cell then return tell(tr("There is no more room", "더 넣을 자리가 없습니다")) end
    store.begin()
    store.put(cell, text)
  end
  if found then filter() end
  show(cell)
  sound.play("minecraft:item.bundle.insert", {volume = 0.5})
end
local function keep_row(first)     -- first: the inventory slot the row begins with
  local texts, any = {}, false
  for k = 0, 8 do texts[k] = item.save(player.item(first + k)) or "" any = any or texts[k] ~= "" end
  local n = any and store.free_row()
  if not n then return end
  store.begin()
  for k = 0, 8 do if texts[k] ~= "" then store.put((n - 1) * 9 + 1 + k, texts[k]) end end
  if found then query = "" filter() end
  show((n - 1) * 9 + 1)
  sound.play("minecraft:item.bundle.insert", {volume = 0.5})
end
local function can_take()
  if creative() then return true end
  tell(tr("Only in creative mode", "꺼내기는 크리에이티브에서 됩니다"))
end
local function take(cell, to)      -- to: an inventory slot, or nil for the first empty one
  local stack, there = store.stack(cell)
  if not there or not can_take() then return end
  if not stack then return tell(tr("This server does not know the item", "이 서버에 없는 아이템입니다")) end
  if not to then
    for i = 1, 36 do if not player.item(i) then to = i break end end
    if not to then return tell(tr("The inventory is full", "가방이 가득 찼습니다")) end
  end
  player.set_slot(to, stack)
end

local function click(i, button)
  local cell, to = saved(i), slot(i)
  if button == 2 then return end
  if to then
    local stack = player.item(to)
    if shift and not held then return keep(stack) end
    if from or held and creative() then
      if not can_take() then return hold() end
      player.set_slot(to, held_stack)
      if stack then return hold(item.save(stack), stack) end
      return hold()
    end
    if stack and item.save(stack) ~= held then hold(item.save(stack), stack) else hold() end
    return
  end
  if not cell then return end
  local stack, there = store.stack(cell)
  if not held then
    if not there then return end
    if shift then return take(cell) end
    if stack then return hold(store.text(cell), stack, cell) end
    return tell(tr("This server does not know the item", "이 서버에 없는 아이템입니다"))
  end
  if cell == from then return hold() end
  if there and not from then return tell(tr("Something is already saved here", "이미 저장된 칸입니다")) end
  if not there and not store.free(cell) then return tell(tr("This row could not be read", "읽지 못한 줄입니다")) end
  store.begin()
  local text = store.text(cell)
  store.put(cell, held)
  if from then store.put(from, text) end          -- moved, or both changed places
  if found then filter() end
  show(cell)
  hold()
end

local function margin(mx, my)      -- the small arrows to the left of the rows: 1 to 6 saved, 7 to 9 backpack, 10 hotbar
  if mx < left or mx >= left + 7 then return end
  for line = 1, 10 do
    local _, y = place((line - 1) * 9 + 1)
    if my >= up + y - 1 and my < up + y + 17 then return line end
  end
end
local function press_margin(line)
  if line > LINES then return keep_row(line == 10 and 1 or (line - LINES) * 9 + 1) end
  if found or not can_take() then return end
  for k = 0, 8 do
    local stack, there = store.stack((top + line - 1) * 9 + 1 + k)
    if stack or not there then player.set_slot(k + 1, stack) end
  end
  sound.play("minecraft:item.bundle.remove_one", {volume = 0.5})
end

local function slide(my) scroll(math.floor((my - up - 25) / 92 * most() + 0.5)) end

local function hints(cell)
  if not setting("hints") then return {} end
  local lines = cell and {creative() and tr("Shift+click: to the inventory", "Shift+클릭: 가방으로 꺼내기") or tr("Can be taken out in creative mode", "꺼내기는 크리에이티브에서 됩니다"),
                          tr("Delete: remove, Ctrl+Z: undo", "Delete: 지우기, Ctrl+Z: 되돌리기")} or
                {tr("Shift+click: save a copy", "Shift+클릭: 저장 (아이템은 그대로)")}
  for i, text in ipairs(lines) do lines[i] = {text, 0x606060} end
  return lines
end

local function draw(g, mx, my)
  g:image(CHEST, left, up, 176, 125, 0, 0, 176 / 256, 125 / 256)
  g:image(CHEST, left, up + 125, 176, 97, 0, 125 / 256, 176 / 256, 222 / 256)
end
local function over(g, mx, my)
  at_x, at_y = mx, my
  local now = client.time()
  local title = tr("Saved hotbars", "저장된 단축 바")
  g:text(title, left + 8, up + 6, 0x404040, false)
  local telling = now < said_until
  g:text(telling and said or client.translate("container.inventory"), left + 8, up + 128, telling and 0xa02020 or 0x404040, false)
  if most() > 0 then
    g:fill(left + 171, up + 18, 2, 107, 0x8b8b8b)
    g:fill(left + 171, up + 18 + math.floor(top / most() * 92), 2, 15, 0x404040)
  end
  local line = not held and margin(mx, my)
  for n = 1, 10 do
    local _, y = place((n - 1) * 9 + 1)
    if n > LINES or not found and top + n <= store.rows() then
      local color = n == line and 0xffffff or 0x404040
      if n == line then g:fill(left + 7, up + y - 1, 162, 18, 0x40ffffff) end
      for k = 0, 2 do g:fill(left + 4 - k, up + y + 7 + (n > LINES and k or 2 - k), k * 2 + 1, 1, color) end
    end
  end
  local over = hit(mx, my)
  if over then
    local x, y = place(over)
    g:sprite("container/slot_highlight_back", left + x - 4, up + y - 4, 24, 24)
  end
  for i = 1, CELLS + 36 do
    local x, y = place(i)
    x, y = left + x, up + y
    local cell, stack, there = saved(i), nil, nil
    if cell then stack, there = store.stack(cell) elseif i > CELLS then stack = player.item(slot(i)) end
    if stack then g:item(stack, x, y, true)
    elseif there then g:fill(x, y, 16, 16, 0xff000000) g:fill(x + 8, y, 8, 8, 0xf800f8) g:fill(x, y + 8, 8, 8, 0xf800f8) end
    if cell and cell == from then g:fill(x, y, 16, 16, 0xb08b8b8b) end
    if glow and i <= CELLS and top * 9 + i == glow and now < glow_until then g:fill(x, y, 16, 16, math.max(1, (glow_until - now) * 200 // 800) << 24 | 0xffffff) end
  end
  if held then return g:item(held_stack, mx - 8, my - 8, true) end
  if over then
    local x, y = place(over)
    g:sprite("container/slot_highlight_front", left + x - 4, up + y - 4, 24, 24)
    local cell, stack, there = saved(over), nil, nil
    if cell then stack, there = store.stack(cell) elseif over > CELLS then stack = player.item(slot(over)) end
    if stack or there then
      local lines, inside = tip.about(stack, cell and store.text(cell) or "")
      for _, one in ipairs(hints(cell)) do lines[#lines + 1] = one end
      tip.draw(g, lines, inside, mx, my)
    end
  elseif line then
    tip.draw(g, {{line > LINES and tr("Click: save this whole row", "클릭: 이 줄을 통째로 저장") or tr("Click: take the row to the hotbar", "클릭: 이 줄을 단축 바로 꺼내기"), 0xffffff}}, {}, mx, my)
  end
end

local function open()
  hold()
  shift, control, sliding = false, false, false
  store.forget()
  filter()
  screen.open{
    title = "",
    layout = function(s, w, h)
      left, up = (w - 176) // 2, (h - 222) // 2
      s:field{x = left + 96, y = up + 3, w = 73, h = 13, text = query, max = 50, hint = client.translate("gui.recipebook.search_hint"), on = function(text)
        query = text
        filter()
        scroll(0)
      end}
    end,
    draw = draw, over = over,
    click = function(x, y, button)
      x, y = math.floor(x), math.floor(y)
      if button == 1 and most() > 0 and x >= left + 169 and x < left + 176 and y >= up + 17 and y < up + 125 then sliding = true return slide(y) end
      local line = not held and margin(x, y)
      if line then return press_margin(line) end
      local i = hit(x, y)
      if i then return click(i, button) end
      if x < left or y < up or x >= left + 176 or y >= up + 222 then hold() end
    end,
    release = function() sliding = false end,
    drag = function(_, y) if sliding then slide(math.floor(y)) end end,
    scroll = function(_, _, amount) scroll(top - (amount > 0 and 1 or -1)) end,
    key = function(name, pressed)
      if name:find("shift", 1, true) then shift = pressed return end
      if name:find("control", 1, true) then control = pressed return end
      if not pressed then return end
      if name == "z" and control then
        hold()
        local cell = store.undo()
        if found then filter() end
        if cell then show(cell) end
        return
      end
      local i = hit(at_x, at_y)
      if not i then return end
      local cell, n = saved(i), tonumber(name)
      if name == "delete" and cell and store.text(cell) ~= "" then
        store.begin()
        store.put(cell, "")
        if found then filter() end
        scroll(top)
      elseif n and n >= 1 and cell then
        if store.text(cell) ~= "" then return take(cell, n) end
        local text = item.save(player.item(n))
        if text and store.free(cell) and not found then store.begin() store.put(cell, text) show(cell) end
      end
    end,
    close = function() hold() store.flush(8) end
  }
end

local pressed_button = false       -- the button in the inventory was clicked
local opening                      -- ticks until the inventory behind the button is gone
client.on("key", function(id, pressed)
  if id ~= "open" or not pressed then return end
  if screen.is_open() then
    screen.close()
    opening = 1
  else open() end
end)
client.on("tick", function()
  store.flush(1)
  if not ready and found then filter() end
  if pressed_button then
    pressed_button = false
    if screen.close() then opening = 1 end
  elseif opening then
    opening = opening - 1
    if opening < 0 then opening = nil if not screen.is_open() then open() end end
  end
end)
client.on("stop", function() store.flush(16) end)

-- The button. It is drawn here because the inventory moves aside for the recipe book and a widget would stay behind
local function button(info, mx, my)
  local x, y = info.x + info.w + 2, info.y + 2
  if info.name == "inventory" then
    x, y = screen.position(10)     -- the first slot of the backpack
    if not x then return end
    x, y = x + 118, y - 23
  end
  return x, y, mx >= x and mx < x + 20 and my >= y and my < y + 18
end
local function shows(info) return setting("button") and (info.name == "inventory" or info.name == "creative") end
client.on("screen", function(info, s)
  if not shows(info) then return end
  s:draw(function(g, mx, my)
    local x, y, over = button(info, mx, my)
    if not x then return end
    g:sprite(over and "widget/button_highlighted" or "widget/button", x, y, 20, 18)
    g:item("minecraft:ender_chest", x + 2, y + 1)
    if over then tip.draw(g, {{tr("Saved hotbars", "저장된 단축 바"), 0xffffff}}, {}, mx, my) end
  end)
end)
client.on("screen_click", function(mx, my, which, down, info)
  if which ~= 1 or not down or not shows(info) then return end
  local _, _, over = button(info, mx, my)
  if not over then return end
  sound.play("minecraft:ui.button.click")
  pressed_button = true
  return false
end)
