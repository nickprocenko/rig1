# DIY E-Drum Snare Conversion — Shopping List

**Project:** Convert a 14" acoustic wood snare into a dual-zone electronic pad with an *internal* trigger, for a **Roland TD-9** module.
**Build style:** Full scratch build — crossbar-mounted piezo + foam cone (head zone) and a shell-mounted piezo (rim zone), wired to a single TRS jack.
**Already owned (not on this list):** 14" mesh head, low-volume cymbals, TD-9 cable snake (its labeled **SNARE** plug is the only cable you need).

Estimated total: **$45–65** depending on what tools you already have.

---

## 1. Trigger electronics (the essentials)

| # | Item | Qty | ~Price | Link |
|---|------|-----|--------|------|
| 1 | **Goedrum 35mm prewired piezo discs, 5-pack with adhesive foam circles** | 1 pack (uses 2: head + rim) | ~$11 | [Amazon B01G8X1VX2](https://www.amazon.com/Goedrum-Prewired-Double-Adhesive-Circle/dp/B01G8X1VX2) |
| 2 | **Neutrik NMJ6HCD2 1/4" stereo (TRS) jack** | 1 | ~$7 | [Amazon B01JUVO4RE](https://www.amazon.com/Neutrik-NMJ6HCD2-stereo-Board-Connector/dp/B01JUVO4RE) |
| 3 | **Electronic drum trigger foam cones, 5-pack (Roland-style, ~35mm)** | 1 pack (uses 1) | ~$11 | [Amazon B0FPBFTD69](https://www.amazon.com/Electronic-Drum-Trigger-Cones-Drum/dp/B0FPBFTD69) |
| 4 | **22 AWG stranded hookup wire** (any small spool/kit; 2–3 ft is all you need) | 1 | ~$8 | [Amazon search: 22 AWG stranded hookup wire kit](https://www.amazon.com/s?k=22+awg+stranded+hookup+wire+kit) |

**Notes**

- **Piezos (item 1):** The Goedrum pack is the drum-community favorite — drum-grade brass discs, leads already soldered, and the included foam adhesive circles are exactly what you want for mounting the rim piezo to the shell. You get 5, so you have 3 spares (piezos crack easily if flexed — you *will* want spares). Budget alternative if out of stock: [szzijia 20-pack prewired 35mm piezos, ~$9](https://www.amazon.com/Prewired-Elements-Buzzer-Sounder-Trigger/dp/B01N5HN94S).
- **TRS jack (item 2):** The NMJ6HCD2 is the industry-standard enclosed stereo jack (same one used in most pedals and commercial pads). Solder lugs for tip/ring/sleeve. Any "1/4 inch stereo panel mount jack" works as a fallback — just make sure it's **stereo (TRS)**, not mono.
- **Foam cones (item 3):** Purpose-made trigger cones, ~1.37" × 1.45", same profile as Roland PD-series cones. Fallback: [BQLZR foam cones](https://www.amazon.com/BQLZR-1-37x1-45inch-Instrument-Electronic-Replacement/dp/B08NSTY8DD), or Roland PD-105/125 replacement foam ([example](https://www.amazon.com/Replacement-Electric-Trigger-Sponge-Roland/dp/B0CC8DCWSL)).
- **Optional smaller rim piezo:** Some builders prefer a 27mm disc for the rim zone (slightly less hot output = fewer accidental rim triggers). Only if you want to experiment: [27mm prewired piezos, 20-pack, ~$9](https://www.amazon.com/Piezoelectric-Ceramic-Element-Electronics-Projects/dp/B09N2GG52K). A 35mm from the Goedrum pack works fine — the TD-9's Rim Gain setting handles the balance.

## 2. Crossbar & mounting

| # | Item | Qty | ~Price | Link |
|---|------|-----|--------|------|
| 5 | **Aluminum flat bar, 6061, 1/8" × 3/4", 24" length** (cut to ~13.5" to span the shell) | 1 | ~$10 | [Amazon B08DL5G2Q9 — select a 24" length](https://www.amazon.com/Aluminum-General-Purpose-Lengths-Available-Extruded/dp/B08DL5G2Q9) · [fallback search](https://www.amazon.com/s?k=1%2F8+x+3%2F4+aluminum+flat+bar+24+inch) |
| 6 | **3M double-sided foam mounting tape** (crossbar damping + rim piezo isolation) | 1 roll | ~$8 | [Amazon search: 3M double-sided foam mounting tape](https://www.amazon.com/3m-double-sided-foam-tape/s?k=3m+double+sided+foam+tape) |
| 7 | **E6000 adhesive or hot glue** (bond cone to piezo, piezo to crossbar) | 1 | ~$6 | [Amazon search: E6000 craft adhesive](https://www.amazon.com/s?k=e6000+craft+adhesive) |
| 8 | **Heat shrink tubing kit** (protect the solder joints on the piezo leads) | 1 kit | ~$7 | [Amazon search: heat shrink tubing kit](https://www.amazon.com/heat-shrink-tubing-kit/s?k=heat+shrink+tubing+kit) |

**Notes**

- One 24" bar covers both the **crossbar** (~13.5" piece, mounted across the inside of the shell using two opposing lug screws) and the **jack plate** (a ~2" offcut that the TRS jack mounts to, screwed over a hole in the shell). Cutting details are in `BUILD_GUIDE.md`.
- The foam tape goes between the crossbar ends and the shell (kills crosstalk from the shell into the head piezo) and under the rim piezo (couples it to the shell while isolating it from head vibration — this separation is what makes dual-zone tracking clean on the TD-9).

## 3. Tools — skip anything you already own

| # | Item | ~Price | Link |
|---|------|--------|------|
| 9 | **Soldering iron kit, 60W adjustable** (iron + solder + stand) | ~$15 | [Amazon search: 60W soldering iron kit](https://www.amazon.com/s?k=60w+soldering+iron+kit+adjustable) |
| 10 | **Titanium step drill bit ("unibit")** — clean 3/8" jack-plate hole + crossbar holes in one bit | ~$13 | [Amazon B0BD4B791K](https://www.amazon.com/IRONANT-Step-Drill-Bit/dp/B0BD4B791K) |
| 11 | Hacksaw (to cut the aluminum bar), drill, screwdriver, drum key | — | (assumed owned) |

## 4. Explicitly NOT needed

- **Mesh head** — you own a 14" already. (2-ply mesh triggers best; if yours is 1-ply and you get hot-spotting, that's the upgrade path later.)
- **TRS cable** — the TD-9's included cable snake has a dedicated, labeled SNARE plug. Any spare 1/4" **stereo** instrument cable also works.
- **Trigger module/interface** — the TD-9's snare input natively supports piezo/piezo dual-zone (set trigger type to `PD125X`; full settings in `BUILD_GUIDE.md`).
- **Preamp/resistors** — raw piezos plug straight into Roland modules; no conditioning circuit needed.

## Cost summary

| Category | Cost |
|---|---|
| Trigger electronics (items 1–4) | ~$37 |
| Crossbar & mounting (items 5–8) | ~$31 |
| **Total, parts only** | **~$45–65** (less anything you own — wire, tape, glue, heat shrink are pantry items in most tool boxes) |
| Tools if starting from zero (items 9–10) | +~$28 |

> Since you own mesh heads for 10/12/14/16/22, note that every part above except the jack/cone counts is per-drum identical — the 20-pack piezo option and one 5-pack of cones would nearly cover converting the **whole kit** later. The TD-9 tom inputs accept the same piezo/piezo builds.

See **`BUILD_GUIDE.md`** for assembly, wiring, and TD-9 settings.
