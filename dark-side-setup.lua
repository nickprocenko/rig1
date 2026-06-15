-- dark-side-setup.lua
-- Run once: Actions > Show action list > Load ReaScript (from file)
-- Creates the Dark Side of the Moon live performance project layout.
--
-- MIDI channel assignments:
--   CH1  = AL-Upper    right hand zone (keyboard split ≥ C4 / note 60)
--   CH2  = AL-Lower    left hand zone (keyboard split < C4)
--   CH3  = AL-Bass     Taurus bass synth (driven by FCB foot pedals 1/6/2/7)
--   CH4  = AL-Extra    spare Analog Lab instance (manually activated)
--   CH5  = Sampler     one-shot samples: heartbeat, clocks, cash register (files TBD)
--
-- Signal flow (no MIDI Dash needed):
--   FCB1010 ──┐
--             ├─► "MIDI Router" track (JSFX: dsotm_router.jsfx)
--   Juno DS ──┘         │
--                 loopMIDI Port (background service)
--                         │
--              AL-Upper/Lower/Bass/Extra/Sampler tracks (CH1-5)
--
-- Re-running this script is safe; existing tracks are not duplicated.

local DSOTM_TRACKS = {
  { name = "AL-Upper",  channel = 1, color = 0x2255CC },
  { name = "AL-Lower",  channel = 2, color = 0x9933BB },
  { name = "AL-Bass",   channel = 3, color = 0x336600 },
  { name = "AL-Extra",  channel = 4, color = 0x884488 },
  { name = "Sampler",   channel = 5, color = 0xDD6611 },
}

local DSOTM_MARKERS = {
  { name = "01 Speak to Me / Breathe",      pos =    0 },
  { name = "02 On the Run",                  pos =  237 },
  { name = "03 Time",                        pos =  447 },
  { name = "03b Breathe (Reprise)",          pos =  704 },
  { name = "04 The Great Gig in the Sky",   pos =  871 },
  { name = "05 Money",                       pos = 1155 },
  { name = "06 Us and Them",                 pos = 1537 },
  { name = "07 Any Colour You Like",         pos = 2006 },
  { name = "08 Brain Damage",                pos = 2212 },
  { name = "09 Eclipse",                     pos = 2438 },
}

local MARKER_COLOR = 0xFFDD44

local function find_midi_input(fragment)
  for i = 0, reaper.GetNumMIDIInputs() - 1 do
    local _, name = reaper.GetMIDIInputName(i, "")
    if name:lower():find(fragment:lower(), 1, true) then
      return i
    end
  end
  return -1
end

local function find_midi_output(fragment)
  for i = 0, reaper.GetNumMIDIOutputs() - 1 do
    local _, name = reaper.GetMIDIOutputName(i, "")
    if name:lower():find(fragment:lower(), 1, true) then
      return i
    end
  end
  return -1
end

local function track_exists(name)
  for i = 0, reaper.CountTracks(0) - 1 do
    local tr = reaper.GetTrack(0, i)
    local _, tname = reaper.GetTrackName(tr)
    if tname == name then return true end
  end
  return false
end

local function marker_exists_at(pos)
  local i = 0
  while true do
    local retval, _, mpos = reaper.EnumProjectMarkers(i)
    if retval == 0 then break end
    if math.abs(mpos - pos) < 0.5 then return true end
    i = i + 1
  end
  return false
end

-- Install dsotm_router.jsfx into REAPER's Effects folder so TrackFX_AddByName finds it.
local function install_jsfx()
  local _, script_path = reaper.get_action_context()
  local script_dir = script_path:match("(.*[\\/])")
  local src = script_dir .. "dsotm_router.jsfx"
  local dst_dir = reaper.GetResourcePath() .. "/Effects/DSOTM/"
  local dst = dst_dir .. "dsotm_router.jsfx"

  reaper.RecursiveCreateDirectory(dst_dir, 0)

  local f_in = io.open(src, "r")
  if not f_in then
    reaper.ShowMessageBox(
      "Could not read:\n" .. src
      .. "\n\nMake sure dsotm_router.jsfx is in the same folder as this script.",
      "DSOTM Setup", 0)
    return false
  end
  local content = f_in:read("*all")
  f_in:close()

  local f_out = io.open(dst, "w")
  if not f_out then
    reaper.ShowMessageBox("Could not write:\n" .. dst, "DSOTM Setup", 0)
    return false
  end
  f_out:write(content)
  f_out:close()
  return true
end

-- ── Pre-flight checks ────────────────────────────────────────────────────

local midi_in_idx = find_midi_input("loopMIDI Port")
if midi_in_idx < 0 then
  reaper.ShowMessageBox(
    "loopMIDI Port not found.\n\nInstall loopMIDI and create a port named "
    .. "'loopMIDI Port', then re-run this script.",
    "DSOTM Setup", 0)
  return
end

if not install_jsfx() then return end

-- ── Build project ────────────────────────────────────────────────────────

reaper.Undo_BeginBlock()

