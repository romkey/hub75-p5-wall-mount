# Build Guide

## Parts

Print `stl/plate.stl`, or print these separately: `hanger`, `hanger_mirrored`,
`cleat`, `cleat_mirrored`, and 2 × `foot`. Use PETG or PLA with 3–4
perimeters. No supports.

## Hardware

| Qty | Screw | Use |
| --- | ----- | --- |
| 4 | M3 × 8 machine screw | hangers and feet into the panel's inserts |
| 4 | M4 or #8 countersunk wood screw, ~30 mm (1¼") | cleats to the wall |
| 4 | wall anchors, if not going into a stud | cleats |
| 4 | M2.5 × 6 thread-forming screw | MatrixPortal variant only: board to carrier |

Don't let an M3 screw go more than about 6 mm into the panel. M3 × 8 through
the 4 mm plastic leaves about 4 mm of thread.

## Steps

1. Put the panel face down on the bench.
2. **Hangers:** screw one hanger to each top M3 hole with M3 × 8. Each hook goes
   on the side facing the middle of the panel.
3. **Feet:** screw one foot to each bottom M3 hole with M3 × 8. Drive the screw
   down the foot's centre bore from the wall end.
4. **Cleats:** mark a level line on the wall. Place the cleats 300 mm apart,
   measured from the outside of one stop to the outside of the other. Put the
   bevel up and leaning toward the wall, with the stops on the outer ends.
   Use `cleat` on the right and `cleat_mirrored` on the left (seen from the
   front).
5. Drill pilot holes, or fit anchors (see [Wall anchors](#wall-anchors)), and
   fix each cleat with 2 × M4/#8 countersunk screws.
6. **Hang:** lower the panel so both hooks drop behind the cleat bevels. The
   feet rest against the wall.
7. To take it down, lift it straight up.

Tolerance: the 300 mm can be up to 6 mm short and still fit. If it is long,
the panel just has more sideways play. The top outer edge of each cleat sits
7.6 mm below the top of the panel.

## Wall anchors

For drywall, use plastic expansion anchors sized for #8/M4 screws (often sold
as "#6–8"). The panel is light, so basic anchors are enough.

1. Hold the cleat level and mark through both screw holes.
2. Drill with the bit size on the anchor packet, usually 5–6 mm (3/16"–1/4"),
   a little deeper than the anchor.
3. Tap each anchor in until its collar is flush with the wall.
4. Screw the cleat on. Stop when the screw is snug, because overtightening
   spins the anchor.
5. Tug the cleat. If an anchor turns, move over a little and use a new hole.

Screw length: 10 mm cleat + anchor length + a few mm. 30 mm suits most 25 mm
anchors.

- **Stud:** no anchor. Drill a 2.5–3 mm pilot and use a 40 mm (1½") screw.
- **Plaster or masonry:** use a masonry bit and masonry anchors.
- **Hollow doors or thin panelling:** use toggle or hollow-wall anchors.

## MatrixPortal S3 variant

Use `portal_hanger` in place of `hanger_mirrored`, and `portal_mount` in place
of one `foot`. For a left-hand board, use the `_left` versions in place of
`hanger` and one `foot`.

1. Screw the board to the carrier's 4 standoffs with M2.5 × 6, component side
   facing the wall and the USB edge at the end of the panel.
2. Screw `portal_hanger` to the top hole at that end with M3 × 8.
3. Slide the `portal_mount` groove up over the tongue.
4. Screw the foot of `portal_mount` to the bottom hole with M3 × 8.
5. Fit the other hanger and foot as in steps 2–3 above.
6. Connect a HUB75 ribbon from the board's header to the panel's input.
7. Continue from step 4 above.
