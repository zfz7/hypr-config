-- Clipboard history
hl.unbind("SUPER + CTRL + V")
o.bind("SUPER + SHIFT + V", "Cycle clipboard history", function()
  for _, layer in ipairs(hl.get_layers()) do
    if layer.namespace == "omarchy-clipboard" and layer.mapped then
      -- Send one Down press without the held modifiers.
      hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Down", state = "down" }))
      hl.timer(function()
        hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Down", state = "up" }))
      end, { timeout = 50, type = "oneshot" })
      return
    end
  end

  hl.dispatch(hl.dsp.global("omarchy:panel.omarchy.clipboard"))
end)

-- Let the focused app handle Ctrl+W. Super+Q still closes the window.
o.rebind("SUPER + W", "Close active tab (Ctrl+W)", function()
  hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "W", state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "W", state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end)

o.rebind("SUPER + T", "New tab (Ctrl+T)", function()
  hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "T", state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "T", state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end)

o.rebind("SUPER + SHIFT + T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))

hl.unbind("SUPER + SHIFT + F")
hl.unbind("SUPER + SHIFT + O")

hl.unbind("SUPER + BACKSPACE")

o.rebind("SUPER + Z", "Undo (Ctrl+Z)", function()
  hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "Z", state = "down" }))
  hl.timer(function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL", key = "Z", state = "up" }))
  end, { timeout = 50, type = "oneshot" })
end)
