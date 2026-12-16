// ============================================================================
//  Slim French-cleat wall mount for a 320 x 160 mm HUB75 LED matrix
//  (P5, 64 x 32, e.g. "2P1111F-HL")
//
//  Six small parts:
//    2 x hanger  - screws to the panel's TOP mounting holes, hooks over...
//    2 x cleat   - ...a bevelled cleat screwed to the wall. Each has a
//                  stop on its outer end, so the panel can't slide off
//                  sideways; the two cleats are mirror images
//    2 x foot    - screws to the panel's BOTTOM mounting holes and rests
//                  against the wall, so the bottom sits exactly as far
//                  off the wall as the top
//
//  MatrixPortal variant: the right-hand hanger and foot are replaced by two
//  parts joined by a sliding tongue and groove, screwed to BOTH right-hand
//  holes so they can't twist:
//    portal_hanger - the hanger, with a tongue reaching down the panel
//    portal_mount  - the foot and board carrier, with a strapped groove
//  The slide takes up panels whose holes are a bit nearer or further apart.
//  It carries an Adafruit
//  MatrixPortal S3 (connected by ribbon cable, NOT plugged into the panel). Its USB-C port and three
//  side-pushed buttons stick out past the panel's end; its ribbon header
//  faces the wall with nothing over it; and it sits below the panel's own
//  HUB75 connector so that stays clear too.
//
//  Every screw is driven with nothing in the way:
//    * hangers and feet go on the panel on the bench, before it goes near
//      the wall; the hanger's hook is offset sideways from its screw, so a
//      driver goes straight in
//    * cleats go on the bare wall
//  Then the panel just drops onto the cleats. The 45 degree bevel pulls the
//  top towards the wall and the panel's weight presses the feet against it.
//
//  Profile axes (hanger, cleat and foot profile):
//     x = distance out from the wall    (x = standoff is the panel's back)
//     y = height, measured from the panel's bottom edge
//     z = part width -> this becomes the printer's Z axis
//  Every part is modelled lying on the print bed. No supports needed.
//
//  Licence: MIT (see LICENSE)
// ============================================================================

part = "assembly";
// part = ["hanger", "hanger_mirrored", "cleat", "cleat_mirrored", "foot",
//         "plate", "assembly",
//         "portal_hanger", "portal_mount", "plate_portal", "assembly_portal"]

$fn = 48;
show_wall = true;  // assembly preview only

// ---------------------------------------------------------------- panel ----
panel_w    = 320;  // long edge
panel_h    = 160;  // short edge
panel_t    = 14;   // back face to front face of the plastic frame
hole_inset = 10;   // M3 insert centres, in from each edge

// -------------------------------------------------------------- overall ----
standoff = 30;     // wall -> panel back face, top AND bottom. A plugged-in
                   // MatrixPortal needs ~22 mm, so keep this >= 26.

// ------------------------------------------------------------- hardware ----
m3_clear     = 3.4;  // M3 clearance. Use M3 x 8 screws into the panel
                     // (~4 mm of thread in the insert; never go past ~6 mm).
wall_screw_d = 4.5;  // wall screw clearance (M4 / #8 wood screw)
wall_csk_d   = 9;    // countersink diameter on the cleat's face

// --------------------------------------------------------------- hanger ----
hanger_w   = 30;   // overall width along the panel (print height)
hanger_pt  = 4;    // thickness of the plate that sits on the panel
hook_w     = 13;   // width of the hook arm; the rest of the width is the
                   // screw's, so the driver has a clear run
arm_t      = 6;    // hook arm thickness
top_margin = 1;    // arm top sits this far below the panel's top edge,
                   // so nothing shows above the panel
plate_skirt = 8;   // plate extends this far below the screw
gusset     = 7;    // fillet between arm and plate
fit        = 0.6;  // slip clearance between hook and cleat

// ---------------------------------------------------------------- cleat ----
cleat_d   = 10;    // depth out from the wall (= bevel run at 45 deg)
cleat_h   = 26;    // height of its outer face
cleat_w   = 36;    // width along the wall (print height)
cleat_screw_y = 8; // screw height, up from the cleat's bottom
cleat_screw_z = [12, 28];
stop_t    = 4;     // end stop thickness (sits on the print bed)
stop_gap  = 3;     // sideways play between each hook and its stop. The
                   // panel can shift at most 2 x this; it is also the
                   // tolerance on the cleats' spacing on the wall

