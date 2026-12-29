// Station G3 dual-radio mounting plate
//
// Holds a B&Q Station G3 motherboard, a Raspberry Pi 3 A+ or 3 Model B in its MCU socket and
// two BQ35LORA900V1M radio boards. Radio 2 hangs past the edge of the
// motherboard, so it gets its own arm with two posts.
//
// One piece, prints without supports. If radio 2's holes don't line up on your
// boards, change r2_x and r2_y, or set sliding = true: the posts become a separate
// "bridge" that moves 1 mm before you tighten it.
// PETG or ASA, 0.4 mm nozzle, 0.2 mm layers, flat side down.
// Test fit: the 3 A+ plate was printed and fits. The 3 Model B plate has not been printed yet.
//
// Export:  openscad -o plate.stl  -D "part=\"plate\""  station-g3-dual-radio-plate.scad
//          add  -D "pi=\"3b\""  for the Raspberry Pi 3 Model B
//
// Frame: origin is the middle of the motherboard's width, on top of the plate.
//   X = along the motherboard, radio 1 antenna end is +X, Pi end is -X
//   Y = across it, radio 2 side is +Y
//   Z = up, 0 is the top face of the plate
//
// Every size below was measured from real boards. "Photo" values come from
// scaled photographs and are good to about 0.5 mm.

part = "assembly";      // [plate, bridge, assembly]
pi = "3a+";             // [3a+, 3b]
sliding = false;        // true makes the radio 2 posts a separate, adjustable part

/* [Boards] */
mb_x0 = -57;            // motherboard, Pi end (photo)
mb_x1 = 56;             // motherboard, antenna end (photo)
mb_w  = 66;             // motherboard width (photo)
pcb_t = 1.6;            // board thickness (calipers)
gap_under = pi == "3b" ? 7.0 : 5.0;   // space under the motherboard; the 3B's USB ports hang lower
corner = [52.8, 29];    // free corner hole of the motherboard (photo)

pi_far = [-78.8, 29];   // the two Pi holes past the motherboard, +/- Y (Pi drawing)
pi_gap = 7.0;           // motherboard top to Pi underside
// The 3B is 20 mm longer. Its USB and Ethernet jacks hang down past the motherboard, so the
// plate stops short of them and one mounting tab moves. (Pi 3B drawing)
pi3b_y = 32.6;          // plate edge beside the Ethernet jack, which starts at 33.2
pi3b_x = -25.5;         // and past the last USB jack, which ends at -27.9

r2_x   = [17.4, 44.4];  // radio 2 outer holes, along X (photo, 27.0 apart)
r2_y   = 99.6;          // radio 2 outer holes, across (photo)
r2_gap = 11.8;          // motherboard top to radio 2 underside (calipers)

/* [Plate] */
base_t = 3.2;           // plate thickness
edge   = 3;             // plate past the board edge
pad_t  = 2.4;           // raised pad under the bridge (sliding only)
hook_lip = 1.6;         // how far the two hooks reach over the board
fit    = 0.3;           // clearance around the board
lip_fit = 0.15;         // clearance above it, under the hooks
slot_w = 4.6;           // mounting slots, M4 or #8
slot_l = 11;

/* [Screws] */
m3_pilot = 2.6;         // M3 cutting its own thread in plastic
m25_pilot = 2.1;        // M2.5 cutting its own thread in plastic
adjust_d = 5.2;         // oversize hole, lets the bridge move 1 mm any way
washer_d = 10;          // recess for an M3 screw head and washer
washer_h = 2.6;

/* [Hidden] */
$fn = 64;
e = 0.01;
board_top = gap_under + pcb_t;
r2_under  = board_top + r2_gap - 0.2;      // a hair low, so the posts never push the board up
y_edge = mb_w / 2;
lugs = [[-91, -22, 0], [-91, 22, 0], [64, 14, 0], pi == "3b" ? [-10, 62, 0] : [-38, 44, 90], [2, 95, 0], [60, 95, 0]];

module rrect(x0, x1, y0, y1, r) {
    hull() for (x = [x0 + r, x1 - r], y = [y0 + r, y1 - r]) translate([x, y]) circle(r);
}
module slot2d(l, w, a) rotate(a) hull() for (s = [-1, 1]) translate([0, s * (l - w) / 2]) circle(d = w);

