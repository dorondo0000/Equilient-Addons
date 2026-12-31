-- Completes NBT in commands. A port of NBT Autocomplete by mt1006 (https://github.com/mt1006/mc-nbtac-mod)
-- NBT Autocomplete: Copyright (C) 2023-2026, Damian Mazur ("mt1006") and Contributors. LGPL-3.0-only, see LICENSE. Rewritten in Lua in January 2027 by dorondo0000
local ask = require "ask"
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end

local words = {
  string = "글자", boolean = "참/거짓 (true, false)", byte = "정수 (byte)", short = "정수 (short)", int = "정수 (int)", long = "정수 (long)", float = "소수 (float)", double = "소수 (double)",
  compound = "묶음 {...}", list = "목록 [...]", byte_array = "숫자 목록 [B;...]", int_array = "숫자 목록 [I;...]", long_array = "숫자 목록 [L;...]", ["text component"] = "글 구성요소",
  ["list of text components"] = "글 구성요소의 목록", text = "글자", random = "아무 값", remove = "구성요소 빼기", without = "이 구성요소가 없는 것", selector = "선택자", key = "키", color = "색",
}
local function explain(one)
  local hint, more = one.hint, nil
  if type(hint) == "table" then return {hint} end
  hint = ko and words[hint] or hint
  if one.priority >= 100 then more = tr("fits here", "여기에 맞는 것") elseif one.priority < 0 then more = tr("does nothing here", "여기서는 효과 없음") end
  if more then hint = hint == "" and more or hint .. " · " .. more end
  return hint ~= "" and {{text = hint, color = one.priority < 0 and 0x808080 or 0xffffff}} or nil
end

client.on("suggest", function(text)
  local from, list = ask(text, {others = setting("others"), short = setting("short"), quotes = setting("quotes")})
  if not from then return nil end
  local items = {}
  for i = 1, math.min(#list, 100) do
    items[i] = {text = list[i].text, tooltip = setting("hints") and explain(list[i]) or nil}
  end
  return {from = from, items = items}
end)