// ----------------------------------------------------------------- foot ----
foot_d     = 11;   // post diameter
foot_pad_d = 16;   // wider pad on the wall end, kinder to drywall
foot_pad_t = 2;
foot_floor = 4;    // material under the screw head at the panel end
foot_bore  = 7;    // driver / screw-head bore from the wall end

// ---------------------------------------------- MatrixPortal S3 carrier ----
//  Board geometry from Adafruit's board file (Adafruit-MatrixPortal-S3-PCB).
//  Board x runs along its 63.5 mm length from the USB edge (which also has
//  the Reset / Up / Down buttons); board y runs across its 44.45 mm width.
portal_end      = "right";  // end of the panel, seen from the FRONT
pcb_l           = 63.50;
pcb_w           = 44.45;
pcb_t           = 1.6;
pcb_hole_x      = [7.62, 48.26];
pcb_hole_y      = [15.875, 35.56];
pcb_hub75       = [57.15, 22.225];  // HUB75 header centre (ribbon side)
portal_overhang = 1;     // USB edge sits this far past the panel's end
portal_v        = 20;    // board's lower edge, up from the panel's bottom
portal_gap      = 10;    // <<< MEASURE: panel back -> board underside. Must
                         // clear the unused HUB75 socket on the board's back.
carrier_t       = 3;     // carrier plate thickness (lies on the panel back)
// the sliding joint between portal_hanger and portal_mount
tongue_w        = 10;    // tongue width
tongue_t        = 3;     // tongue thickness (lies on the panel back)
slide_clr       = 0.25;  // sideways clearance each side of the tongue
lift_clr        = 0.4;   // clearance over the tongue, under the straps
rail_w          = 3;     // groove side rails
strap_t         = 1.6;   // straps across the groove (printed as bridges)
strap_l         = 4;     // strap length along the groove
strap_pitch     = 12;
straps          = 3;
adjust          = 10;    // the hole spacing may be this much more OR less
                         // than panel_h - 2 * hole_inset
engage          = 30;    // tongue left in the groove at full stretch
boss_d          = 6;     // standoff diameter
m25_pilot       = 2.1;   // pilot for M2.5 x 6 thread-forming screws
m25_depth       = 6;     // pilot depth, down from the top of the standoff
ribbon_room     = 17;    // board top -> wall needed for the shrouded header
                         // (~9 mm) plus an IDC plug and the ribbon's fold

// the panel's own HUB75 connector at this end; the board must stay clear
panel_hub75_u   = 52;           // in from the panel's end
panel_hub75_v   = panel_h / 2;  // height of its centre
panel_hub75_keepout = 26;       // shroud + plug, measured vertically

// ============================================================== derived ====
hole_top  = panel_h - hole_inset;          // top screw height
arm_top   = panel_h - top_margin;
arm_bot   = arm_top - arm_t;
cleat_top = arm_bot - fit;                 // height of the cleat's outer edge
cleat_bot = cleat_top - cleat_h;
plate_x   = standoff - hanger_pt;          // wall side of the hanger plate
screw_z   = hanger_w - hole_inset;         // part z = hanger_w is the panel end
groove_w  = tongue_w + 2 * slide_clr + 2 * rail_w;
groove_top = hole_top - plate_skirt - adjust - 2;  // clear of the hanger plate
tongue_bot = groove_top - engage - adjust;         // as designed, holes nominal
low_strap  = groove_top - strap_l - (straps - 1) * strap_pitch;
rail_off   = (groove_w - rail_w) / 2;     // groove centre -> rail centre
cleat_end = hanger_w - hook_w - stop_gap - stop_t;  // panel end -> cleat end
stop_h    = cleat_h + fit + arm_t - 1;     // stop rises beside the hook arm

assert(screw_z - hook_w >= 5, "hook too wide: no room for the driver");
assert(plate_x > cleat_d + 5, "standoff too small for the cleat");
assert(cleat_end >= 0, "cleat stop would stick out past the panel's end");
assert(min(cleat_screw_z) - wall_csk_d/2 >= stop_t + 1,
       "cleat screw too close to the stop");
