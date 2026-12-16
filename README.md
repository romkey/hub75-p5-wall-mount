# HUB75 P5 LED Panel Wall Mount

[![CI](https://github.com/romkey/hub75-p5-wall-mount/actions/workflows/ci.yml/badge.svg)](https://github.com/romkey/hub75-p5-wall-mount/actions/workflows/ci.yml)
[![Lint](https://github.com/romkey/hub75-p5-wall-mount/actions/workflows/lint.yml/badge.svg)](https://github.com/romkey/hub75-p5-wall-mount/actions/workflows/lint.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Made with OpenSCAD](https://img.shields.io/badge/made%20with-OpenSCAD-f9d72c?logo=openscad&logoColor=black)](https://openscad.org/)

A small French-cleat wall mount for a 320 × 160 mm P5 HUB75 LED matrix panel
(64 × 32 pixels, for example the "2P1111F-HL"). The panel hangs 30 mm off the
wall at the top and the bottom. An optional variant carries an Adafruit
MatrixPortal S3 behind the panel, connected by a ribbon cable. See
[MatrixPortal S3 variant](#matrixportal-s3-variant).

![Rear view of the panel with hangers, cleats and feet](images/assembly.png)

## Why this design

The old brackets ran the full height of the panel. They were bulky and covered
the screws, so you had to drive screws through long bores. This mount uses six
small parts instead, and every screw has a clear path for a screwdriver:

| Part   | Qty | Attaches to                | Fitted                             |
| ------ | --- | -------------------------- | ---------------------------------- |
| hanger | 2   | the panel's **top** M3 holes | on the bench, before hanging    |
| foot   | 2   | the panel's **bottom** M3 holes | on the bench, before hanging |
| cleat  | 2   | the wall                   | on the bare wall                   |

- **Hanger.** A 4 mm plate screws to the panel. A hook reaches back to the
  wall and sits beside the screw, not over it, so the screwdriver goes
  straight in. Nothing sticks up above the panel's top edge.
- **Cleat.** A block with a 45° bevel. The hanger's lip drops into the
  pocket between the bevel and the wall, and the bevel pulls the top of the
  panel against the wall. A stop on the cleat's outer end rises up beside
  the hook, so the panel can't slide sideways off the cleats. The two
  cleats are mirror images.
- **Foot.** A post that is as long as the gap between the wall and the panel.
  The panel's weight presses the feet against the wall, so the bottom sits
  exactly as far from the wall as the top. You drive the foot's screw through
  its centre bore.

![Close-up of a hanger seated on its cleat](images/detail.png)

## MatrixPortal S3 variant

![Rear view with the MatrixPortal carrier at the panel's right-hand end](images/portal.png)

Two parts replace the hanger and the foot at the panel's right-hand end
(as seen from the front):

- `portal_hanger`: a hanger with a 10 × 3 mm tongue reaching down the back
  of the panel. It screws to the top hole.
- `portal_mount`: the foot, a carrier plate that holds the board on four
  standoffs, and a groove running up the back of the panel. The groove is
  two rails with three straps across them. It screws to the bottom hole.

The tongue slides under the straps, so the two parts lock together sideways
but can slide along each other. Panels don't all put their holes in the same
place, so the joint takes up holes that are up to 10 mm nearer together or
further apart than 140 mm (`adjust`). Even at full stretch, 30 mm of tongue
stays in the groove. Once both parts are screwed to the panel, the holes fix
the length. The groove stops the carrier from turning about its screw, so
pressing the board's buttons or tugging a cable can't twist it.

To fit them, screw `portal_hanger` to the top hole, slide the groove up over
the tongue, then screw the foot to the bottom hole.

![The tongue in its groove, seen from the wall side](images/portal_joint.png) The board is connected to
the panel's HUB75 input with a ribbon cable. It does not plug into the panel.

- **Nothing covers the ribbon header.** The board's component side faces the
  wall, so its shrouded 2×8 HUB75 header points straight back with nothing
  over it. There are about 18 mm between the board and the wall for the IDC
  plug and the fold in the ribbon.
- **The USB-C port and buttons stick out.** The USB-C port and the Reset, Up
  and Down buttons are all on one short edge of the board, and the buttons
  push from the side. That edge sits 1 mm past the end of the panel, so you
  can plug in and press the buttons from the side while the panel is on the
  wall.
- **The panel's own HUB75 connector stays clear.** The board sits below the
  connector at that end. The connector is assumed to be at mid-height, 52 mm in
  from the end. You can still chain another panel from it.
  The tongue and groove run between the connector and the end of the panel.
- **Every screw can be reached.** The top screw goes in from the wall side,
  beside the hook. The bottom screw goes in through the bore in the foot,
  beside the board, not under it. The four board screws also go in from the
  wall side. All of this happens on the bench.

![The portal_hanger and portal_mount parts, panel side down as they print](images/portal_mount.png)

Extra hardware: 4 × M2.5 × 6 screws (thread-forming or self-tapping for
plastic) for the board. You still need four M3 × 8 screws for the panel.

**Mounting it on the left instead:** use `stl/portal_hanger_left.stl` and
`stl/portal_mount_left.stl`, or set
`portal_end = "left"`. The board is turned around so the USB edge still sits
at the panel's end.

**Check these before printing:**

- `portal_gap` (10 mm) is the gap between the panel's back and the board. The
  unused HUB75 socket on the back of the board has to fit in this gap.
- `panel_hub75_u` and `panel_hub75_v` give the position of the panel's
  connector. If yours isn't at mid-height, check that the board still misses
  it. An `assert` stops the render if they overlap.
- The tongue, the groove and the carrier plate rest on the back of the panel. If the
  panel's back isn't flat there, add a thin foam pad.

## Hardware

- 4 × M3 × 8 machine screws (panel). The plastic is 4 mm thick, which leaves
  about 4 mm of thread in the panel's inserts. Don't let a screw go more than
  about 6 mm into the panel.
- 4 × M4 or #8 countersunk wood screws, plus wall anchors if you need them
  (cleats).

## Printing

Every part is modelled flat on the bed, in the orientation it should print.
None of them need supports. PETG or PLA at 3–4 perimeters works well.

### Prebuilt STLs

These are built with the default settings: a 30 mm standoff and holes 10 mm
in from the edges.

| File                                               | Print |
| -------------------------------------------------- | ----- |
| [`stl/plate.stl`](stl/plate.stl)                   | 1, which holds all six parts |
| [`stl/hanger.stl`](stl/hanger.stl)                 | 1     |
| [`stl/hanger_mirrored.stl`](stl/hanger_mirrored.stl) | 1   |
| [`stl/cleat.stl`](stl/cleat.stl)                   | 1, for the right-hand end (seen from the front) |
| [`stl/cleat_mirrored.stl`](stl/cleat_mirrored.stl) | 1, for the left-hand end |
| [`stl/foot.stl`](stl/foot.stl)                     | 2     |

Print either `plate.stl` on its own or the separate files. The two hangers
are mirror images of each other, and so are the two cleats, so you need one
of each.

For the MatrixPortal variant:

| File                                                     | Print |
| -------------------------------------------------------- | ----- |
| [`stl/plate_portal.stl`](stl/plate_portal.stl)           | 1, which holds all six parts |
| [`stl/portal_hanger.stl`](stl/portal_hanger.stl)         | 1, in place of `hanger_mirrored` |
| [`stl/portal_mount.stl`](stl/portal_mount.stl)           | 1, in place of one `foot` |
| [`stl/portal_hanger_left.stl`](stl/portal_hanger_left.stl) | for the left-hand end: 1, in place of `hanger` |
| [`stl/portal_mount_left.stl`](stl/portal_mount_left.stl) | for the left-hand end: 1, in place of one `foot` |

The rest of the MatrixPortal set is one `hanger` (or one `hanger_mirrored`
for the left-hand version), one `cleat`, one `cleat_mirrored` and one
`foot`.

### Building your own

If you change any settings, regenerate the STLs:

```bash
make
```

On macOS, point the Makefile at the app:

```bash
make OPENSCAD=/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD
```

To build a single part:

```bash
openscad -D 'part="plate"' -o plate.stl hub75_wall_mount.scad
```

Parts: `hanger`, `hanger_mirrored`, `cleat`, `cleat_mirrored`, `foot`, `plate`,
`portal_hanger`, `portal_mount`, `plate_portal`, and `assembly` / `assembly_portal` (previews
only).

## Installing

1. Screw the hangers to the top holes and the feet to the bottom holes, with
   the panel face down on the bench. Put each hanger's hook on the side that
   faces the middle of the panel.
2. Screw the two cleats to the wall, level with each other, bevel up and
   leaning toward the wall, with the stops on the outer ends. Place them
   300 mm apart, measured from the outside of one stop to the outside of the
   other: that is 10 mm in from each end of the panel. Each hook has 3 mm
   of play before it meets its stop, so this measurement can be up to 6 mm
   short and still fit. If it is long, the panel just has more sideways play.
   The top outer edge of each cleat ends up 7.6 mm below the top of the panel.
3. Hang the panel by lowering the hooks onto the cleats.

To take the panel down, lift it straight up.

## Customising

The adjustable values are at the top of
[`hub75_wall_mount.scad`](hub75_wall_mount.scad). These are the ones you're
most likely to change:

| Variable     | Default | Meaning                                         |
| ------------ | ------- | ----------------------------------------------- |
| `standoff`   | 30      | wall → back of the panel (mm), top and bottom   |
| `hole_inset` | 10      | M3 insert centres in from the panel edges       |
| `fit`        | 0.6     | slip clearance between the hook and the cleat   |
| `cleat_w`    | 36      | cleat width along the wall                      |
| `stop_gap`   | 3       | play between each hook and its cleat's stop     |
| `stop_t`     | 4       | thickness of the cleat's end stop               |
| `portal_end` | `"right"` | which end the MatrixPortal goes on (seen from the front) |
| `portal_gap` | 10      | panel back → MatrixPortal underside             |
| `adjust`     | 10      | how far the hole spacing may differ from 140 mm, either way |
| `slide_clr`  | 0.25    | sideways clearance each side of the tongue; raise it if the tongue binds |

`standoff` sets the length of the hangers and the feet together, so the panel
stays parallel to the wall at any value. If the values don't fit together,
`assert`s stop the render with a message.

## CI

- **CI** renders every printable part with `openscad --hardwarnings`, so any
  warning or failed `assert` fails the build. The resulting STLs are uploaded
  as build artifacts.
- **Lint** runs [SCA2D](https://gitlab.com/bath_open_instrumentation_group/sca2d),
  a static analyser for OpenSCAD. It fails on errors and warnings and ignores
  the style-only notes.

## License

[MIT](LICENSE)
