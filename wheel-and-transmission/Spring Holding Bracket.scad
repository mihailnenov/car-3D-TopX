// ==========================================
// Spring Holding Bracket
// (25mm Total Console, R5 Semicircle End, Ø2.4x2mm Pin & M3 Holes)
// ==========================================
$fn = 120;

// --- Primary Dimensions (from sketch) ---
total_length = 28.5;    // Overall length (X)
thickness    = 6.6;     // Main bracket thickness (Z)
arm_wall     = 4.7;     // Wall thickness of both top & bottom legs
bearing_d    = 16.0;    // Bearing outer diameter (add ~0.2mm for fit if needed)
cutout_depth = 17.5;    // Distance from right edge to back of bearing seat
barb_drop    = 0.5;     // Retention lip inward on EACH arm (16 - 2*0.5 = 15 mm slot)
top_length   = 24.5;    // Clear flat length in front of the console shoulder
fit_clr      = 0.20;    // Per-side sliding clearance (+0.40 mm on inside bore & slot width)

// --- Centered 90° Console Shoulder (at X = 0, Y = 0) ---
bracket_rear            = false; // false = front 25mm console + pin; true = rear short semicircle
console_total_h         = 25.0; // Total height including bracket thickness (7 + 18 = 25 mm)
console_end_d           = 10.0; // Diameter of the semicircular end (also console width along Y)
rear_console_total_h    = thickness + console_end_d / 2; // 11.6 mm: short semicircle to hold spring bed
shoulder_thick          = total_length - top_length; // 28 - 25 = 3.0 mm (along X)
shoulder_side_fillet_r  = 6.2;  // Radius of the side transitions along Y
shoulder_front_fillet_r = 6.0;  // Radius of the front transition along +X
fillet_steps            = 24;   // Smoothness of the 3D blended transition

// --- Circular Pin at Center of Semicircle ---
pin_d        = 2.4;     // Diameter of the circular protrusion
pin_len      = 2.0;     // Exact protrusion length sticking out (+X)

// --- M3 Thread Holes (into the narrow 6.5 x 7 mm leg ends) ---
hole_d         = 2.5;   // ~2.5mm tap hole for M3 thread
hole_depth     = 10.0;  // Depth of the tapped hole into each leg
hole_from_side = 2.85;  // Distance from outer side edge (Y = ±14.5) to hole center

// --- Top Center Nest for Separately Printed Spring Bed ---
nest_d          = 8.2;    // Diameter of round nest
nest_depth      = 1.0;    // Pocket depth from top face (X = 0 -> +X)
nest_z          = 5.0;    // Center of Ø8 nest along Z (1.0 mm wall at Z=0, inside console root)
nest_hole_d     = 2.5;    // Exact 2.5 mm M3 tap hole centered in the nest
nest_hole_depth = 12.0;   // Depth into the 10 mm solid bridge above bearing seat

// --- Rounding / Printability ---
tip_fillet_r = 1.5;     // Rounds the clip tips & outer corners

// --- Derived Dimensions ---
bearing_r      = bearing_d / 2;
total_height   = bearing_d + 2 * arm_wall;                // 16 + 13 = 29 mm
bearing_cx     = total_length - cutout_depth + bearing_r; // 28 - 18 + 8 = 18 mm
entry_width    = bearing_d - 2 * barb_drop;               // 16 - 1 = 15 mm opening
cutout_r       = bearing_r + fit_clr;
cutout_entry_w = entry_width + 2 * fit_clr;
hole_y         = total_height / 2 - hole_from_side;       // 14.5 - 2.85 = 11.65 mm
hole_z         = thickness / 2;                           // 3.5 mm (centered in 7mm thickness)

shoulder_h    = console_total_h - thickness;             // 25 - 7 = 18 mm above bracket
console_end_r = console_end_d / 2;                       // 5.0 mm radius
shoulder_w    = console_end_d;                           // 10.0 mm width to match Ø10 semicircle
pin_z         = console_total_h - console_end_r;         // 25 - 5 = 20.0 mm (center of circle)

function spring_bracket_param(key) =
    let (t = [
        ["bearing_cx", bearing_cx],
        ["thickness", thickness],
        ["total_length", total_length],
        ["pin_z", pin_z],
        ["shoulder_thick", shoulder_thick],
        ["nest_depth", nest_depth],
        ["nest_z", nest_z]
    ], i = search([key], t)[0])
    assert(is_num(i), str("spring_bracket_param: unknown key ", key))
    t[i][1];

// ==========================================
// Helper: Circular Fillet Offset at Height z
// ==========================================
function fillet_offset(z, r) =
    (z < r) ? (r - sqrt(max(0, r * r - (r - z) * (r - z)))) : 0;

// ==========================================
// Module: Console Shoulder + Semicircle + Pin
// ==========================================
module console_shoulder() {
    straight_top = shoulder_h - console_end_r; // 18 - 5 = 13 mm above bracket (Z = 20 mm)
    r_side  = min(shoulder_side_fillet_r, straight_top);
    r_front = min(shoulder_front_fillet_r, straight_top);
    r_max   = max(r_side, r_front);
    eps     = 0.01;