// ---------------------------------------------------------------- plate
module outline() {
    c = pi == "3b" ? 2 : 0;                    // soft outside corners where the 3B cut is
    offset(r = c) offset(delta = -c) offset(r = -5) offset(r = 5) difference() { // soft inside corners
      union() {
        rrect(-85, mb_x1 + edge, -y_edge - edge, y_edge + edge, 6);
        rrect(8, 54, 0, 107, 6);                // arm for radio 2
        polygon([[-24, y_edge], [9, y_edge], [9, 68]]);   // brace between them
        for (l = lugs) hull() {
            translate([l[0], l[1]]) slot2d(slot_l + 9, slot_w + 9, l[2]);
            translate([l[0] < -80 ? -80 : l[0] > 55 ? 50 : l[0] < -20 ? l[0] : l[0] + 14,
                       l[0] < -20 && l[0] > -80 ? 28 : l[1]]) slot2d(slot_l + 9, slot_w + 9, l[2]);
        }
      }
      if (pi == "3b") translate([-200, pi3b_y]) square([200 + pi3b_x, 100]);
    }
}
// places that must stay solid
module solid_zones() {
    translate(corner) circle(10);
    for (s = [-1, 1]) { translate([-52.8, s * 29]) circle(9); translate([pi_far[0], s * 29]) circle(9); }
    for (x = [43, -20]) translate([x, -y_edge]) square([20, 22], center = true);
    translate([5, y_edge]) square([20, 14], center = true);
    translate([mb_x1, -14]) square([22, 18], center = true);
    for (x = r2_x) translate([x, r2_y]) circle(13);
    for (l = lugs) translate([l[0], l[1]]) circle(13);
    translate([-1, 44]) square([18, 18], center = true);
    translate([-68, 0]) square([13, 52], center = true);
}
module vents() {                                // airflow under the boards, less plastic
    d = 11; p = d + 3.4;
    offset(r = 3) offset(delta = -3) difference() {          // drops slivers, rounds corners
        intersection() {
            for (i = [-9 : 9], j = [-4 : 9])
                translate([i * p * 0.866, j * p + (i % 2 == 0 ? 0 : p / 2)]) circle(d = d, $fn = 6);
            offset(r = -6) outline();
        }
        solid_zones();
    }
}
// Hook the motherboard slides under. The lip slopes up at 45 degrees, so it needs no support.
module hook(x, len = 10) {
    y0 = -y_edge - fit;
    translate([x - len / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(len)
        polygon([[y0 - 2.7, -e], [y0 + 3.3, -e], [y0 + 3.3, gap_under], [y0, gap_under], [y0, board_top + lip_fit],
                 [y0 + hook_lip, board_top + lip_fit + hook_lip], [y0 + hook_lip, board_top + lip_fit + hook_lip + 1.2],
                 [y0 + hook_lip - 0.8, board_top + lip_fit + hook_lip + 2], [y0 - 2.7, board_top + lip_fit + hook_lip + 2]]);
}
module post(p, h, d, foot, foot_h) translate([p[0], p[1], -e]) {
    cylinder(d = d, h = h + e);
    cylinder(d1 = foot, d2 = d, h = foot_h);
}
module pilot(p, h, d, depth) translate([p[0], p[1], h - depth]) cylinder(d = d, h = depth + 1);

module plate() {
    difference() {
        union() {
            translate([0, 0, -base_t]) linear_extrude(base_t) difference() { outline(); vents(); }
            post(corner, gap_under, 8, 11, 3);
            difference() {
                for (s = [-1, 1]) {
                    post([-52.8, s * 29], gap_under, 7, 10, 3);                         // rests, no screw
                    post([pi_far[0], s * pi_far[1]], board_top + pi_gap, 6.2, 10, 4.5); // far end of the Pi
                }
                if (pi == "3b") translate([-100, pi3b_y - 0.05, -1]) cube([100, 20, 40]);   // feet stop at the plate edge
            }
            hook(43); hook(-20);
            translate([0, 30, -e]) cube([10, 3, gap_under + e]);                   // rest, middle of the +Y edge
            translate([mb_x1 - 3.5, -19, -e]) cube([3.5 + fit + 2.4, 10, gap_under + e]);          // end stop
            translate([mb_x1 + fit, -19, -e]) cube([2.4, 10, board_top + e]);
            if (sliding) translate([0, 0, -e]) linear_extrude(pad_t + e)
                hull() for (x = r2_x) translate([x, r2_y]) circle(d = 13);          // bridge pad
            else translate([0, 0, -e]) r2_posts(r2_under + e);
        }
        pilot(corner, gap_under, m3_pilot, gap_under + base_t - 1);
        for (s = [-1, 1]) pilot([pi_far[0], s * pi_far[1]], board_top + pi_gap, m25_pilot, 9);
        if (!sliding) for (x = r2_x) pilot([x, r2_y], r2_under, m3_pilot, 10);
        if (sliding) for (x = r2_x) translate([x, r2_y, -base_t - e]) {
            cylinder(d = adjust_d, h = 20);
            cylinder(d = washer_d, h = washer_h + e);
            // one bridged layer so the ceiling of the recess prints cleanly
            translate([0, 0, washer_h]) intersection() {
                cylinder(d = washer_d, h = 0.25);
                cube([adjust_d, washer_d, 1], center = true);
            }
        }
        for (l = lugs) translate([l[0], l[1], -base_t - 1]) linear_extrude(base_t + 2) slot2d(slot_l, slot_w, l[2]);
        for (y = [40.5, 48]) translate([-4, y, -base_t - 1]) linear_extrude(base_t + 2)     // cable ties
            rrect(0, 7, -1.1, 1.1, 1);
        translate([-68, 0, -0.6]) linear_extrude(1) rotate(-90)
            text("NWIMesh.net", size = 6.5, halign = "center", valign = "center", font = "Liberation Sans:style=Bold");
    }
}

// ---------------------------------------------------------------- radio 2 support
module r2_posts(h) {
    for (x = r2_x) translate([x, r2_y, 0]) {
        cylinder(d = 7.2, h = h);
        cylinder(d1 = 12, d2 = 7.2, h = 7);
    }
    translate([r2_x[0], r2_y - 3, 0]) cube([r2_x[1] - r2_x[0], 6, 4]);              // stays clear of the SMA jack
}
bridge_h = r2_under - pad_t;
module bridge() {
    difference() {
        r2_posts(bridge_h);
        for (x = r2_x) translate([x, r2_y, 0]) {
            translate([0, 0, bridge_h - 7.5]) cylinder(d = m3_pilot, h = 8);
            translate([0, 0, -1]) cylinder(d = m3_pilot, h = 8);
        }
    }
}

// ---------------------------------------------------------------- boards, for the picture only
module radio() {        // hole line at x = 0, board runs toward -X
    color("#202024") difference() {
        translate([-76.5, -17.3, 0]) cube([80, 34.6, pcb_t]);
        for (s = [-1, 1]) translate([0, s * 13.5, -1]) cylinder(d = 3.3, h = 4);
    }
    color("#c9ccd0") translate([-51, -16, pcb_t]) for (i = [0 : 8]) translate([0, i * 3.6, 0]) cube([33, 1.6, 11]);
    color("#c9ccd0") translate([-51, -16, pcb_t]) cube([33, 32, 3]);
    color("#d4a937") { translate([2.5, -3.2, -2.4]) cube([2, 6.4, 6.4]); translate([4, 0, 0.8]) rotate([0, 90, 0]) cylinder(d = 6.2, h = 10); }
}
module boards() {
    color("#17171a") translate([mb_x0, -y_edge, gap_under]) cube([mb_x1 - mb_x0, mb_w, pcb_t]);
    translate([0, 0, board_top]) {
        color("#2e8b57") translate([-82.3, -32.5, pi_gap]) cube([56, pi == "3b" ? 85 : 65, 1.4]);
        color("#111") translate([-32.3, -25.4, 0]) cube([5, 50.8, pi_gap]);
        if (pi == "3b") color("#b8bcc2") {
            for (x = [-42.7, -60.7]) translate([x, 36.8, pi_gap - 16]) cube([14.8, 17.6, 16]);  // USB-A, two high
            translate([-79.8, 33.2, pi_gap - 13.5]) cube([15.3, 21.3, 13.5]);                   // Ethernet
        }
        else color("#b8bcc2") translate([-64.3, 21, pi_gap - 7]) cube([13.2, 14.5, 7]);         // USB-A
        color("#b8bcc2") translate([-82.8, -8, pi_gap - 6.5]) cube([11.5, 15, 6.5]);            // HDMI
        color("#111") translate([-22, 21, 0]) cube([9, 12, 11]);                                // DC jack
        color("#b8bcc2") translate([-8, 26, 0]) cube([9, 7.4, 3.2]);                            // USB-C
        color("#111") translate([18, 25.6, 0]) cube([26, 5, r2_gap]);                           // radio 2 socket
        color("#111") translate([-24, -28, 0]) cube([5, 26, r2_gap]);
        color("white") for (y = [-29, -2]) translate([52.8, y, 0]) cylinder(d = 5.5, h = r2_gap, $fn = 6);
        translate([52.8, -15.5, r2_gap]) radio();
        translate([30.9, r2_y, r2_gap]) rotate(90) radio();
    }
}

if (part == "plate") translate([0, 0, base_t]) plate();
else if (part == "bridge") translate([-30.9, -r2_y, 0]) bridge();
else { color("#d92b2b") plate(); if (sliding) color("#e0b43a") translate([0, 0, pad_t]) bridge(); boards(); }