assert(max(cleat_screw_z) + wall_csk_d/2 <= cleat_w - 1,
       "cleat screw too close to the cleat's end");
assert(portal_v + pcb_w <= panel_hub75_v - panel_hub75_keepout/2,
       "MatrixPortal would cover the panel's HUB75 connector");
assert(hole_inset + groove_w/2 <= panel_hub75_u - 4.45 - 2,
       "groove would cover the panel's HUB75 connector");
assert(low_strap >= tongue_bot + adjust + 1,
       "lowest strap would miss the tongue at full stretch");
assert(tongue_bot - adjust >= portal_v + pcb_w + 1,
       "tongue would run into the board carrier when pushed right in");
assert(portal_v >= hole_inset + foot_pad_d/2 + 1,
       "MatrixPortal would hit the foot");
assert(standoff - portal_gap - pcb_t >= ribbon_room,
       "not enough room between the MatrixPortal and the wall for the ribbon");

// ============================================================ hanger =======
//  Lip profile: a wedge that drops into the pocket between the cleat's
//  bevel and the wall. Its back rests on the wall, which fixes the standoff.
module lip_2d() {
    polygon([[0, arm_bot - cleat_d], [cleat_d, arm_bot], [0, arm_bot]]);
}

module hook_2d() {
    lip_2d();
    translate([0, arm_bot]) square([standoff, arm_t]);          // arm
    polygon([[plate_x - gusset, arm_bot], [plate_x, arm_bot],   // gusset
             [plate_x, arm_bot - gusset]]);
}

module plate_2d() {
    translate([plate_x, hole_top - plate_skirt])
        square([hanger_pt, arm_top - hole_top + plate_skirt]);
}

module hanger() {
    difference() {
        union() {
            linear_extrude(hanger_w) plate_2d();
            linear_extrude(hook_w) hook_2d();
        }
        translate([plate_x - 1, hole_top, screw_z]) rotate([0, 90, 0])
            cylinder(d = m3_clear, h = hanger_pt + 2);
    }
}

// ============================================================= cleat =======
//  Top face slopes DOWN towards the wall, leaving a pocket for the lip.
//  Local y = 0 at the cleat's bottom; z = 0 is its OUTER end, where a stop
//  rises up beside the hook so the panel can't slide that way. The stop is
//  the first layers on the bed, so there is still nothing to support.
module cleat_2d() {
    polygon([[0, 0], [cleat_d, 0], [cleat_d, cleat_h],
             [0, cleat_h - cleat_d]]);
}

module cleat() {
    difference() {
        union() {
            linear_extrude(cleat_w) cleat_2d();
            linear_extrude(stop_t) square([cleat_d, stop_h]);
        }
        for (z = cleat_screw_z)
            translate([0, cleat_screw_y, z]) rotate([0, 90, 0]) {
                translate([0, 0, -1]) cylinder(d = wall_screw_d, h = cleat_d + 2);
                translate([0, 0, cleat_d - wall_csk_d/2 + wall_screw_d/2])
                    cylinder(d1 = wall_screw_d, d2 = wall_csk_d + 0.01,
                             h = (wall_csk_d - wall_screw_d)/2 + 0.01);
                translate([0, 0, cleat_d]) cylinder(d = wall_csk_d, h = 1);
            }
    }
}

// ============================================================== foot =======
//  A post the full standoff long. Printed panel end down: z = 0 is the
//  panel's back face, z = standoff touches the wall.
//  The pad flares out at 45 degrees so it prints without an overhang.
flare_h = (foot_pad_d - foot_d) / 2;

module foot_solid() {
    cylinder(d = foot_d, h = standoff);
    translate([0, 0, standoff - foot_pad_t - flare_h])
        cylinder(d1 = foot_d, d2 = foot_pad_d, h = flare_h);
    translate([0, 0, standoff - foot_pad_t])
        cylinder(d = foot_pad_d, h = foot_pad_t);
}

module foot_holes() {
    translate([0, 0, -1]) cylinder(d = m3_clear, h = standoff + 2);
    translate([0, 0, foot_floor]) cylinder(d = foot_bore, h = standoff);
}

