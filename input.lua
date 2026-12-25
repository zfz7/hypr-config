hl.config({
  input = {
    -- Faster mouse/trackpad (range is -1.0 to 1.0, default is 0).
    sensitivity = 0.45,

    -- Inverse (natural) scrolling for a regular mouse.
    natural_scroll = true,

    -- Inverse (natural) scrolling for a touchpad.
    touchpad = {
      natural_scroll = true,
      scroll_factor = 0.7,
    },
  },
})

-- Swipe left for the next workspace, right for the previous one.
local function horizontal_swipe(fingers, direction, action)
  hl.gesture({ fingers = fingers, direction = direction, action = "unset" })
  hl.gesture({ fingers = fingers, direction = direction, action = action })
end

for direction, target in pairs({ left = "r+1", right = "r-1" }) do
  horizontal_swipe(3, direction, function()
    hl.dispatch(hl.dsp.focus({ workspace = target }))
  end)
  horizontal_swipe(4, direction, function()
    hl.dispatch(hl.dsp.window.move({ workspace = target }))
  end)
end
