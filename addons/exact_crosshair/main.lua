-- The crosshair in the exact middle of the window.
-- The game places its 15 x 15 sprite on whole GUI pixels, so it is off by half a GUI pixel when the window has an even number of them.
-- This places it on pixels of the window instead. Where 15 GUI pixels and the window do not share a middle, it is one pixel larger.
hud.replace("crosshair", function(g, x, y)
  local width, height = window.size()
  local w, h = g:size()
  local scale = math.max(1, math.floor(width / w + 0.5))
  local across, down = 15 * scale, 15 * scale
  across, down = across + (width - across) % 2, down + (height - down) % 2
  g:move(x - (w - 15) // 2, y - (h - 15) // 2)   -- where other add-ons moved it
  g:scale(1 / scale)
  g:move((width - across) // 2, (height - down) // 2)
  g:scale(across / 15, down / 15)
  g:invert(true)
  g:sprite("hud/crosshair", 0, 0, 15, 15)
end)