    union() {
        translate([0, 0, thickness]) {
            // 1. Blended 3D fillet zone (from z = 0 to r_max)
            for (i = [0 : fillet_steps - 1]) {
                z0 = r_max * i / fillet_steps;
                z1 = r_max * (i + 1) / fillet_steps;

                dx0 = fillet_offset(z0, r_front);
                dy0 = fillet_offset(z0, r_side);
                dx1 = fillet_offset(z1, r_front);
                dy1 = fillet_offset(z1, r_side);

                hull() {
                    translate([0, -(shoulder_w / 2 + dy0), z0])
                        cube([shoulder_thick + dx0, shoulder_w + 2 * dy0, eps]);
                    translate([0, -(shoulder_w / 2 + dy1), z1])
                        cube([shoulder_thick + dx1, shoulder_w + 2 * dy1, eps]);
                }
            }

            // 2. Small overlap into the base for a clean manifold union
            translate([0, -(shoulder_w / 2 + r_side), -0.1])
                cube([shoulder_thick + r_front, shoulder_w + 2 * r_side, 0.1 + eps]);

            // 3. Straight section up to the center of the Ø10 semicircle
            if (straight_top > r_max) {
                translate([0, -shoulder_w / 2, r_max])
                    cube([shoulder_thick, shoulder_w, straight_top - r_max]);
            }

            // 4. Semicircular Ø10 mm end (center at z = straight_top, i.e. global Z = 20 mm)
            translate([0, 0, straight_top])
                rotate([0, 90, 0])
                    cylinder(d = console_end_d, h = shoulder_thick);
        }

        // 5. Circular Ø2.4 mm pin sticking out exactly 2.0 mm (+X)
        translate([shoulder_thick - 0.5, 0, pin_z])
            rotate([0, 90, 0])
                cylinder(d = pin_d, h = pin_len + 0.5);
    }
}

module rear_console_shoulder() {
    r_side_rear  = min(4.0, console_end_r);
    r_front_rear = min(4.0, console_end_r);
    r_max        = max(r_side_rear, r_front_rear);
    eps          = 0.01;

    translate([0, 0, thickness]) {
        // 1. Blended 3D fillet zone curving into the R5 semicircular end
        for (i = [0 : fillet_steps - 1]) {
            z0 = r_max * i / fillet_steps;
            z1 = r_max * (i + 1) / fillet_steps;

            dx0 = fillet_offset(z0, r_front_rear);
            dx1 = fillet_offset(z1, r_front_rear);
            w0  = sqrt(max(0, console_end_r * console_end_r - z0 * z0)) + fillet_offset(z0, r_side_rear);
            w1  = sqrt(max(0, console_end_r * console_end_r - z1 * z1)) + fillet_offset(z1, r_side_rear);

            hull() {
                translate([0, -w0, z0])
                    cube([shoulder_thick + dx0, 2 * w0, eps]);
                translate([0, -w1, z1])
                    cube([shoulder_thick + dx1, 2 * w1, eps]);
            }
        }

        // 2. Small overlap into the base for a clean manifold union
        translate([0, -(console_end_r + r_side_rear), -0.1])
            cube([shoulder_thick + r_front_rear, 2 * (console_end_r + r_side_rear), 0.1 + eps]);

        // 3. Semicircular Ø10 mm end centered at Z = thickness (protrudes +5.0 mm, no pin)
        intersection() {
            rotate([0, 90, 0])
                cylinder(d = console_end_d, h = shoulder_thick);
            translate([-1, -console_end_r - 1, -0.1])
                cube([shoulder_thick + 2, console_end_d + 2, console_end_r + 1]);
        }
    }
}

// ==========================================
// 3D Model
// ==========================================
module spring_holding_bracket(is_rear = false) {
    difference() {
        union() {
            // 1. Main extruded symmetric bracket (Z = 0 to 7)
            linear_extrude(height = thickness, convexity = 10) {
                offset(r = tip_fillet_r)
                offset(r = -tip_fillet_r)
                difference() {
                    translate([0, -total_height / 2])
                        square([total_length, total_height]);

                    union() {
                        translate([bearing_cx, 0])
                            circle(r = cutout_r);

                        translate([bearing_cx, -cutout_entry_w / 2])
                            square([total_length - bearing_cx + 1, cutout_entry_w]);
                    }
                }
            }

            // 2. Console shoulder with 3D fillet, Ø10 semicircle end (+ pin on front only)
            if (is_rear)
                rear_console_shoulder();
            else
                console_shoulder();
        }

        // 3. Horizontal M3 tap holes drilled into the narrow leg ends (along X-axis)
        for (sy = [-1, 1]) {
            translate([total_length - hole_depth, sy * hole_y, hole_z])
                rotate([0, 90, 0])
                    cylinder(d = hole_d, h = hole_depth + 1);
        }

        // 4. Tiny round top-center nest & M3 tap hole for separate spring bed (at X = 0, Y = 0, Z = nest_z)
        translate([-0.1, 0, nest_z])
            rotate([0, 90, 0])
                cylinder(d = nest_d, h = nest_depth + 0.1);
        translate([-0.1, 0, nest_z])
            rotate([0, 90, 0])
                cylinder(d = nest_hole_d, h = nest_hole_depth + 0.1);
    }
}

spring_holding_bracket(is_rear = bracket_rear);
