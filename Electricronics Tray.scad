// =============================================================================
// Compact RC Car Electronics Board — 82 x 95 mm (3 mm walls, engraved inside labels)
// Off-board: 3x18650 pack, Pololu 37D motor, MG90S servo (labeled edge exits)
// On-board:  XT30, 15A Fuse, Power Switch, Cytron MD13S (13A), 25V Cap,
//            SparkFun BabyBuck 5V, 16V Cap, Raspberry Pi Pico 2 W (vented)
// =============================================================================

$fn = 32;

// --- Board Footprint ---
tray_x        = 82.0;  // Compact width (-4 mm tray, -13 mm overall without side ears)
tray_y        = 95.0;  // Compact length (-10 mm shorter)
base_h        = 2.6;
wall_h        = 15.0;  // Clears Pico 2 W underside pins inside rim
rim_w         = 3.0;   // Thin 3.0 mm outer & isolation walls
wall_t        = 2.0;   // Internal divider thickness
engrave_d     = 0.6;   // Depth of inside-wall engraved labels (leaves 2.4 mm solid wall)
floor_eng_d   = 0.5;   // Depth of floor engraved labels (keeps tray floor completely flat)
mount_hole_d  = 3.2;   // 4x internal M3 (3 mm) mounting through-holes
mount_csink_d = 5.5;   // Flush 90° countersink so M3 heads sit flush with Z = base_h
font_fam      = "Liberation Sans:style=Bold";

// --- Component Hole Patterns (verify with calipers if needed) ---
pico_hole_x    = 47.0;  // Standard Pico 2 / 2 W is 47.0 x 11.4 mm (51 x 21 mm PCB)
pico_hole_y    = 11.4;
pico_standoff  = 5.0;   // Clears 5.0 mm underside debug connector (pins mounted UP)
pico_pin_slots = false; // Set true + lower pico_standoff to 2.5 if pins protrude below tray

md13s_hole_x   = 55.0;  // Cytron MD13S 13A (61 x 33 mm PCB)
md13s_hole_y   = 27.0;

// --- Snap-In Cable Channels (sized for ~1.35 mm OD wires, support-free 45° bumps) ---
wire_d        = 1.35; // Nominal cable outer diameter (mm)
ch_lane_w     = 1.55; // Inner lane width (wire_d + 0.20 mm comfortable seat)
ch_bump_d     = 0.42; // Staggered 45° retention bump protrusion (throat = 1.13 mm ≈ 84% of wire_d)
ch_wall_t     = 1.20; // Outer wall thickness (3 perimeters on 0.4 mm nozzle)
ch_div_t      = 1.10; // Divider wall between adjacent lanes
ch_h          = 3.60; // Channel height above tray floor (Z = 2.6..6.2 mm)
ch_bump_step  = 2.80; // Alternating half-pitch along channel (left/right every 2.8 mm)
ch_bump_len   = 2.20; // Length of each 45° retention bump along channel

// =============================================================================
// Helper Modules
// =============================================================================

// Engraved label on an inner vertical wall face (use inside difference()).
// rz = 0: North wall (-Y), 180: South wall (+Y), -90: East wall (-X), 90: West wall (+X)
module wall_label_engrave(txt, sz = 2.2, rz = 0, depth = engrave_d) {
    rotate([90, 0, rz])
        translate([0, 0, -depth])
            linear_extrude(height = depth + 0.2)
                text(txt, size = sz, font = font_fam, halign = "center", valign = "center");
}

// Engraved label on the tray floor (use inside difference()).
module floor_label_engrave(txt, sz = 2.1, depth = floor_eng_d) {
    translate([0, 0, base_h - depth])
        linear_extrude(height = depth + 0.2)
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
                translate([-len/2, -(d/2 + 1.4), 0])
                    cube([len, d + 2.8, d * 0.72]);
                translate([-len/2 - 1, 0, d/2 + 0.5])
                    rotate([0, 90, 0])
                        cylinder(d = d, h = len + 2);
                translate([-len/2 - 1, -(d * 0.41), d * 0.55])
                    cube([len + 2, d * 0.82, d]);
            }
}

