# Build Guide — Dual-Zone Internal Trigger, 14" Wood Snare → Roland TD-9

Companion to `SHOPPING_LIST.md`. The design: a **crossbar** inside the drum carries a piezo + foam cone that presses lightly against the underside of the mesh head (head zone); a second piezo is foam-taped to the inside of the shell (rim zone); both wire to one **TRS jack** that plugs into the TD-9's SNARE input.

```
            mesh head (top)
  ══════════════════════════════════  ← hoop / rim
  ║        ┌───cone───┐            ║
  ║        │  piezo A │            ║  ← shell (inside)
  ║  ══════╧══════════╧══════════  ║  ← aluminum crossbar
  ║  ^foam tape          foam tape^║
  ║                     [piezo B]──╫──→ rim zone, taped to shell
  ║                        │       ║
  ║              [TRS jack plate]──╫──→ to TD-9 SNARE input
  ══════════════════════════════════
```

## 1. Cut the aluminum bar

From the 24" bar:
- **Crossbar:** measure the *inside* diameter of the shell (a 14" drum is ~13.2–13.5" inside). Cut the bar so it spans the shell and reaches two **opposing lug mounting screws** inside the drum. Drill a hole at each end matching those screw positions (step bit), and one small hole dead center if you want to bolt the piezo down instead of gluing.
- **Jack plate:** cut a ~2" piece. Drill a 3/8" hole in its center for the Neutrik jack, and a small screw hole near each end.

File all cut edges smooth.

## 2. Mount the crossbar

1. Remove the bottom head. Back out the two opposing lug screws inside the shell (the screws that hold the lugs on), slip the crossbar ends under them, and retighten. If the stock screws are too short with the bar in place, the hardware store has the next length up in the same thread (commonly M5).
2. Put a strip of **foam tape between the bar and the shell/lug** at both ends. This decouples the bar from shell vibration — the single most important crosstalk fix.
3. The bar should sit so the **top of the foam cone ends up ~1/8–1/4" proud of the bearing edge** — the mesh head, when seated and tensioned, should *lightly compress* the cone. Shim under the piezo with foam tape layers to fine-tune height.

## 3. Head-zone trigger (piezo A + cone)

1. Glue **piezo A** (35mm, brass side down) to the center of the crossbar with E6000 or hot glue. Don't flood the ceramic (white) side.
2. Glue the **foam cone** on top of the piezo, centered.
3. Center matters: the cone should sit at the drum's center for even response.

## 4. Rim-zone trigger (piezo B)

1. Stick **piezo B** to the *inside of the shell*, about 1" below the bearing edge, using one of the Goedrum adhesive foam circles (or a square of foam tape). Brass side toward the shell.
2. Placement tip: put it near (but not on) the jack plate location so wiring stays short, and roughly under where your rimshots land.

## 5. Jack + wiring

1. Drill a 3/8"–1/2" hole through the shell (step bit, low speed, tape over the spot to prevent tear-out). Mount the Neutrik jack to the jack plate, then screw the plate over the hole from the inside so the jack barrel pokes through. (Wood shells are too thick for the jack's ferrule to mount directly — the plate solves that.)
2. Solder, insulating every joint with heat shrink:

```
TRS jack          wire
─────────         ─────────────────────────
TIP        ←───   piezo A red (head, cone)
RING       ←───   piezo B red (rim, shell)
SLEEVE     ←───   piezo A black + piezo B black (common ground)
```

3. Leave a little slack in the leads and zip-tie or tape them to the crossbar/shell so nothing rattles.
4. Re-seat the mesh head. Tension it just past wrinkle-free — mesh triggers best fairly tight. Re-mount the bottom head or leave it off (leaving it off reduces acoustic ring; many A2E builds run bottomless with the snare wires removed).

## 6. TD-9 settings

Plug the snake's **SNARE** plug into the jack. Then on the module: `SETUP → TRIGGER → SNARE`.

| Setting | Starting value | Notes |
|---|---|---|
| Trigger Type | **PD125X** | Closest match: 14" dual-piezo mesh pad. Try PD105X if response feels off. |
| Sensitivity | 6–9 | Raise until normal hits reach full velocity, no lower. |
| Threshold | 3–6 | Raise if the pad fires from bass-drum thump or stage vibration. |
| Scan Time | 2.0–3.0 ms | Longer = more consistent velocity, slightly more latency. |
| Retrig Cancel | 5–8 | Raise if single hits double-trigger. |
| Mask Time | 4–8 ms | Raise if buzz rolls machine-gun. |
| XTalk Cancel | 30–50 | Raise if other pads set off the snare. |
| Rim Gain | 1.0–1.5 | Balance rimshot sensitivity vs. head. Lower if everything reads as rim. |

Dial in this order: Sensitivity → Threshold → Retrig/Mask → Rim Gain. Change one thing at a time.

## Troubleshooting

- **Hot spot in the center / quiet at edges:** cone pressure too high — lower the piezo shim height, or head too loose.
- **Double triggering:** raise Retrig Cancel; check the cone is glued solid and nothing inside rattles.
- **Rim fires on head hits:** more foam isolation under piezo B, lower Rim Gain.
- **Weak/no rim response:** piezo B needs firmer coupling to the shell — thinner foam or a dab of E6000 at the disc's edge.
- **No signal at all:** piezos die from flexing — swap in a spare (this is why the 5-pack).
