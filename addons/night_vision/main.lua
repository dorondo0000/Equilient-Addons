-- Night vision on a key.
local ko = client.language() == "ko_kr"
local on = setting("remember") and save.get().on or false
local lit

client.on("tick", function()        -- also picks up a change of the brightness setting
  local amount = on and setting("strength") / 100 or 0
  if amount ~= lit then
    camera.light(amount, {time = lit and 0.15 or 0})
    lit = amount
  end
end)
client.on("join", function() lit = nil end)   -- the light ends with every world

client.on("key", function(id, pressed)
  if id ~= "toggle" or not pressed then return end
  on = not on
  save.set{on = on}
  if setting("message") then
    local text = on and (ko and "야간 투시 켜짐" or "Night vision on") or (ko and "야간 투시 꺼짐" or "Night vision off")
    hud.actionbar{{text = text, color = on and 0x55ff55 or 0xff5555}}
  end
end)