// Multi-lane snap-in cable channel centered at (0, 0), running along local X.
// Uses staggered 45° bevelled bumps so ~1.35 mm wires snap in firmly and print support-free.
module cable_channel(len, lanes = 2, rot_z = 0) {
    tot_w   = 2 * ch_wall_t + lanes * ch_lane_w + (lanes - 1) * ch_div_t;
    n_bumps = max(2, floor((len - 1.0) / ch_bump_step));
    x_start = -(n_bumps - 1) * ch_bump_step / 2;

    rotate([0, 0, rot_z])
        translate([0, 0, base_h]) {
            // Outer side walls (embedded 0.2 mm into floor for clean union)
            translate([-len/2, -tot_w/2, -0.2])
                cube([len, ch_wall_t, ch_h + 0.2]);
            translate([-len/2, tot_w/2 - ch_wall_t, -0.2])
                cube([len, ch_wall_t, ch_h + 0.2]);

            // Internal lane dividers
            if (lanes > 1)
                for (l = [1 : lanes - 1]) {
                    y_div = -tot_w/2 + ch_wall_t + l * ch_lane_w + (l - 1) * ch_div_t;
                    translate([-len/2, y_div, -0.2])
                        cube([len, ch_div_t, ch_h + 0.2]);
                }

            // Staggered 45° retention bumps per lane (45° bottom slope, grip flat, 45° top V-funnel)
            for (l = [0 : lanes - 1]) {
                y_l0 = -tot_w/2 + ch_wall_t + l * (ch_lane_w + ch_div_t);
                y_l1 = y_l0 + ch_lane_w;
                for (k = [0 : n_bumps - 1]) {
                    side   = ((k + l) % 2 == 0) ? -1 : 1;
                    x_pos  = x_start + k * ch_bump_step;
                    y_wall = (side == -1) ? y_l0 : y_l1;
                    inward = -side; // +1 from bottom wall (y_l0), -1 from top wall (y_l1)

                    translate([x_pos, y_wall, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = ch_bump_len, center = true)
                            polygon([
                                [-0.20 * inward,      1.35],
                                [ 0.00,               1.35],
                                [ ch_bump_d * inward, 1.35 + ch_bump_d],
                                [ ch_bump_d * inward, 2.55],
                                [ 0.00,               2.55 + ch_bump_d],
                                [-0.20 * inward,      2.55 + ch_bump_d]
                            ]);
                }
            }
        }
}

// =============================================================================
// Main Compact Board Assembly (82 x 95 mm, 3 mm walls, no side ears)
// =============================================================================

module compact_electronics_board() {
    difference() {
        union() {
            // Base plate
            cube([tray_x, tray_y, base_h]);

            // Perimeter walls (thin 3.0 mm walls on all four edges)
            cube([tray_x, rim_w, wall_h]);                                    // Bottom rim
            translate([0, tray_y - rim_w, 0]) cube([tray_x, rim_w, wall_h]);  // Top rim
            cube([rim_w, tray_y, wall_h]);                                    // Left rim
            translate([tray_x - rim_w, 0, 0]) cube([rim_w, tray_y, wall_h]);  // Right rim

            // Horizontal 12V / Logic isolation wall (Y = 54.0..57.0, 3.0 mm thick)
            translate([0, 54.0, 0]) cube([tray_x, rim_w, wall_h]);

            // Vertical divider between Power Entry (left) and Logic (right) (X = 23.0..25.0)
            translate([23.0, 0, 0]) cube([wall_t, 54.0, wall_h]);

            // Divider between 5V Buck/16V Cap and Pico 2 W (Y = 26.0..28.0)
            translate([23.0, 26.0, 0]) cube([tray_x - 23.0, wall_t, wall_h - 3.0]);
        }

        // --- 4x Internal 3 mm (Ø3.2 mm) Flush-Countersunk Mounting Holes (40 x 80 mm grid) ---
        for (p = [[13.0, 7.0], [53.0, 7.0], [13.0, 87.0], [53.0, 87.0]]) {
            translate([p[0], p[1], -0.5])
                cylinder(d = mount_hole_d, h = base_h + 1.0);
            translate([p[0], p[1], base_h - 1.15])
                cylinder(d1 = mount_hole_d, d2 = mount_csink_d, h = 1.20);
        }

        // --- Ventilation Grids ---
        // Under Cytron MD13S (center X=34.0, Y=74.5 -> 3 smooth straight slots, zero bumps)
        translate([34.0, 74.5, 0]) vent_grid(1, 3, 38.0, 2.2, 1.0, 5.8);
        // Under SparkFun BabyBuck (center X=36.5, Y=42.5 -> 2 smooth straight slots, zero bumps)
        translate([36.5, 42.5, 0]) vent_grid(1, 2, 14.0, 2.0, 1.0, 7.0);
        // Under Raspberry Pi Pico 2 W (center X=52.5, Y=14.5)
        translate([52.5, 14.5, 0]) vent_grid(5, 2, 6.5, 2.2, 7.5, 5.5);

        // Optional through-floor header pin slots (only if pico_pin_slots = true)
        if (pico_pin_slots) {
            for (dy = [-8.89, 8.89])
                translate([52.5 - 26.0, 14.5 + dy - 1.6, -0.5])
                    cube([52.0, 3.2, base_h + 1]);
        }

        // --- Off-Board Wire Exit & Access Cutouts (flush with tray floor base_h) ---
        // 1. FROM 3S BATT (left edge, into XT30 bay)
        translate([-1, 39.0, base_h]) cube([rim_w + 2, 10.0, wall_h]);
        // 2. TO 37D MOTOR (top-right edge, aligned with CH6)
        translate([67.5, tray_y - rim_w - 1, base_h]) cube([9.0, rim_w + 2, wall_h]);
        // 3. TO MG90S SERVO (bottom-right edge, from 5V/SIG channel)
        translate([64.0, -1, base_h]) cube([10.0, rim_w + 2, wall_h]);
        // 4. Pico 2 W Micro-USB access cutout (right edge, exactly 8.0 mm wide centered on Y=14.5)
        translate([tray_x - rim_w - 1, 10.5, base_h + 1.0]) cube([rim_w + 2, 8.0, wall_h]);

        // --- Internal Inter-Zone Wire Pass-Through Notches (aligned with cable channels) ---
        // Power Switch -> MD13S 12V VIN (aligned with CH2 through central isolation wall)
        translate([15.5, 53.0, base_h]) cube([7.5, rim_w + 2, wall_h]);
        // Power Switch -> 5V BabyBuck VIN
        translate([22.0, 38.5, base_h]) cube([wall_t + 2, 7.0, wall_h]);
        // Pico GP0/GP1/GND -> MD13S Grove logic (aligned with CH3 through central isolation wall)
        translate([45.1, 53.0, base_h]) cube([9.3, rim_w + 2, wall_h]);
        // Pico GP0/GP1/GND -> CH3 entry (through Buck/Pico divider)
        translate([45.1, 25.0, base_h]) cube([9.3, wall_t + 2, wall_h]);
        // 5V Buck / CH5 -> Pico VSYS & MG90S (aligned with CH5)
        translate([71.0, 25.0, base_h]) cube([7.5, wall_t + 2, wall_h]);

        // --- Engraved Inside-Wall Labels (0.6 mm deep into 3.0 mm solid wall sections) ---
        // Top rim North inner face (Y = 92.0, faces -Y)
        translate([28.0, tray_y - rim_w, 10.8]) wall_label_engrave("MD13S 13A", 2.4, rz = 0);
        translate([57.5, tray_y - rim_w, 10.8]) wall_label_engrave("TO 37D",    2.2, rz = 0);
        // Iso wall MD13S-side South inner face (Y = 57.0, faces +Y)
        translate([34.0, 57.0, 10.8])           wall_label_engrave("12V POWER", 2.1, rz = 180);
        // Iso wall Buck-side North inner face (Y = 54.0, faces -Y)
        translate([35.0, 54.0, 10.8])           wall_label_engrave("5V BUCK",   2.2, rz = 0);
        translate([66.5, 54.0, 10.8])           wall_label_engrave("16V CAP",   2.2, rz = 0);
        // Right rim East inner face (X = 79.0, faces -X)
        translate([tray_x - rim_w, 74.5, 11.2]) wall_label_engrave("25V CAP",   2.3, rz = -90);
        translate([tray_x - rim_w, 41.0, 10.8]) wall_label_engrave("5V BUS",    2.2, rz = -90);
        // Left rim West inner face (X = 3.0, faces +X)
        translate([rim_w, 21.0, 10.8])          wall_label_engrave("SW | FUSE | 3S", 2.1, rz = 90);
        // Bottom rim South inner face (Y = 3.0, faces +Y)
        translate([44.5, rim_w, 10.8])          wall_label_engrave("PICO 2 W",  2.3, rz = 180);
        translate([13.0, rim_w, 10.8])          wall_label_engrave("PWR",       2.2, rz = 180);

        // --- Engraved Floor Labels (0.5 mm deep into floor, clear of channels & holes) ---
        translate([9.5,  44.0, 0]) floor_label_engrave("XT30",     2.1);
        translate([9.5,  28.5, 0]) floor_label_engrave("FUSE 15A", 2.0);
        translate([9.5,  13.5, 0]) floor_label_engrave("PWR SW",   2.0);
        translate([36.5, 32.8, 0]) floor_label_engrave("5V BUCK",  2.1);
    }

