-- Times as texts.
local ko = client.language() == "ko_kr"
local M = {}

function M.now()                   -- {date, hours, minutes, seconds}, and seconds since 1970
  local date, h, m, s = client.date():match("^(%S+) (%d+):(%d+):(%d+)")
  return {date, tonumber(h), m, s, unix = math.floor(client.now())}
end

function M.clock(at)
  local hour, tail = at[2], ""
  local rest = ":" .. at[3] .. (setting("seconds") and ":" .. at[4] or "")
  if setting("clock") == 1 then return ("%02d"):format(hour) .. rest end
  local noon = hour >= 12
  hour = (hour + 11) % 12 + 1
  if ko then return (noon and "오후 " or "오전 ") .. hour .. rest end
  return hour .. rest .. (noon and " PM" or " AM")
end

function M.full(at) return at[1] .. " " .. ("%02d"):format(at[2]) .. ":" .. at[3] .. ":" .. at[4] end

return M
