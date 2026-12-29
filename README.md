# Station G3 dual-radio mounting plate

A 3D-printed plate that holds a B&Q Station G3 with a Raspberry Pi and **two** BQ35LORA900V1M radio boards. That is the hardware for running Meshtastic and MeshCore on one Station G3.

![The plate with both radio boards, the Station G3 motherboard and the Raspberry Pi in place](images/assembled.png)

Build guide for the whole node: [Dual-Radio Station G3: Meshtastic + MeshCore on One Device](https://nwimesh.net/dual-radio-station-g3-meshtastic-meshcore)

There are two versions, one for each Raspberry Pi:

| Raspberry Pi | File | Tested? |
|---|---|---|
| 3 A+ | `station-g3-dual-radio-plate-pi3aplus.stl` | **Yes.** Printed, and it fits |
| 3 Model B | `station-g3-dual-radio-plate-pi3b.stl` | **Not test printed yet.** Its screw holes are in the same places as on the 3 A+ plate |

If you print the 3 Model B version, please [open an issue](../../issues) and say how it fit.

## Why it needs its own plate

The second radio board plugs into the G3's spare slot and hangs about 67 mm past the edge of the motherboard. Only the connector holds it, and it sags under the weight of an antenna. This plate puts an arm with two posts under it.

## Download

Get the file for your Pi from [release/v0.4](release/v0.4) or the [Releases page](../../releases). Each plate is one piece, 169 x 143 mm.

![The 3 A+ plate on its own](images/plate.png)

## The Raspberry Pi 3 Model B version

![The 3 Model B plate with the boards in place. The USB and Ethernet jacks hang past its edge](images/assembled-pi3b.png)

The 3 Model B has the same header and screw holes as the 3 A+, but it is 20 mm longer. The Pi sits face down in the G3, so its USB and Ethernet jacks hang below it. This version makes room for them:

- The plate stops short of the jacks, so cables plug straight in.
- The G3 sits 2 mm higher, which keeps the USB jacks about 3 mm off whatever you mount the plate to.
- One mounting slot moves. The other five are in the same place on both plates.

A straight power plug fits beside the longer Pi. A right-angle plug that points toward the Pi won't.

**This is for the plain 3 Model B, not the 3 B+ or the Pi 4.** The 3 B+ has a row of PoE pins that would sit right above the G3's motherboard, and we have not checked that they clear it. The Pi 4 has not been checked at all.

## Printing

- Print it as it comes, flat side down, with **no supports**.
- 0.2 mm layers and a 0.4 mm nozzle. About 1.5 hours and 35 g on a Bambu Lab P1S.
- Use PETG, or ASA for a box in full sun. PLA softens in a hot enclosure.

## Screws

They thread straight into the plastic. Stop when they are snug.

| Qty | Screw | Where |
|---|---|---|
| 2 | M3 x 8 | Through the second radio board, into its two posts |
| 1 | M3 x 8 | Free corner of the G3 motherboard |
| 2 | M2.5 x 8 | The two Raspberry Pi holes past the edge of the motherboard |
| Up to 6 | M4 or #8 | Mounting slots |

## Putting it together

1. Fit the Pi and both radio boards to the G3. Leave the G3's own white standoffs in place.
2. Hold the G3 at a slight angle, with the second radio's side raised. Slip the opposite edge under the two hooks, then lower it flat.
3. Put in the corner screw.
4. Put in the two Pi screws. If there is a gap between a post and the Pi, fill it with a washer. Don't pull the Pi down.
5. Put the two screws through the second radio board into its posts.

There are two slots beside the power connector for a cable tie, so the cord can't pull on the jack.

## If something doesn't line up

Open `station-g3-dual-radio-plate.scad` in [OpenSCAD](https://openscad.org/), change the number, and export again. Set `pi` to `"3a+"` or `"3b"` first. The sizes most likely to need it:

| Setting | Value | How it was measured |
|---|---|---|
| `r2_gap` | 11.8 mm, motherboard to second radio | Calipers |
| `r2_x`, `r2_y` | Second radio's two screw holes | Two scaled photos, good to about 0.5 mm |
| `mb_x0`, `mb_x1`, `mb_w` | Motherboard, 113 x 66 mm | Scaled photos |
| `corner` | Motherboard corner hole | Scaled photos |
| `pi_gap` | 7.0 mm, motherboard to Pi | Scaled photos |

If you only need to move the second radio's posts a little, set `sliding = true` instead. They become a separate part, `bridge`, that slides about 1 mm before you tighten it from below with two M3 x 10 screws and washers.

A Raspberry Pi Zero 2 W should not need the two far posts, but neither plate has been checked with one.

## License

[GPL-3.0](LICENSE). Use it, change it and share it. If you share a changed version, share its source under the same license.

Not affiliated with B&Q Consulting or Raspberry Pi.
