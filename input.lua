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
