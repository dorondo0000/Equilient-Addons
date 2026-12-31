-- What is written beside the mouse about an item.
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local GRAY = 0xaaaaaa
local M = {}

local function enchantments(stack, lines, id)
  local all = item.component(stack, id)
  if type(all) ~= "table" then return end
  all = all.levels or all
  local names = {}
  for name in pairs(all) do names[#names + 1] = name end
  table.sort(names)
  for _, name in ipairs(names) do
    local space, path = name:match("^(.-):(.*)$")
    if not space then space, path = "minecraft", name end
    local level = all[name]
    if type(level) == "number" then
      lines[#lines + 1] = {client.translate("enchantment." .. space .. "." .. path) .. (level > 1 and " " .. client.translate("enchantment.level." .. level) or ""), GRAY}
    end
  end
end

function M.about(stack, text)      -- lines {text, colour} and the items inside
  if not stack then return {{text:match("^[^%[ ]+") or "?", 0xff5555}, {tr("This server does not know the item. It stays saved.", "이 서버에 없는 아이템입니다. 저장은 그대로 있습니다."), GRAY}}, {} end
  local lines = {{stack.name, 0xffffff}}
  enchantments(stack, lines, "minecraft:enchantments")
  enchantments(stack, lines, "minecraft:stored_enchantments")
  local lore = item.component(stack, "minecraft:lore")
  if type(lore) == "table" then for i, line in ipairs(lore) do if i <= 12 and type(line) == "string" then lines[#lines + 1] = {line, 0xaa00aa} end end end
  if stack.max_damage and stack.damage > 0 then
    lines[#lines + 1] = {client.translate("item.durability", stack.max_damage - stack.damage, stack.max_damage), 0xffffff}
  end
  local inside = {}
  local box = item.component(stack, "minecraft:container") or item.component(stack, "minecraft:bundle_contents")
  if type(box) == "table" then
    for _, one in ipairs(box.items or box) do
      local thing = type(one) == "table" and (one.id and one or one.item)
      if thing and #inside < 27 then inside[#inside + 1] = thing end
    end
  end
  return lines, inside
end

function M.draw(g, lines, inside, mx, my)
  local wide, high = 0, #lines * 10 + 2
  for _, line in ipairs(lines) do wide = math.max(wide, g:width(line[1])) end
  local top = high
  if inside[1] then
    wide = math.max(wide, math.min(9, #inside) * 18)
    high = high + (#inside + 8) // 9 * 18 + 2
  end
  local w, h = g:size()
  local x, y = mx + 12, my - 12
  if x + wide + 4 > w then x = math.max(4, mx - wide - 12) end
  y = math.max(4, math.min(y, h - high - 4))
  g:fill(x - 3, y - 4, wide + 6, 1, 0xf0100010) g:fill(x - 3, y + high - 1, wide + 6, 1, 0xf0100010)
  g:fill(x - 4, y - 3, wide + 8, high + 2, 0xf0100010)
  g:outline(x - 3, y - 3, wide + 6, high + 2, 0x505000ff)
  for i, line in ipairs(lines) do g:text(line[1], x, y + (i - 1) * 10 + (i > 1 and 2 or 0), line[2]) end
  for i, one in ipairs(inside) do g:item(one, x + (i - 1) % 9 * 18, y + top + (i - 1) // 9 * 18, true) end
end

return M