    // --- Standoffs ---
    // Cytron MD13S (center X=34.0, Y=74.5)
    for (dx = [-md13s_hole_x/2, md13s_hole_x/2], dy = [-md13s_hole_y/2, md13s_hole_y/2])
        translate([34.0 + dx, 74.5 + dy, 0]) standoff(h = 3.0, od = 5.2, id = 2.2);

    // SparkFun BabyBuck 5V (center X=36.5, Y=42.5)
    translate([30.5, 42.5, 0]) standoff(h = 2.5, od = 4.2, id = 1.8);
    translate([42.5, 42.5, 0]) standoff(h = 2.5, od = 4.2, id = 1.8);

    // Raspberry Pi Pico 2 W (center X=52.5, Y=14.5 -> 47.0 x 11.4 mm hole pattern)
    for (dx = [-pico_hole_x/2, pico_hole_x/2], dy = [-pico_hole_y/2, pico_hole_y/2])
        translate([52.5 + dx, 14.5 + dy, 0]) standoff(h = pico_standoff, od = 4.4, id = 1.8);

    // --- Capacitor Cradles ---
    translate([72.0, 74.5, 0]) cap_cradle(d = 10.6, len = 16, rot_z = 90); // 25V CAP (MD13S)
    translate([62.5, 42.5, 0]) cap_cradle(d = 10.6, len = 16, rot_z = 0);  // 16V CAP (5V Buck)

