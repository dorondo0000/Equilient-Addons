-- The screenshot key copies the picture and sends it to a Discord webhook. One line in chat follows it.
local jpeg = require("jpeg")
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local MOST = 1000000               -- one request may carry 1 MB
local HOSTS = {["discord.com"] = true, ["discordapp.com"] = true, ["canary.discord.com"] = true, ["ptb.discord.com"] = true}

local waiting = {}                 -- pictures the game is still saving, oldest first
local shrinking = {}               -- pictures that are too large for one request, oldest first

local function webhook()
  local url = setting("webhook"):match("^%s*(%S+)%s*$")
  local host = url and url:match("^https://([%w.]+)/api/webhooks/%d+/[%w_-]+$")
  return host and HOSTS[host] and url
end

local function tell(job)           -- the same line for the whole way
  local failed = job.clip == "failed" or job.why
  if not setting("messages") and not failed then return end
  local parts = {}
  local function add(text, color)
    if parts[1] then parts[#parts + 1] = {text = " / ", color = 0x808080} end
    parts[#parts + 1] = {text = text, color = color}
  end
  if job.clip == "done" then add(tr("Copied to the clipboard", "클립보드 복사 완료"))
  elseif job.clip == "failed" then add(tr("The clipboard is in use by another program", "클립보드 실패: 다른 프로그램이 쓰는 중입니다"), 0xff5555) end
  if job.why then add(tr("Discord: ", "디스코드 실패: ") .. job.why, 0xff5555)
  elseif job.sent then add(tr("Sent to Discord", "디스코드 전송 완료"))
  elseif job.sends then add(tr("Sending to Discord...", "디스코드 전송 중..."), 0xaaaaaa) end
  if not parts[1] then return end
  if not (job.line and job.line:set(parts)) then job.line = chat.show(parts) end
end
local function fail(job, why) job.why = why tell(job) end

local function send(job, data, kind)
  local mark = "Screencopy" .. bytes.hex(crypto.random(16))
  local body = "--" .. mark .. "\r\nContent-Disposition: form-data; name=\"files[0]\"; filename=\"" .. job.name:gsub("%.%w+$", "") .. "." .. kind ..
               "\"\r\nContent-Type: image/" .. (kind == "jpg" and "jpeg" or kind) .. "\r\n\r\n" .. data .. "\r\n--" .. mark .. "--\r\n"
  web.post(job.url, {body = body, type = "multipart/form-data; boundary=" .. mark}, function(reply, reason)
    local status = reply and reply.status
    if status and status >= 200 and status < 300 then job.sent = true return tell(job) end
    if status == 401 or status == 403 or status == 404 then return fail(job, tr("the webhook is gone or wrong", "웹훅이 지워졌거나 주소가 다릅니다")) end
    if status == 413 then return fail(job, tr("the picture is too large", "사진이 너무 큽니다")) end
    if status == 429 then return fail(job, tr("sent too often, try again later", "너무 자주 보냈습니다. 잠시 뒤에 다시 해 주세요")) end
    fail(job, status and "HTTP " .. status or reason or "")
  end)
end

client.on("screenshot", function(shot)
  local copy, sends = setting("copy"), setting("discord")
  local job = {sends = sends}
  if copy then job.clip = shot:copy() and "done" or "failed" end
  if sends then
    job.url = webhook()
    if job.url then
      waiting[#waiting + 1], job.since = job, client.time()
    else
      job.why = tr("set the webhook address in the options first", "설정에 웹훅 주소를 먼저 적어 주세요")
    end
  end
  tell(job)
  if job.clip == "done" and not job.url and not setting("keep") then return false end
end)

client.on("screenshot_saved", function(path)
  local job = table.remove(waiting, 1)
  if not job then return end
  job.name = path:match("[^/]+$")
  local ok, png = pcall(file.read, path)
  if not ok or not png then return fail(job, tr("the file could not be read", "파일을 읽지 못했습니다")) end
  if #png <= MOST then return send(job, png, "png") end
  job.png = png
  shrinking[#shrinking + 1] = job
end)

local function shrink(job)         -- in small steps
  local png, data, why = job.png, nil, nil
  job.png = nil
  for _, quality in ipairs{90, 80, 65, 45} do
    data, why = jpeg(png, quality, function(packed, kind, size) return size <= 16777216 and bytes.decompress(packed, kind, size) or nil end, coroutine.yield)
    if not data or #data <= MOST then break end
  end
  if data and #data <= MOST then return send(job, data, "jpg") end
  fail(job, tr("the picture is too large", "사진이 너무 큽니다"))
end

local function work(ms)
  local job = shrinking[1]
  if not job then return end
  job.work = job.work or coroutine.create(shrink)
  local stop = client.time(true) + ms
  repeat
    local ok, why = coroutine.resume(job.work, job)
    if not ok then print(why) fail(job, tr("the picture could not be made smaller", "사진을 줄이지 못했습니다")) end
    if coroutine.status(job.work) == "dead" then table.remove(shrinking, 1) return end
  until client.time(true) >= stop
end
client.on("draw_hud", function(g)  -- a little in every frame, so that none of them takes long
  if not shrinking[1] then return end
  g:smooth()
  work(2)
end)
client.on("tick", function()
  while waiting[1] and client.time() - waiting[1].since > 15000 do fail(table.remove(waiting, 1), tr("the file could not be saved", "파일을 저장하지 못했습니다")) end
  work(4)
end)
