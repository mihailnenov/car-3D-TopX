// =============================================================================
// Compact RC Car Electronics Board — 86 x 105 mm
// Off-board: 3x18650 pack, Pololu 37D motor, MG90S servo (labeled edge exits)
// On-board:  XT30, 15A Fuse, Power Switch, Cytron MD13S (13A), 25V Cap,
//            SparkFun BabyBuck 5V, 16V Cap, Raspberry Pi Pico 2 W (vented)
// =============================================================================

$fn = 32;

// --- Board Footprint ---
tray_x   = 86.0;
tray_y   = 105.0;
base_h   = 2.6;
wall_h   = 15.0;      // Raised to 15.0 mm so Pico 2 W clears underside pins inside rim
rim_w    = 5.5;       // Wide top rims for crisp raised labels
wall_t   = 2.4;       // Internal divider thickness
label_h  = 0.6;       // 3 layers at 0.2 mm -> clean single M600 color swap
font_fam = "Liberation Sans:style=Bold";

// --- Component Hole Patterns (verify with calipers if needed) ---
pico_hole_x    = 47.0;  // Standard Pico 2 / 2 W is 47.0 x 11.4 mm (51 x 21 mm PCB)
pico_hole_y    = 11.4;
pico_standoff  = 9.5;   // Clears ~8.5 mm pre-soldered underside header pins
pico_pin_slots = false; // Set true + lower pico_standoff to 2.5 if pins protrude below tray

md13s_hole_x   = 55.0;  // Cytron MD13S 13A (61 x 33 mm PCB)
md13s_hole_y   = 27.0;

// =============================================================================
// Helper Modules
// =============================================================================

module raised_label(txt, sz = 3.5, z = wall_h) {
    translate([0, 0, z])
        linear_extrude(height = label_h)
            text(txt, size = sz, font = font_fam, halign = "center", valign = "center");
}

module floor_label(txt, sz = 3.2) {
    translate([0, 0, base_h])
        linear_extrude(height = label_h)
            text(txt, size = sz, font = font_fam, halign = "center", valign = "center");
}

module standoff(h = 3.0, od = 4.6, id = 2.0) {
    translate([0, 0, base_h])
        difference() {
            cylinder(d = od, h = h);
            translate([0, 0, -0.5]) cylinder(d = id, h = h + 1);
        }
}

module vent_grid(cols, rows, slot_l, slot_w, pitch_x, pitch_y) {
    for (ix = [0 : cols - 1], iy = [0 : rows - 1]) {
        translate([
            (ix - (cols - 1)/2) * pitch_x,
            (iy - (rows - 1)/2) * pitch_y,
            -0.5
        ])
            hull() {
                translate([-slot_l/2 + slot_w/2, 0, 0]) cylinder(d = slot_w, h = base_h + 1);
                translate([ slot_l/2 - slot_w/2, 0, 0]) cylinder(d = slot_w, h = base_h + 1);
            }
    }
}

module cap_cradle(d = 10.6, len = 16.0, rot_z = 0) {
    rotate([0, 0, rot_z])
        translate([0, 0, base_h])
            difference() {
                translate([-len/2, -(d/2 + 1.8), 0])
                    cube([len, d + 3.6, d * 0.72]);
                translate([-len/2 - 1, 0, d/2 + 0.5])
                    rotate([0, 90, 0])
                        cylinder(d = d, h = len + 2);
                translate([-len/2 - 1, -(d * 0.41), d * 0.55])
                    cube([len + 2, d * 0.82, d]);
            }
}

module snap_channel(len, ch_w, ch_h = 6.5, fingers = 3, rot_z = 0) {
    w_t = 1.5;
    rotate([0, 0, rot_z])
        translate([0, 0, base_h]) {
            translate([0, -ch_w/2 - w_t, 0]) cube([len, w_t, ch_h]);
            translate([0,  ch_w/2,       0]) cube([len, w_t, ch_h]);
            step = len / fingers;
            for (i = [0 : fingers - 1]) {
                side = (i % 2 == 0) ? -1 : 1;
                y_pos = (side == -1) ? (-ch_w/2 - w_t) : (ch_w/2 - 1.2);
                translate([i * step + step * 0.25, y_pos, ch_h - 1.4])
                    cube([step * 0.45, w_t + 1.2, 1.4]);
            }
        }
}

module mounting_ear(x, y) {
    translate([x, y, 0])
        difference() {
            cylinder(d = 9.0, h = base_h + 1.8);
            translate([0, 0, -0.5]) cylinder(d = 3.3, h = base_h + 2.8);
        }
}

// =============================================================================
// Main Compact Board Assembly (86 x 105 mm)
// =============================================================================

