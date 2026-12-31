-- FPS and coordinates in a corner of the screen.
local ko = client.language() == "ko_kr"
local COLORS = {0xffffff, 0xa0a0a0, 0xffff55, 0x55ff55, 0x55ffff}
local FACING = ko and {"남쪽 (+Z)", "서쪽 (-X)", "북쪽 (-Z)", "동쪽 (+X)"} or {"south (+Z)", "west (-X)", "north (-Z)", "east (+X)"}
local LOWS = ko and " (평균 %d / 하위 1%% %d / 하위 0.1%% %d)" or " (avg. %d / 1%% low %d / 0.1%% low %d)"
local shown = save.get().shown ~= false

-- ---- average and lows of the last five seconds ----
-- Ten slices of half a second. A slice counts its frames by length: {frames, milliseconds} for each step of 0.02 ms.
local slices, slice, last = {}, nil, nil
local rate

local function per_second(frames, ms) return ms > 0 and math.floor(frames * 1000 / ms + 0.5) or 0 end

local function sum_up()
  local steps, frames, ms = {}, 0, 0
  for _, s in ipairs(slices) do
    frames, ms = frames + s.frames, ms + s.ms
    for step, count in pairs(s.steps) do
      local all = steps[step] or {step = step, frames = 0, ms = 0}
      steps[step] = all
      all.frames, all.ms = all.frames + count[1], all.ms + count[2]
    end
  end
  local slowest = {}
  for _, all in pairs(steps) do slowest[#slowest + 1] = all end
  table.sort(slowest, function(a, b) return a.step > b.step end)
  local function low(part)
    local wanted = math.max(1, math.ceil(frames * part))
    local left, time = wanted, 0
    for _, all in ipairs(slowest) do
      local n = math.min(left, all.frames)
      left, time = left - n, time + all.ms / all.frames * n
      if left == 0 then break end
    end
    return per_second(wanted, time)
  end
  rate = {fps = per_second(slice.frames, slice.ms), average = per_second(frames, ms), low1 = low(0.01), low01 = low(0.001)}
end

client.on("draw_world", function(w)
  if not shown or not setting("fps") or not setting("lows") then last, rate = nil, nil return end
  w:smooth()                       -- once per frame; nothing is drawn
  local now = client.time(true)
  local ms = last and now - last
  last = now
  if not ms or ms <= 0 or ms > 5000 then return end
  if not slice or now - slice.from >= 500 then
    if slice and slice.frames > 0 then sum_up() end
    slice = {from = now, frames = 0, ms = 0, steps = {}}
    slices[#slices + 1] = slice
    if #slices > 10 then table.remove(slices, 1) end
  end
  local step = ms // 0.02
  local count = slice.steps[step] or {0, 0}
  slice.steps[step] = count
  count[1], count[2] = count[1] + 1, count[2] + ms
  slice.frames, slice.ms = slice.frames + 1, slice.ms + ms
end)

client.on("join", function() slices, slice, last, rate = {}, nil, nil, nil end)

-- ---- the text ----
client.on("draw_hud", function(g)
  local x, y, z = player.pos()
  if not shown or not x or (hud.is_debug_open() and not setting("in_f3")) then return end
  local lines = {}
  if setting("fps") then
    lines[1] = (rate and rate.fps or client.fps()) .. " FPS" .. (rate and LOWS:format(rate.average, rate.low1, rate.low01) or "")
  end
  if not server.reduced_debug() then        -- the server hides coordinates in F3, so they stay hidden here
    if setting("coords") then
      local n = "%." .. setting("decimals") .. "f"
      lines[#lines + 1] = ("X: " .. n .. ", Y: " .. n .. ", Z: " .. n):format(x, y, z)
    end
    if setting("facing") then lines[#lines + 1] = FACING[math.floor((player.rotation() + 45) / 90) % 4 + 1] end
  end
  local w, h = g:size()
  local corner, dx, dy = setting("corner"), setting("margin_x"), setting("margin_y")
  local top = corner <= 2 and dy or h - dy - #lines * 11 + 2
  for i, line in ipairs(lines) do
    g:text(line, corner % 2 == 1 and dx or w - dx - g:width(line), top + (i - 1) * 11, COLORS[setting("color")], setting("shadow"))
  end
end)

client.on("key", function(id, pressed)
  if id ~= "toggle" or not pressed then return end
  shown = not shown
  save.set{shown = shown}
end)
