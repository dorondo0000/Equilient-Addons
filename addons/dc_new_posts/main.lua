-- New posts of one gallery of DCinside in chat.
local page = require("page")
local ko = client.language() == "ko_kr"
local function tr(en, kr) return ko and kr or en end
local ROOT = "https://gall.dcinside.com/"
local KINDS = {"mgallery/", "", "mini/"}
local RED, GRAY = 0xff5555, 0xaaaaaa

local chosen                       -- the text of the setting that the rest belongs to
local id, kind, tries              -- the gallery; tries: which kind is being tried
local newest, due, failures, busy, stopped
local known = {}                   -- by account: {few = , at = }

local carriers = {}                -- "118.235-KT" a line, for those who keep such a list
for line in (file.read("isp.txt") or ""):gmatch("[^\r\n]+") do
  local ip, name = line:match("^(%d+%.%d+)%-(.+)$")
  if ip then carriers[ip] = name end
end

local function note(text) chat.show{{text = tr("[DC] ", "[디시] "), color = 0xffff55}, {text = text, color = GRAY}} end

local function parts(post, few)
  local url, hover = ROOT .. kind .. "board/view/?id=" .. id .. "&no=" .. post.id, tr("Open the post", "게시물 보기")
  local out = {{text = tr("[New] ", "[새글] "), color = 0xffff55}}
  local function add(text, color) out[#out + 1] = {text = text, color = color, url = url, hover = hover} end
  if post.subject ~= "" then out[2] = {text = "[" .. post.subject .. "] ", color = 0x55ffff} end
  add(post.title .. " ", 0xffffff)
  add("[" .. post.writer .. "]", 0xffffff)
  if setting("ip") and post.ip then
    local carrier = carriers[post.ip]
    add(" (" .. post.ip .. ")" .. (carrier and "-" .. carrier or ""), carrier and RED or GRAY)
  end
  if post.uid and (setting("uid") or few) then add(" [" .. post.uid .. "]", few and RED or GRAY) end
  return out
end

local function look(post, line)    -- how much the writer has written, at most twice an hour each
  local least, now = setting("few"), client.time()
  if least == 0 or not post.uid then return end
  local one = known[post.uid]
  if one and now - one.at < 1800000 then
    if one.few then line:set(parts(post, true)) end
    return
  end
  web.get("https://gallog.dcinside.com/" .. post.uid, function(reply)
    if not reply or reply.status ~= 200 then return end
    known[post.uid] = {at = now, few = (page.activity(reply.body) or 0) < least}
    if known[post.uid].few then line:set(parts(post, true)) end
  end)
end

local function show(posts)
  local place = setting("place")
  local from = math.max(1, #posts - 9)
  if from > 1 and place == 1 then note(tr("%d more new posts", "그 밖의 새 글 %d개"):format(from - 1)) end
  for i = from, #posts do
    local post = posts[i]
    if place == 1 then
      local line = chat.show(parts(post))
      if line and #posts - i < 3 then look(post, line) end       -- four requests at a time are allowed
    elseif place == 2 then hud.actionbar(parts(post))
    else hud.toast{title = {{text = post.title, color = 0xffff55}}, text = post.writer, icon = "minecraft:writable_book", time = 6} end
  end
  if setting("ding") then sound.play("minecraft:entity.arrow.hit_player", {volume = 0.6}) end
end

local function answered(reply, reason)
  busy = false
  if reason == "host not allowed" then
    stopped = true
    return note(tr("Stopped, because the connection was not allowed.", "웹 연결을 허용하지 않아서 멈췄습니다."))
  end
  local posts = reply and reply.status == 200 and page.posts(reply.body) or {}
  if not posts[1] then
    if reply and tries then        -- only an ID was given: the next kind of gallery
      tries = tries + 1
      kind, due = KINDS[tries], client.time() + 1000
      if kind then return end
      stopped = true
      return note(tr("There is no gallery \"%s\".", "\"%s\" 갤러리를 찾지 못했습니다."):format(id))
    end
    failures = failures + 1
    if failures == 3 then newest = nil end                       -- do not pour out everything after a long break
    due = client.time() + math.max(setting("every"), 5 << math.min(failures, 6)) * 1000
    return
  end
  if tries then
    save.set{id = id, kind = kind}
    tries = nil
  end
  failures = 0
  local new = {}
  for _, post in ipairs(posts) do if newest and post.id > newest then new[#new + 1] = post end end
  if not newest then note(tr("Watching \"%s\" for new posts.", "\"%s\" 갤러리의 새 글을 알려 드립니다."):format(id)) end
  newest = math.max(newest or 0, posts[#posts].id)
  if new[1] then show(new) end
end

client.on("tick", function()
  local text = setting("gallery")
  if text ~= chosen then
    chosen, newest, due, failures, busy, stopped, tries = text, nil, client.time(), 0, false, false, nil
    id, kind = page.gallery(text)
    if not id then
      stopped = true
      if text:find("%S") then note(tr("This is not the address of a gallery.", "갤러리 주소가 아닙니다.")) end
    elseif not kind then
      local before = save.get()
      if before.id == id then kind = before.kind else tries, kind = 1, KINDS[1] end
    end
  end
  if stopped or busy or client.time() < due then return end
  busy, due = true, client.time() + setting("every") * 1000
  local asked = chosen
  web.get(ROOT .. kind .. "board/lists/?id=" .. id, function(reply, reason) if asked == chosen then answered(reply, reason) end end)
end)
