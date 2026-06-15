-- rig-record-arm.lua
-- Toggle record-arm on all MIDI tracks in the project.
-- Bind to a key or toolbar button for quick arm/disarm before recording.
-- Run via: Actions > Show action list > Load ReaScript (from file)

local n = reaper.CountTracks(0)
if n == 0 then return end

-- Decide direction: arm all if any track is currently disarmed, else disarm all.
local any_disarmed = false
for i = 0, n - 1 do
  local tr = reaper.GetTrack(0, i)
  if reaper.GetMediaTrackInfo_Value(tr, "I_RECARM") == 0 then
    any_disarmed = true
    break
  end
end

local new_arm = any_disarmed and 1 or 0

reaper.Undo_BeginBlock()
for i = 0, n - 1 do
  local tr = reaper.GetTrack(0, i)
  reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", new_arm)
end
reaper.Undo_EndBlock("Rig: " .. (new_arm == 1 and "arm" or "disarm") .. " all tracks", -1)
reaper.UpdateArrange()