    // --- Snap-In Cable Channels (Ø1.35 mm cables, staggered 45° retention bumps) ---
    translate([19.30, 26.50, 0]) cable_channel(len = 21.0, lanes = 2, rot_z = 90); // CH1: Power bus lower (PWR SW -> Fuse/XT30)
    translate([19.30, 49.80, 0]) cable_channel(len =  7.5, lanes = 2, rot_z = 90); // CH2: Power bus upper (XT30 -> PASS 1 MD13S)
    translate([49.75, 41.20, 0]) cable_channel(len = 22.5, lanes = 3, rot_z = 90); // CH3: Pico GP0/GP1/GND -> PASS 3 MD13S
    translate([62.50, 31.80, 0]) cable_channel(len = 15.0, lanes = 2, rot_z =  0); // CH4: 5V Buck / 16V Cap -> right 5V bus
    translate([75.00, 41.50, 0]) cable_channel(len = 21.0, lanes = 2, rot_z = 90); // CH5: Right 5V+GND bus -> PASS 4 Pico/MG90S
    translate([72.00, 87.30, 0]) cable_channel(len =  8.0, lanes = 2, rot_z = 90); // CH6: MD13S M+/M- -> EXIT 2 TO 37D MOTOR
    translate([72.00, 61.80, 0]) cable_channel(len =  7.5, lanes = 2, rot_z = 90); // CH7: 12V VIN/GND -> 25V CAP cradle
}

compact_electronics_board();
