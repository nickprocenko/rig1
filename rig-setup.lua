-- rig-setup.lua
-- Run once via: Actions > Show action list > Load ReaScript (from file)
-- Creates the standard live performance project layout for this rig.
--
-- Instrument channels:
--   CH1  = Juno DS
--   CH2  = Novation Xio
--   CH10 = Volca Beats (drums)
--
-- MIDI input source: "loopMIDI Port" (MIDI Dash output).
-- Each track monitors its channel so you hear the instrument while stopped.
-- Re-running the script is safe; it will not duplicate existing tracks that
-- already match the expected names.

local RIG_TRACKS = {
  { name = "Juno DS",      channel = 1  },
  { name = "Novation Xio", channel = 2  },
  { name = "Volca Beats",  channel = 10 },
}

-- Locate the loopMIDI input device index by name fragment.
local function find_midi_input(fragment)
  for i = 0, reaper.GetNumMIDIInputs() - 1 do
    local _, name = reaper.GetMIDIInputName(i, "")
    if name:lower():find(fragment:lower(), 1, true) then
      return i
    end
  end
  return -1
end

-- Return true when a track with this exact name already exists.
local function track_exists(name)
  for i = 0, reaper.CountTracks(0) - 1 do
    local tr = reaper.GetTrack(0, i)
    local _, tname = reaper.GetTrackName(tr)
    if tname == name then return true end
  end
  return false
end

local midi_in_idx = find_midi_input("loopMIDI Port")
if midi_in_idx < 0 then
  reaper.ShowMessageBox(
    "loopMIDI Port not found.\n\nInstall loopMIDI and create a port named "
    .. "'loopMIDI Port', then re-run this script.",
    "Rig Setup", 0)
  return
end

reaper.Undo_BeginBlock()

for _, spec in ipairs(RIG_TRACKS) do
  if not track_exists(spec.name) then
    local idx = reaper.CountTracks(0)
    reaper.InsertTrackAtIndex(idx, true)
    local tr = reaper.GetTrack(0, idx)

    -- Name
    reaper.GetSetMediaTrackInfo_String(tr, "P_NAME", spec.name, true)

    -- MIDI input encoding: Reaper's I_RECINPUT combines device and channel.
    -- Bits 0-4  = MIDI channel (1-16; 0 means "all channels").
    -- Bits 5+   = (device index + 1), shifted left by 5.
    -- Adding 1 to the device index distinguishes "no device" (0) from device 0.
    local rec_input = (midi_in_idx + 1) * 32 + spec.channel
    reaper.SetMediaTrackInfo_Value(tr, "I_RECINPUT", rec_input)
    reaper.SetMediaTrackInfo_Value(tr, "I_RECMODE", 0)       -- record MIDI
    reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 1)        -- arm
    reaper.SetMediaTrackInfo_Value(tr, "I_RECMON", 1)        -- monitor input

    -- Colour tracks for visual grouping
    local colours = { 0x4488FF, 0xFF8844, 0x44CC44 }
    reaper.SetTrackColor(tr, colours[(_ % 3) + 1] or 0xAAAAAA)
  end
end

reaper.Undo_EndBlock("Rig: create instrument tracks", -1)
reaper.UpdateArrange()
reaper.TrackList_AdjustWindows(false)

reaper.ShowMessageBox(
  "Rig tracks created.\n\n"
  .. "Next steps:\n"
  .. "1. Set MIDI clock output on loopMIDI Clock port\n"
  .. "   (Preferences > Audio > MIDI Devices).\n"
  .. "2. Set each track's MIDI output to the corresponding hardware port\n"
  .. "   if you want Reaper to replay recorded clips back to the synths.\n"
  .. "3. Save as your live session template.",
  "Rig Setup Complete", 0)
