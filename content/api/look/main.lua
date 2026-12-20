-- Click the screen to look around with the mouse; Esc lets it go.
local yaw, pitch = 0, 0

function _update()
  if input.mouse_down() and not input.mouse_captured() then
    input.capture_mouse()
  end
  if input.mouse_captured() then
    local dx, dy = input.get_mouse_delta()
    yaw = (yaw + dx * 0.01) % (2 * math.pi)
    pitch = math.max(-60, math.min(60, pitch - dy))
  end
end

function _draw()
  local horizon = 90 + pitch
  gfx.clear(1)
  gfx.fill_rect(0, horizon, 320, 180 - horizon, 3)
  for i = 0, 7 do
    local angle = (i * math.pi / 4 - yaw + math.pi) % (2 * math.pi) - math.pi
    if math.abs(angle) < 1 then
      gfx.fill_rect(160 + angle * 160 - 6, horizon - 30, 12, 30, 8 + i % 4)
    end
  end
  if not input.mouse_captured() then
    gfx.print("CLICK TO LOOK", 134, 20)
  end
end
