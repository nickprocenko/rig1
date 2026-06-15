-- rig-panic.lua
-- Send MIDI All Notes Off (CC 123, val 0) and All Sound Off (CC 120, val 0)
-- on channels 1–16 to every enabled MIDI output device.
-- Run via: Actions > Show action list > Load ReaScript (from file)
-- Bind to a key (e.g. Escape or a pad CC) for instant silence.

local function send_panic(dev)
  for ch = 0, 15 do
    local status_b = 0xB0 + ch  -- Control Change on channel ch+1
    -- All Sound Off (CC 120)
    reaper.SendMIDIMessageToHardware(dev, string.char(status_b, 120, 0))
    -- All Notes Off (CC 123)
    reaper.SendMIDIMessageToHardware(dev, string.char(status_b, 123, 0))
    -- Reset All Controllers (CC 121)
    reaper.SendMIDIMessageToHardware(dev, string.char(status_b, 121, 0))
  end
end

local count = reaper.GetNumMIDIOutputs()
local sent = 0
for i = 0, count - 1 do
  local _, name = reaper.GetMIDIOutputName(i, "")
  if name and name ~= "" then
    send_panic(i)
    sent = sent + 1
  end
end

reaper.ShowConsoleMsg("Rig panic: sent All Notes Off / All Sound Off to "
  .. sent .. " MIDI output(s).\n")