module compact_electronics_board() {
    difference() {
        union() {
            // Base plate
            cube([tray_x, tray_y, base_h]);

            // Perimeter walls (5.5 mm label rims on all four edges)
            cube([tray_x, rim_w, wall_h]);                                    // Bottom rim
            translate([0, tray_y - rim_w, 0]) cube([tray_x, rim_w, wall_h]);  // Top rim
            cube([rim_w, tray_y, wall_h]);                                    // Left rim
            translate([tray_x - rim_w, 0, 0]) cube([rim_w, tray_y, wall_h]);  // Right rim

            // Horizontal 12V / Logic isolation wall (Y = 58.5..64.0)
            translate([0, 58.5, 0]) cube([tray_x, rim_w, wall_h]);

            // Vertical divider between Power Entry (left) and Logic (right)
            translate([25.5, 0, 0]) cube([wall_t, 58.5, wall_h]);

            // Divider between 5V Buck/16V Cap and Pico 2 W
            translate([25.5, 29.5, 0]) cube([tray_x - 25.5, wall_t, wall_h - 3.0]);

            // 4x external M3 mounting ears
            mounting_ear(-2.5, 16);
            mounting_ear(-2.5, tray_y - 16);
            mounting_ear(tray_x + 2.5, 16);
            mounting_ear(tray_x + 2.5, tray_y - 16);
        }

        // --- Ventilation Grids ---
        // Under Cytron MD13S (center X=36.5, Y=81.5)
        translate([36.5, 81.5, 0]) vent_grid(5, 3, 8.0, 2.2, 7.5, 5.8);
        // Under SparkFun BabyBuck (center X=40.0, Y=46.0)
        translate([40.0, 46.0, 0]) vent_grid(3, 2, 6.0, 2.0, 4.8, 5.0);
        // Under Raspberry Pi Pico 2 W (center X=54.5, Y=17.5)
        translate([54.5, 17.5, 0]) vent_grid(5, 2, 6.5, 2.2, 7.5, 5.5);

        // Optional through-floor header pin slots (only if pico_pin_slots = true)
        if (pico_pin_slots) {
            for (dy = [-8.89, 8.89])
                translate([54.5 - 26.0, 17.5 + dy - 1.6, -0.5])
                    cube([52.0, 3.2, base_h + 1]);
        }

        // --- Off-Board Wire Exit & Access Cutouts ---
        // 1. FROM 3S BATT (left edge, into XT30 bay)
        translate([-1, 43, base_h + 1.5]) cube([rim_w + 2, 10, wall_h]);
        // 2. TO 37D MOTOR (top-right edge, from MD13S terminals)
        translate([68, tray_y - rim_w - 1, base_h + 1.5]) cube([11, rim_w + 2, wall_h]);
        // 3. TO MG90S SERVO (bottom-right edge, from 5V/SIG channel)
        translate([66, -1, base_h + 1.5]) cube([10, rim_w + 2, wall_h]);
        // 4. Pico 2 W Micro-USB access cutout (right edge, centered on Y=17.5)
        translate([tray_x - rim_w - 1, 11.5, base_h + 1.0]) cube([rim_w + 2, 12, wall_h]);

        // --- Internal Inter-Zone Wire Pass-Through Notches ---
        // Power Switch -> MD13S 12V VIN (through central isolation wall)
        translate([12, 57.5, base_h + 1.5]) cube([8, rim_w + 2, wall_h]);
        // Power Switch -> 5V BabyBuck VIN
        translate([24.5, 42, base_h + 1.5]) cube([wall_t + 2, 7, wall_h]);
        // Pico GP0/GP1 -> MD13S Grove logic (through central isolation wall)
        translate([48, 57.5, base_h + 1.5]) cube([7, rim_w + 2, wall_h]);
        // 5V Buck / 16V Cap -> Pico VSYS & MG90S
        translate([68, 28.5, base_h + 1.5]) cube([8, wall_t + 2, wall_h]);
    }

    // --- Standoffs ---
    // Cytron MD13S (center X=36.5, Y=81.5)
    for (dx = [-md13s_hole_x/2, md13s_hole_x/2], dy = [-md13s_hole_y/2, md13s_hole_y/2])
        translate([36.5 + dx, 81.5 + dy, 0]) standoff(h = 3.0, od = 5.2, id = 2.2);

    // SparkFun BabyBuck 5V (center X=40.0, Y=46.0)
    translate([34, 46, 0]) standoff(h = 2.5, od = 4.2, id = 1.8);
    translate([46, 46, 0]) standoff(h = 2.5, od = 4.2, id = 1.8);

    // Raspberry Pi Pico 2 W (center X=54.5, Y=17.5 -> 47.0 x 11.4 mm hole pattern)
    for (dx = [-pico_hole_x/2, pico_hole_x/2], dy = [-pico_hole_y/2, pico_hole_y/2])
        translate([54.5 + dx, 17.5 + dy, 0]) standoff(h = pico_standoff, od = 4.4, id = 1.8);

    // --- Capacitor Cradles ---
    translate([73.0, 81.0, 0]) cap_cradle(d = 10.6, len = 16, rot_z = 90); // 25V CAP (MD13S)
    translate([63.0, 46.0, 0]) cap_cradle(d = 10.6, len = 16, rot_z = 0);  // 16V CAP (5V Buck)

    // --- Snap-In Wire Channel ---
    translate([30.5, 34.0, 0]) snap_channel(len = 22, ch_w = 3.4, ch_h = 6.0, fingers = 3, rot_z = 0);

    // --- Raised Top-Rim Labels (all at Z = wall_h -> single M600 color swap) ---
    translate([36, tray_y - rim_w/2, 0]) raised_label("MD13S 13A", 3.5);
    translate([73, tray_y - rim_w/2, 0]) raised_label("TO 37D", 3.2);
    translate([43, 58.5 + rim_w/2,   0]) raised_label("12V 18AWG  |  5V SIG", 3.3);
    translate([rim_w/2, 26,          0]) rotate([0, 0, 90])  raised_label("FROM 3S BATT", 3.3);
    translate([tray_x - rim_w/2, 81, 0]) rotate([0, 0, -90]) raised_label("25V CAP", 3.2);
    translate([tray_x - rim_w/2, 46, 0]) rotate([0, 0, -90]) raised_label("16V CAP", 3.2);
    translate([35, rim_w/2,          0]) raised_label("PICO 2 W  |  TO MG90S", 3.2);

    // --- Raised Floor Labels (solid-floor bays only) ---
    translate([15.5, 48, 0]) floor_label("XT30", 3.4);
    translate([15.5, 31, 0]) floor_label("FUSE 15A", 3.0);
    translate([15.5, 14, 0]) floor_label("PWR SW", 3.0);
    translate([40.0, 36, 0]) floor_label("5V BUCK", 3.2);
}

compact_electronics_board();
