-- Change a number: the game starts again with it.
local rings = 6
local width = 12

function _init()
  print("drawing " .. rings .. " rings")
end

function _draw()
  gfx.clear(0)
  for i = rings, 1, -1 do
    gfx.fill_circle(160, 90, i * width, 8 + i % 8)
  end
end
