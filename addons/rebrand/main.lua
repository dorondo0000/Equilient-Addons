-- The client name sent to servers, from the next connection on.
local set
local function apply()
  local kind = setting("kind")
  local name = kind == 2 and "vanilla" or kind == 3 and "fabric" or kind == 4 and setting("own"):match("^%s*(.-)%s*$") or nil
  if name == "" then name = nil end
  if name == set then return end
  set = name
  if not pcall(server.brand, name) then server.brand(nil) end   -- a character the client refuses
end
apply()
client.on("tick", apply)
client.on("leave", apply)
