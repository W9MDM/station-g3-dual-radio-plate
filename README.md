# Station G3 dual-radio mounting plate

A 3D-printed plate that holds a B&Q Station G3 with a Raspberry Pi 3 A+ and **two** BQ35LORA900V1M radio boards. That is the hardware for running Meshtastic and MeshCore on one Station G3.

![The plate with both radio boards, the Station G3 motherboard and the Raspberry Pi in place](images/assembled.png)

Build guide for the whole node: [Dual-Radio Station G3: Meshtastic + MeshCore on One Device](https://nwimesh.net/dual-radio-station-g3-meshtastic-meshcore)

> **Not test printed yet.** The sizes come from calipers and scaled photos of a working dual-radio G3. The parts slice cleanly and were checked against 3D models of the boards, but nobody has printed and fitted one. If you print it, please [open an issue](../../issues) and say how it fit.

## Why it needs its own plate

The second radio board plugs into the G3's spare slot and hangs about 67 mm past the edge of the motherboard. Only the connector holds it, and it sags under the weight of an antenna. This plate puts an arm and a support bridge under it.

## Download

Both files are in [release/v0.2](release/v0.2) and on the [Releases page](../../releases). Print one of each.

| File | What it is | Size |
|---|---|---|
| `station-g3-dual-radio-plate.stl` | The plate | 169 x 143 x 17 mm |
| `station-g3-dual-radio-bridge.stl` | Support for the second radio | 39 x 12 x 16 mm |

![The two printed parts: the plate and the small support bridge](images/parts.png)

## Printing

- Print both parts as they come, flat side down, with **no supports**.
- 0.2 mm layers and a 0.4 mm nozzle. About 1.5 hours and 36 g for both on a Bambu Lab P1S.
- Use PETG, or ASA for a box in full sun. PLA softens in a hot enclosure.

## Screws

They thread straight into the plastic. Stop when they are snug.

| Qty | Screw | Where |
|---|---|---|
| 2 | M3 x 10, each with an M3 washer | From under the plate, into the bridge |
| 2 | M3 x 8 | Through the second radio board, into the bridge |
| 1 | M3 x 8 | Free corner of the G3 motherboard |
| 2 | M2.5 x 8 | The two Raspberry Pi holes that hang past the motherboard |
| Up to 6 | M4 or #8 | Mounting slots |

## Putting it together

1. Fit the Pi and both radio boards to the G3. Leave the G3's own white standoffs in place.
2. Screw the bridge to the plate from below, **loosely**. It should still slide about 1 mm.
3. Set the G3 on the plate and slide it sideways under the two hooks until its corner hole lines up. Put in the corner screw.
4. Put in the two Pi screws. If there is a gap between a post and the Pi, fill it with a washer. Don't pull the Pi down.
5. Put the two screws through the second radio board into the bridge.
6. Turn it over and tighten the two bridge screws.

There are two slots beside the power connector for a cable tie, so the cord can't pull on the jack.

## If something doesn't line up

Open `station-g3-dual-radio-plate.scad` in [OpenSCAD](https://openscad.org/), change the number, and export again. The sizes most likely to need it:

| Setting | Value | How it was measured |
|---|---|---|
| `r2_gap` | 11.8 mm, motherboard to second radio | Calipers |
| `r2_x`, `r2_y` | Second radio's two screw holes | Two scaled photos, good to about 0.5 mm. The bridge moves 1 mm to cover it |
| `mb_x0`, `mb_x1`, `mb_w` | Motherboard, 113 x 66 mm | Scaled photos |
| `corner` | Motherboard corner hole | Scaled photos |
| `pi_gap` | 7.0 mm, motherboard to Pi | Least certain. Photos suggest up to 8 mm, so the posts are on the short side |

A Raspberry Pi Zero 2 W should not need the two far posts, but this plate has not been checked with one.

## License

[GPL-3.0](LICENSE). Use it, change it and share it. If you share a changed version, share its source under the same license.

Not affiliated with B&Q Consulting or Raspberry Pi.
