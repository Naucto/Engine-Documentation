-- Click the screen, then X or Space plays sound effect 0.
local glow = 0

function _init()
  print("click the screen, then press X")
end

function _update()
  if input.pressed("a") then
    sound.play_sfx(0)
    glow = 16
    print("sound effect 0")
  end
  glow = math.max(0, glow - 1)
end

function _draw()
  gfx.clear(9)
  gfx.fill_circle(160, 84, 24 + glow, glow > 0 and 6 or 8)
  gfx.print("PRESS X", 146, 140)
end