module foot() {
    difference() {
        foot_solid();
        foot_holes();
    }
}

// ===================================================== portal mount ========
//  Two parts, one screwed to each hole at this end and joined by a sliding
//  tongue and groove: portal_hanger (hanger + tongue) on the top hole,
//  portal_mount (foot + groove + MatrixPortal carrier) on the bottom one.
//  Both are printed panel side down:
//     u = in from the panel's end, v = up from the panel's bottom,
//     z = out from the panel's back towards the wall.
//  Built for the right-hand end; the left-hand one is rotated board-wise
//  (flip) and mirrored.
function pcb_y(y, flip) = portal_v + (flip ? pcb_w - y : y);
function pcb_u(x)       = x - portal_overhang;

//  The groove is two rails on the panel back with straps across them; the
//  tongue lies on the panel back between the rails, under the straps.
module portal_body(flip) {
    hy    = [for (y = pcb_hole_y) pcb_y(y, flip)];
    holes = [for (x = pcb_hole_x, y = hy) [pcb_u(x), y]];
    low   = [for (x = pcb_hole_x) [pcb_u(x), min(hy)]];
    ft    = [hole_inset, hole_inset];
    rail_h = tongue_t + lift_clr;
    difference() {
        union() {
            linear_extrude(carrier_t) {
                hull() for (p = holes) translate(p) circle(d = boss_d + 4);
                hull() {
                    translate(ft) circle(d = foot_pad_d);
                    for (p = low) translate(p) circle(d = boss_d + 4);
                }
            }
            // the groove: rails from the carrier up, straps across the top
            for (side = [-1, 1])
                translate([hole_inset + side * rail_off - rail_w/2, max(hy), 0])
                    cube([rail_w, groove_top - max(hy), rail_h]);
            for (k = [0 : straps - 1])
                translate([hole_inset - groove_w/2,
                           groove_top - strap_l - k * strap_pitch, rail_h])
                    cube([groove_w, strap_l, strap_t]);
            for (p = holes) translate(p) cylinder(d = boss_d, h = portal_gap);
            translate(ft) foot_solid();
        }
        translate(ft) foot_holes();
        for (p = holes) translate([p[0], p[1], portal_gap - m25_depth])
            cylinder(d = m25_pilot, h = m25_depth + 1);
    }
}

//  The hanger with its tongue, pointed at the tip so it finds the groove.
module portal_hanger_body() {
    hanger_in_portal_frame();
    linear_extrude(tongue_t) hull() {
        translate([hole_inset - tongue_w/2, tongue_bot + 3])
            square([tongue_w, hole_top - plate_skirt - tongue_bot - 2]);
        translate([hole_inset - tongue_w/2 + 2, tongue_bot])
            square([tongue_w - 4, 1]);
    }
}

//  The hanger, stood up in the portal frame: its profile x (out from the
//  wall) becomes z = standoff - x, its width z becomes u. Printed this way
//  the plate is on the bed, the arm is a vertical wall and the lip's
//  underside is a 45 degree overhang, so it still needs no supports.
module hanger_in_portal_frame() {
    multmatrix([[0, 0, -1, hanger_w], [0, 1, 0, 0], [-1, 0, 0, standoff]])
        hanger();
}

// a stand-in for the board: PCB, ribbon header on top, unused socket below
module portal_board_mock(flip) {
    hub = [pcb_u(pcb_hub75[0]), pcb_y(pcb_hub75[1], flip)];
    color("#1b8f3a") translate([pcb_u(0), portal_v, portal_gap])
        cube([pcb_l, pcb_w, pcb_t]);
    color("#303030") {
        translate([hub[0] - 4.45, hub[1] - 10.15, portal_gap + pcb_t])
            cube([8.9, 20.3, 9.1]);
        translate([hub[0] - 2.55, hub[1] - 12.7, portal_gap - 8.5])
            cube([5.1, 25.4, 8.5]);
    }
}

module portal_left_or_right(left) {
    if (left) mirror([1, 0, 0]) children(0);
    else children(0);
}

module portal_mount() {
    left = portal_end == "left";
    portal_left_or_right(left) portal_body(left);
}

