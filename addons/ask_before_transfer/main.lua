-- Asks before a transfer. On that screen: wait for a free place, or open the other server in a session of its own.
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end

client.on("transfer", function() return {ask = true} end)

local target, auto, since          -- the question on the screen, and since when there has been room
client.on("screen", function(info, s)
  if info.name ~= "transfer" then return end
  if transfer.target() ~= target then target, auto, since = transfer.target(), setting("auto"), nil end
  local first = s:find("gui.toMenu"):get()
  local w, top = first.x - 16, first.y - 48      -- the room to the left of the game's buttons
  if w >= 60 then
    s:toggle{x = 4, y = top, w = w, text = w < 90 and tr("Auto", "자동") or tr("Wait for room", "자동 이동"), value = auto, on = function(on) auto, since = on, nil end,
             tooltip = tr("Goes by itself when there is room. The options of this add-on say how much.", "자리가 나면 저절로 옮깁니다. 몇 명일 때 옮길지는 이 애드온의 설정에서 정합니다.")}
    s:button{x = 4, y = top + 24, w = w, text = w < 90 and tr("Session", "새 탭") or tr("New session", "새 탭으로"), on = function() sessions.open(target) end,
             tooltip = tr("Joins the other server in a session of its own. You stay on this one, and this question waits here.", "옮겨 갈 서버를 새 탭으로 엽니다. 지금 서버에 그대로 남고, 이 질문도 여기서 기다립니다.")}
  end
  s:draw(function(g)
    if not auto then return end
    local there = transfer.status()
    local text = tr("Asking the server...", "서버 확인 중...")
    if there and not there.online then text, since = tr("No answer", "응답 없음"), nil
    elseif there and not there.players then text, since = tr("Players: unknown", "인원을 알려 주지 않음"), nil
    elseif there then
      text = tr("Players: ", "인원: ") .. there.players .. (there.max and "/" .. there.max or "")
      local most = setting("most")
      if there.players <= (most > 0 and most or math.huge) and there.players < (there.max or math.huge) then
        since = since or client.time()
        if client.time() - since >= setting("calm") * 1000 then transfer.go(setting("quiet") and {quiet = true} or {}) end
      else since = nil end
    end
    g:text(text, 6, top - 12, since and 0x55ff55 or 0xaaaaaa)
  end)
end)
client.on("screen_closed", function(info) if info.name == "transfer" then target = nil end end)
