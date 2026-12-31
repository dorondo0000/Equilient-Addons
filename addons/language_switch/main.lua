-- Goes through the chosen languages with a key.
local current = client.language()
local ko = current == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local all, name = client.languages(), {}
for _, one in ipairs(all) do name[one.code] = one.name .. " (" .. one.region .. ")" end

local chosen = {}                  -- codes in the order in which the key goes through them
for _, code in ipairs(save.get().chosen or {current, "en_us"}) do
  if name[code] and chosen[#chosen] ~= code then chosen[#chosen + 1] = code end
end
local function place(code)
  for i, one in ipairs(chosen) do if one == code then return i end end
end

local query = ""
local function pick()
  local list, found
  local function filter()
    found = {}
    local rest = {}
    for _, one in ipairs(all) do
      if (name[one.code] .. " " .. one.code):lower():find(query:lower(), 1, true) then
        local list = place(one.code) and found or rest       -- the chosen ones first
        list[#list + 1] = one.code
      end
    end
    table.sort(found, function(a, b) return place(a) < place(b) end)
    table.move(rest, 1, #rest, #found + 1, found)
  end
  filter()
  local function hint()
    return #chosen < 2 and tr("Choose two or more", "두 개 이상 고르세요") or tr("The key changes them in this order", "키를 누르면 이 순서대로 바뀝니다")
  end
  screen.open{
    title = tr("Languages to switch between", "바꿔 가며 쓸 언어"),
    layout = function(s, w, h)
      local wide = math.min(300, w - 20)
      local x = (w - wide) // 2
      s:field{x = x, y = 24, w = wide, text = query, hint = client.translate("gui.recipebook.search_hint"), max = 60, on = function(text)
        query = text
        filter()
        list:set{count = #found, scroll = 0}
      end}
      list = s:list{x = x, y = 50, w = wide, h = h - 100, row = 16, count = #found,
        draw = function(g, i, rx, ry, rw, _, hovered)
          local code = found[i]
          local at = place(code)
          if hovered then g:fill(rx, ry, rw, 16, 0x30ffffff) end
          g:text(at and tostring(at) or "-", rx + 6, ry + 4, at and 0x55ff55 or 0x606060)
          g:text(name[code], rx + 22, ry + 4, at and 0xffffff or 0xa0a0a0)
        end,
        on = function(i)
          local at = place(found[i])
          if at then table.remove(chosen, at) else chosen[#chosen + 1] = found[i] end
          save.set{chosen = chosen}
        end}
      s:button{x = w // 2 - 75, y = h - 28, w = 150, text = client.translate("gui.done"), on = function() s:close() end}
    end,
    draw = function(g)
      local w, h = g:size()
      g:text(hint(), (w - g:width(hint())) // 2, h - 43, 0xa0a0a0)
    end
  }
end

client.on("key", function(id, pressed)
  if not pressed then return end
  if id == "pick" or #chosen < 2 then return pick() end
  save.set{chosen = chosen}        -- the change starts this script again
  client.language(chosen[(place(client.language()) or 0) % #chosen + 1])
end)