module portal_hanger() {
    portal_left_or_right(portal_end == "left") portal_hanger_body();
}

// ========================================================= assembly ========
//  World: x along the panel's width, y out from the wall, z up.
//  part (x, y, z) -> world (z, x, y), and the mirror-image for the left side.
module to_world_right(off) { multmatrix([[0, 0, 1, off], [1, 0, 0, 0],
                                         [0, 1, 0, 0]]) children(); }
module to_world_left(off)  { multmatrix([[0, 0, -1, off], [1, 0, 0, 0],
                                         [0, 1, 0, 0]]) children(); }

module panel_hub75_mock(x) {
    color("#303030")
        translate([x - 4.45, standoff - 9.1, panel_hub75_v - 10.15])
            cube([8.9, 9.1, 20.3]);
}

//  part (u, v, z) of a portal mount -> world, at the chosen end
module portal_to_world() {
    off = portal_end == "left" ? panel_w : 0;
    multmatrix([[1, 0, 0, off], [0, 0, -1, standoff], [0, 1, 0, 0]])
        children();
}

module assembly(portal = false) {
    left = portal_end == "left";
    portal_x = left ? panel_w - hole_inset : hole_inset;
    if (show_wall) color("#d8d8d8") translate([-30, -4, -20]) cube([panel_w + 60, 4, panel_h + 40]);
    color("#202020") translate([0, standoff, 0]) cube([panel_w, panel_t, panel_h]);
    color("#2a8fd6") {
        if (!portal || left) to_world_left(hanger_w) hanger();
        if (!portal || !left) to_world_right(panel_w - hanger_w) hanger();
    }
    color("#f0a030") {
        to_world_right(cleat_end) translate([0, cleat_bot, 0]) cleat();
        to_world_left(panel_w - cleat_end) translate([0, cleat_bot, 0]) cleat();
    }
    color("#2a8fd6") for (x = [hole_inset, panel_w - hole_inset])
        if (!portal || x != portal_x)
            translate([x, standoff, hole_inset]) rotate([90, 0, 0]) foot();
    if (portal) {
        for (x = [panel_hub75_u, panel_w - panel_hub75_u]) panel_hub75_mock(x);
        portal_to_world() {
            color("#2a8fd6") portal_mount();
            color("#5ab4f0") portal_hanger();
            portal_left_or_right(left) portal_board_mock(left);
        }
    }
}

// one of each hand of cleat
module cleats() {
    translate([40, 0, 0]) cleat();
    translate([40, 2 * stop_h + 6, 0]) mirror([0, 1, 0]) cleat();
}

// Everything you need, laid out for one print
module plate() {
    hanger_low = hole_top - plate_skirt;              // hanger's lowest y
    translate([0, -hanger_low, 0]) hanger();
    translate([0, 20 + arm_top, 0]) mirror([0, 1, 0]) hanger();
    cleats();
    translate([65, 9, 0])  foot();
    translate([65, 29, 0]) foot();
}

// The MatrixPortal set: portal_hanger and portal_mount replace one hanger
// and one foot
module plate_portal() {
    left = portal_end == "left";
    hanger_low = hole_top - plate_skirt;
    if (left) translate([0, 20 + arm_top, 0]) mirror([0, 1, 0]) hanger();
    else      translate([0, -hanger_low, 0]) hanger();
    cleats();
    translate([65, 9, 0])  foot();
    translate([left ? 145 : 85, 0, 0]) portal_mount();
    // the tongue piece fits in the gap above the cleats
    translate([left ? 30 : 0, 75 - tongue_bot, 0]) portal_hanger();
}

// ============================================================ dispatch =====
if      (part == "hanger")          hanger();
else if (part == "hanger_mirrored") mirror([0, 1, 0]) hanger();
else if (part == "cleat")           cleat();
else if (part == "cleat_mirrored")  mirror([0, 1, 0]) cleat();
else if (part == "foot")            foot();
else if (part == "plate")           plate();
else if (part == "assembly")        assembly();
else if (part == "portal_mount")    portal_mount();
else if (part == "portal_hanger")   portal_hanger();
else if (part == "plate_portal")    plate_portal();
else if (part == "assembly_portal") assembly(portal = true);
