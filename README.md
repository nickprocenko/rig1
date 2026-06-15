# Reaper Live Performance DAW Integration

Scripts and plugins for using Reaper as the recording and arrangement layer
in a live keyboard rig. This repo is self-contained — no other software
(MIDI Dash, sequencer, etc.) is required.

## Contents

| File | Purpose |
|---|---|
| `rig-setup.lua` | Generic project builder — creates one MIDI track per instrument channel |
| `dark-side-setup.lua` | DSOTM-specific project builder — MIDI router + five Analog Lab tracks |
| `dsotm_router.jsfx` | JSFX plugin installed automatically by `dark-side-setup.lua` |
| `Floyd_Keys_Deluxe_Import_Files.zip` | Floyd Keys Deluxe preset import files for Analog Lab V |
| `scripts/rig-record-arm.lua` | Toggle arm/disarm on all MIDI tracks |
| `scripts/rig-panic.lua` | Send All Notes Off / All Sound Off on CH 1–16 to all MIDI outputs |

## Prerequisites

| Tool | Notes |
|---|---|
| **Reaper** | [reaper.fm](https://www.reaper.fm) — free evaluation; $60 personal licence |
| **loopMIDI** | [tobias-erichsen.de](https://www.tobias-erichsen.de/software/loopmidi.html) — create a port named `loopMIDI Port` |
| **SWS/S&M Extension** | [sws-extension.org](https://www.sws-extension.org) — optional; adds live-looping and custom actions |
| **ReaPack** | [reapack.com](https://reapack.com) — optional package manager for scripts and plugins |

---

## Generic rig setup (`rig-setup.lua`)

Run once to create a set of MIDI recording tracks routed from `loopMIDI Port`.
Edit the `RIG_TRACKS` table at the top of the script to match your instrument
names and MIDI channels before running — the defaults are illustrative only.

```
Keyboard/controller ──► loopMIDI Port ──► Reaper MIDI tracks (record + monitor)
```

### Steps

1. Install loopMIDI. Create a port named **`loopMIDI Port`**.
2. Route your keyboard controller's MIDI output into `loopMIDI Port`
   (via a DAW-free driver, loopback cable, or hardware MIDI interface).
3. In Reaper: **Actions → Show action list → Load ReaScript (from file)**.
4. Browse to `rig-setup.lua` and run it.
5. Each track is created, armed, and monitoring input — play and the MIDI
   flows straight through to your instruments.
6. Save the project as your live session template.

### Manual track setup (alternative)

Create one track per instrument:

| Track | MIDI Input | Input channel | Rec armed |
|---|---|---|---|
| Instrument 1 | loopMIDI Port | your channel | Yes |
| Instrument 2 | loopMIDI Port | your channel | Yes |

For each track:
- **Track → Track recording settings → Record: MIDI**
- Set **Input: MIDI → loopMIDI Port → Channel N**
- Enable **Monitor input** so you hear the instrument while Reaper is stopped.

### MIDI clock (optional)

To drive an external device from Reaper's transport:
1. **Preferences → Audio → MIDI Devices** — enable your target port as output.
2. Tick **Send MIDI clock** on that port.
3. Use a **separate** loopMIDI port (e.g. `loopMIDI Clock`) for clock, keeping
   note-routing and clock on different ports to avoid conflicts.

---

## Dark Side of the Moon setup (`dark-side-setup.lua`)

Standalone DSOTM live rig. The JSFX plugin (`dsotm_router.jsfx`) handles all
MIDI routing, key-splitting, Taurus bass mapping, arp, song arming, and
section navigation entirely inside Reaper — no external routing software needed.

### Signal flow

```
FCB1010 ──┐
          ├──► MIDI Router track (dsotm_router.jsfx) ──► loopMIDI Port
Juno DS ──┘                                                     │
                                          ┌─────────────────────┼──────────────────────┐
                                     AL-Upper (CH1)        AL-Lower (CH2)        AL-Bass (CH3)
                                     right-hand zone        left-hand zone        Taurus synth
                                                                            AL-Extra (CH4) / Sampler (CH5)
```

### Steps

1. Install loopMIDI. Create a port named **`loopMIDI Port`**.
2. Place `dsotm_router.jsfx` in the **same folder** as `dark-side-setup.lua`
   (they ship together in this repo).
3. In Reaper: **Actions → Show action list → Load ReaScript (from file)**.
4. Browse to `dark-side-setup.lua` and run it. The script:
   - Installs the JSFX into Reaper's Effects folder automatically.
   - Creates a **MIDI Router** track (receives all MIDI, runs the JSFX).
   - Creates five instrument tracks: AL-Upper, AL-Lower, AL-Bass, AL-Extra, Sampler.
   - Adds song-position markers for each DSOTM track.
5. Follow the on-screen instructions to load Analog Lab V presets on each track.
6. Program the FCB1010 once from the `control-maps` repo (see below).

### FCB1010 layout (Bank 1)

| Button | Action |
|---|---|
| 1 / 6 / 2 / 7 | Taurus bass notes (context-sensitive per song) |
| 3 / 8 / 9 | Sample triggers A / B / C (9 = sampler panic if unassigned) |
| CC 20 / 21 | Section forward / back |
| CC 23 | Panic (All Notes Off all channels) |

### FCB1010 Bank 2

CC 30–38 arm songs 1–9 and jump to section 0.

### Customising patches

All per-song and per-section patch data lives in `dsotm_router.jsfx`.
Search for `EDIT:` comments to find the sections to fill in as you map
your Analog Lab V playlist.

---

## Utility scripts

Load via **Actions → Show action list → Load ReaScript (from file)**.
Bind to a keyboard shortcut or toolbar button for quick access.

| Script | Purpose |
|---|---|
| `scripts/rig-record-arm.lua` | Toggle arm/disarm on all tracks (arms if any are disarmed, disarms if all are armed) |
| `scripts/rig-panic.lua` | Send All Notes Off + All Sound Off on CH 1–16 to every enabled MIDI output |

---

## Recommended free plugins (via ReaPack)

Install ReaPack, then search for:

- **JS: MIDI Velocity Compress/Expand** — gentle velocity normalisation per track.
- **SWS: Autosave** — numbered project snapshot every N minutes.
- **ReaImGui** — required by many community scripts; install from the official ReaPack index.
