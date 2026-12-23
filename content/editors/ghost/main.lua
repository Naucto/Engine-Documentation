-- The ghost is sprites 1, 2, 17 and 18: draw on it in ART.
local x = 0

function _init()
  print("ghost: sprites 1, 2, 17 and 18")
end

function _update()
  x = (x + 1) % 352
end

function _draw()
  gfx.clear(15)
  local y = 82 + math.sin(x / 12) * 6
  gfx.draw_sprite(1, x - 16, y, 2, 2)
end
