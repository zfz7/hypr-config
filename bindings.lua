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

local function forward_key(mods, key)
  return function()
    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "down" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = key, state = "up" }))
    end, { timeout = 50, type = "oneshot" })
  end
end

o.rebind("SUPER + R", "Send Ctrl+R", forward_key("CTRL", "R"))
o.rebind("SUPER + SHIFT + R", "Send Ctrl+Shift+R", forward_key("CTRL SHIFT", "R"))
o.rebind("SUPER + S", "Save (Ctrl+S)", forward_key("CTRL", "S"))
o.rebind("SUPER + F", "Find (Ctrl+F)", forward_key("CTRL", "F"))
o.rebind("SUPER + SHIFT + Z", "Redo (Ctrl+Shift+Z)", forward_key("CTRL SHIFT", "Z"))

hl.unbind("SUPER + L")

o.rebind("SUPER + bracketleft", "Send Ctrl+[", forward_key("CTRL", "bracketleft"))
o.rebind("SUPER + bracketright", "Send Ctrl+]", forward_key("CTRL", "bracketright"))

o.rebind("SUPER + LEFT", "Start of line (Home)", forward_key("", "Home"))
o.rebind("SUPER + RIGHT", "End of line (End)", forward_key("", "End"))
o.rebind("SUPER + SHIFT + LEFT", "Select to start of line", forward_key("SHIFT", "Home"))
o.rebind("SUPER + SHIFT + RIGHT", "Select to end of line", forward_key("SHIFT", "End"))

-- Keep Super+arrows for text navigation.
o.rebind("SUPER + comma", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.rebind("SUPER + period", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.rebind("SUPER + SHIFT + comma", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.rebind("SUPER + SHIFT + period", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
