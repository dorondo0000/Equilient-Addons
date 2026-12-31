-- The keyboard: rows of {key, width in units, short label}. A number alone is a gap.
local function row(y, list) list.y = y return list end
local function letters(s)
  local out = {}
  for c in s:gmatch(".") do out[#out + 1] = {c, 1} end
  return table.unpack(out)
end

local rows = {
  row(0, {{"escape", 1, "Esc"}, 1, {"f1", 1}, {"f2", 1}, {"f3", 1}, {"f4", 1}, .5, {"f5", 1}, {"f6", 1}, {"f7", 1}, {"f8", 1}, .5,
    {"f9", 1}, {"f10", 1}, {"f11", 1}, {"f12", 1}, .25, {"print.screen", 1, "PrtSc"}, {"scroll.lock", 1, "ScrLk"}, {"pause", 1, "Pause"}}),
  row(1.25, {{"grave.accent", 1}, {"1", 1}, {"2", 1}, {"3", 1}, {"4", 1}, {"5", 1}, {"6", 1}, {"7", 1}, {"8", 1}, {"9", 1}, {"0", 1}, {"minus", 1}, {"equal", 1},
    {"backspace", 2, "Backspace"}, .25, {"insert", 1, "Ins"}, {"home", 1, "Home"}, {"page.up", 1, "PgUp"}, .25,
    {"num.lock", 1, "Num"}, {"keypad.divide", 1, "/"}, {"keypad.multiply", 1, "*"}, {"keypad.subtract", 1, "-"}}),
  row(2.25, {{"tab", 1.5, "Tab"}, {"q", 1}, {"w", 1}, {"e", 1}, {"r", 1}, {"t", 1}, {"y", 1}, {"u", 1}, {"i", 1}, {"o", 1}, {"p", 1}, {"left.bracket", 1}, {"right.bracket", 1},
    {"backslash", 1.5}, .25, {"delete", 1, "Del"}, {"end", 1, "End"}, {"page.down", 1, "PgDn"}, .25,
    {"keypad.7", 1, "7"}, {"keypad.8", 1, "8"}, {"keypad.9", 1, "9"}, {"keypad.add", 1, "+", 2}}),
  row(3.25, {{"caps.lock", 1.75, "Caps"}, {"a", 1}, {"s", 1}, {"d", 1}, {"f", 1}, {"g", 1}, {"h", 1}, {"j", 1}, {"k", 1}, {"l", 1}, {"semicolon", 1}, {"apostrophe", 1},
    {"enter", 2.25, "Enter"}, 3.5, {"keypad.4", 1, "4"}, {"keypad.5", 1, "5"}, {"keypad.6", 1, "6"}}),
  row(4.25, {{"left.shift", 2.25, "Shift"}, {"z", 1}, {"x", 1}, {"c", 1}, {"v", 1}, {"b", 1}, {"n", 1}, {"m", 1}, {"comma", 1}, {"period", 1}, {"slash", 1},
    {"right.shift", 2.75, "Shift"}, 1.25, {"up", 1, "↑"}, 1.25, {"keypad.1", 1, "1"}, {"keypad.2", 1, "2"}, {"keypad.3", 1, "3"}, {"keypad.enter", 1, "Ent", 2}}),
  row(5.25, {{"left.control", 1.25, "Ctrl"}, {"left.win", 1.25, "Win"}, {"left.alt", 1.25, "Alt"}, {"space", 6.25, "Space"}, {"right.alt", 1.25, "Alt"}, {"right.win", 1.25, "Win"},
    {"menu", 1.25, "Menu"}, {"right.control", 1.25, "Ctrl"}, .25, {"left", 1, "←"}, {"down", 1, "↓"}, {"right", 1, "→"}, .25, {"keypad.0", 2, "0"}, {"keypad.decimal", 1, "."}}),
}

local caps = {}
for _, r in ipairs(rows) do
  local x = 0
  for _, key in ipairs(r) do
    if type(key) == "number" then x = x + key
    else
      caps[#caps + 1] = {id = "key.keyboard." .. key[1], x = x, y = r.y, w = key[2], h = key[4] or 1, label = key[3]}
      x = x + key[2]
    end
  end
end
for i, id in ipairs{"left", "middle", "right", "4", "5"} do
  caps[#caps + 1] = {id = "key.mouse." .. id, x = 4.25 + (i - 1) * 2.8, y = 6.75, w = 2.8, h = 1, mouse = true}
end
return {caps = caps, w = 22.5, h = 7.75}
