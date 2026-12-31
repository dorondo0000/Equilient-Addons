-- Reads the pages of DCinside.
local M = {}
local NAMES = {amp = "&", lt = "<", gt = ">", quot = "\"", apos = "'", nbsp = " "}

local function letter(entity)
  if NAMES[entity] then return NAMES[entity] end
  local n = tonumber(entity:match("^#(%d+)$")) or tonumber(entity:match("^#[xX](%x+)$") or "", 16)
  if n and n >= 32 and n < 0x110000 and (n < 0xd800 or n > 0xdfff) then return utf8.char(n) end
end
local function plain(html, most)   -- without tags, colour codes and line breaks
  local s = html:gsub("<[^>]*>", ""):gsub("&(#?%w+);", letter):gsub("\xc2\xa7", ""):gsub("[%c%s]+", " "):match("^%s*(.-)%s*$")
  local n = utf8.len(s)
  if not n then return "" end
  return n > most and s:sub(1, utf8.offset(s, most + 1) - 1) .. "..." or s
end

-- "https://gall.dcinside.com/mgallery/board/lists/?id=abc" or "abc" -> id, kind (nil when it does not say)
function M.gallery(text)
  text = text:match("^%s*(.-)%s*$")
  if text:match("^[%w_-]+$") then return text end
  if not text:find("dcinside%.com/") then return end
  local id = text:match("[?&]id=([%w_-]+)") or text:match("//m%.dcinside%.com/%a+/([%w_-]+)")
  local kind = text:find("/mgallery/", 1, true) and "mgallery/" or text:find("/mini/", 1, true) and "mini/" or text:find("//gall%.dcinside%.com/board/") and "" or nil
  return id, kind
end

-- The posts of a list, without repeats
function M.posts(html)
  local out, seen, at = {}, {}, 1
  while true do
    local mark = html:find("us-post", at, true)
    local stop = mark and html:find("</tr>", mark, true)
    if not stop then break end
    local row = html:sub(mark, stop - 1)
    at = stop
    local id = math.tointeger(tonumber(row:match("^[^>]*data%-no=\"(%d+)\"")))
    local cell = row:find("<td class=\"gall_tit", 1, true)
    local title = cell and row:match("<a [^>]*>(.-)</a>", cell)
    local by = row:find("<td class=\"gall_writer", 1, true)
    if id and id < 1 << 53 and title and by and not seen[id] then
      seen[id] = true
      local writer, about = row:match("^[^>]*", by), row:find("<td class=\"gall_subject", 1, true)
      out[#out + 1] = {id = id, title = plain(title, 120), writer = plain(writer:match("data%-nick=\"([^\"]*)\"") or "", 40),
                       ip = writer:match("data%-ip=\"(%d+%.%d+)\""), uid = writer:match("data%-uid=\"([%w_-]+)\""),
                       subject = about and plain(row:match("^[^>]*>(.-)</td>", about) or "", 30) or ""}
    end
  end
  table.sort(out, function(a, b) return a.id < b.id end)
  return out
end

-- How many posts and comments the page of an account shows together, or nil
function M.activity(html)
  local posts, replies
  for name, n in html:gmatch("<h2 class=\"tit\"[^>]*>%s*([^<]*)<span class=\"num\">%(?([%d,]+)") do
    n = tonumber((n:gsub(",", "")))
    if name:find("게시글", 1, true) or name:find("게시물", 1, true) then posts = n
    elseif name:find("댓글", 1, true) then replies = n end
  end
  return posts and replies and posts + replies
end

return M
