-- A tiny installable demo. It registers a global hotkey that speaks when
-- pressed. Its purpose is to show that a module installed from the manager's
-- Browse tab is usable IMMEDIATELY, with no restart: when this entry runs (live,
-- on the GUI thread, right after install) it registers Ctrl+Alt+J and announces
-- itself, and the hotkey fires straight away.

host.log.info("Hotkey demo loaded (hot-load test).")

local count = 0
host.hotkey.register("Ctrl+Alt+J", function()
  count = count + 1
  host.speech.output(
    "Freshly installed hotkey works, no restart needed. Pressed "
      .. count .. (count == 1 and " time." or " times."),
    { interrupt = true }
  )
  host.log.info("Demo hotkey fired (" .. count .. ").")
end)

host.speech.output("Hotkey demo installed and live. Press control, alt, J.", { interrupt = true })
