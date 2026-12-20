-- The level is the first map: lay tiles on it in MAP.
local scroll = 0

function _init()
  print("level: " .. map.width() .. " by " .. map.height() .. " tiles")
end

function _update()
  scroll = (scroll + 1) % (map.width() * 8 - 320)
end

function _draw()
  gfx.clear(11)
  gfx.camera(scroll, 0)
  map.draw(0, 0)
end