-- MIDI Router track (receives all MIDI, runs JSFX, outputs to loopMIDI Port)
if not track_exists("MIDI Router") then
  reaper.InsertTrackAtIndex(0, true)
  local router = reaper.GetTrack(0, 0)

  reaper.GetSetMediaTrackInfo_String(router, "P_NAME", "MIDI Router", true)

  -- 0x8000 = all MIDI inputs, all channels
  reaper.SetMediaTrackInfo_Value(router, "I_RECINPUT", 0x8000)
  reaper.SetMediaTrackInfo_Value(router, "I_RECMODE", 0)
  reaper.SetMediaTrackInfo_Value(router, "I_RECARM", 1)
  reaper.SetMediaTrackInfo_Value(router, "I_RECMON", 1)
  reaper.SetTrackColor(router, 0x333333)

  -- Hardware MIDI output → loopMIDI Port
  local midi_out_idx = find_midi_output("loopMIDI Port")
  if midi_out_idx >= 0 then
    -- Encoding mirrors I_RECINPUT: (device+1)*32, channel 0 = all
    reaper.SetMediaTrackInfo_Value(router, "I_MIDIHWOUT", (midi_out_idx + 1) * 32)
  end

  -- Load the JSFX
  reaper.TrackFX_AddByName(router, "DSOTM/dsotm_router", false, 1)
end

-- Instrument tracks (receive from loopMIDI on their assigned channel)
for _, spec in ipairs(DSOTM_TRACKS) do
  if not track_exists(spec.name) then
    local idx = reaper.CountTracks(0)
    reaper.InsertTrackAtIndex(idx, true)
    local tr = reaper.GetTrack(0, idx)

    reaper.GetSetMediaTrackInfo_String(tr, "P_NAME", spec.name, true)

    local rec_input = (midi_in_idx + 1) * 32 + spec.channel
    reaper.SetMediaTrackInfo_Value(tr, "I_RECINPUT", rec_input)
    reaper.SetMediaTrackInfo_Value(tr, "I_RECMODE", 0)
    reaper.SetMediaTrackInfo_Value(tr, "I_RECARM", 1)
    reaper.SetMediaTrackInfo_Value(tr, "I_RECMON", 1)

    reaper.SetTrackColor(tr, spec.color)
  end
end

for _, m in ipairs(DSOTM_MARKERS) do
  if not marker_exists_at(m.pos) then
    reaper.AddProjectMarker2(0, false, m.pos, 0, m.name, -1, MARKER_COLOR)
  end
end

reaper.Undo_EndBlock("DSOTM: create router + instrument tracks + markers", -1)
reaper.UpdateArrange()
reaper.TrackList_AdjustWindows(false)

reaper.ShowMessageBox(
  "Dark Side of the Moon rig created.\n\n"
  .. "SIGNAL FLOW (no MIDI Dash needed):\n"
  .. "  FCB1010 + Juno DS → MIDI Router track (JSFX) → loopMIDI → instrument tracks\n"
  .. "  loopMIDI runs as a Windows service — nothing to open manually.\n\n"
  .. "MANUAL STEPS REQUIRED:\n\n"
  .. "1. MIDI Router track\n"
  .. "   - Verify the track's MIDI output shows 'loopMIDI Port' in the I/O dialog\n"
  .. "   - If not: click I/O → MIDI Hardware Output → loopMIDI Port (one-time)\n"
  .. "   - Verify the JSFX 'dsotm_router' is loaded in the FX chain\n\n"
  .. "2. AL-Upper track (CH1) — right hand zone\n"
  .. "   - Load Analog Lab V; key split routes notes ≥ C4 here\n\n"
  .. "3. AL-Lower track (CH2) — left hand zone\n"
  .. "   - Load Analog Lab V; key split routes notes < C4 here\n"
  .. "   - Section fwd/back sends PC on CH2 → this instance changes presets\n\n"
  .. "4. AL-Bass track (CH3) — Taurus bass\n"
  .. "   - Load Analog Lab V with a bass synth patch\n"
  .. "   - FCB foot pedals 1/6/2/7 drive context-sensitive NoteOn/Off here\n\n"
  .. "5. AL-Extra track (CH4) — spare layer\n"
  .. "   - Load Analog Lab V when needed; enable track to activate the layer\n\n"
  .. "6. Sampler track (CH5)\n"
  .. "   - Load a sampler once sample files are ready\n"
  .. "   - FCB pedals 3/8/9 trigger notes; pedal 9 panics sampler when no note assigned\n\n"
  .. "7. Arm patches (per-song preset loading)\n"
  .. "   - Open dsotm_router.jsfx and search for 'EDIT:'\n"
  .. "   - Fill in CH1/CH3/CH4 preset indices once you know each AL V playlist position\n"
  .. "   - Re-run this script after editing to re-install the updated JSFX\n\n"
  .. "8. Program FCB1010 once from:\n"
  .. "   control-maps/tables/fcb/dsotm/fcb-fixed-layout.csv\n\n"
  .. "Floyd Keys DSOTM PC reference:\n"
  .. "  0=Rick Wright EP      1=DSOTM Organ         2=Time Intro Bass+EP\n"
  .. "  3=Synth Bass 1        4=Time Intro Mellotron 5=Time Long Fade Organ\n"
  .. "  6=Time Short Fade Org 10=Time Verse Bass+EP  11=DSOTM Piano\n"
  .. "  12=Money EP           13=DSOTM Organ 2       14=ACYL Split\n"
  .. "  15=ACYL Lead          16=Synth Bass 2        17=BD Lead Split\n"
  .. "  20=Rick Wright Organ 1\n"
  .. "  (Full list in control-maps/paths/dsotm.yaml)",
  "DSOTM Setup Complete", 0)
