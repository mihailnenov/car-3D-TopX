// ==========================================
// Spring Holding Bracket - Test & Measurement Version
// (Half thickness: 3.3 mm, no console part, no top nest)
// ==========================================
$fn = 120;

// --- Primary Dimensions ---
total_length   = 27.5;               // Overall length (X) — legs shortened by 0.5 mm
full_thickness = 6.6;                // Full bracket thickness in Spring Holding Bracket.scad
thickness      = full_thickness / 2; // 3.3 mm (half thickness for quick test & measurement)
arm_wall       = 5.2;                // Wall thickness of both top & bottom legs (1.0 mm narrower)
bearing_d      = 16.0;               // Bearing outer diameter
cutout_depth   = 17.5;               // Distance from right edge to back of bearing seat
barb_drop      = 0.5;                // Retention lip inward on EACH arm (16 - 2*0.5 = 15 mm slot)
fit_clr        = 0.20;               // Per-side sliding clearance (+0.40 mm on inside bore & slot width)

// --- M3 Thread Holes (for alignment check) ---
include_leg_holes = true; // true = include Ø2.5 mm holes centered in 3.3 mm thickness
hole_d            = 2.5;
hole_depth        = 10.0;
hole_from_side    = 3.35; // 0.5 mm closer inward (was 2.85)

// --- Rounding / Printability ---
tip_fillet_r = 1.5;

// --- Derived Dimensions ---
bearing_r      = bearing_d / 2;
total_height   = bearing_d + 2 * arm_wall;                // 16 + 10.4 = 26.4 mm
bearing_cx     = total_length - cutout_depth + bearing_r; // 27.5 - 17.5 + 8 = 18.0 mm (leg below center = 9.5 mm)
entry_width    = bearing_d - 2 * barb_drop;               // 16 - 1 = 15.0 mm nominal opening
cutout_r       = bearing_r + fit_clr;                     // 8.20 mm (Ø16.40 mm actual inside bore)
cutout_entry_w = entry_width + 2 * fit_clr;               // 15.40 mm actual inside slot width
hole_y         = total_height / 2 - hole_from_side;       // 13.2 - 3.35 = 9.85 mm
hole_z         = thickness / 2;                           // 1.65 mm

// ==========================================
// 3D Model
// ==========================================
module spring_holding_bracket_test() {
    difference() {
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

        if (include_leg_holes) {
            for (sy = [-1, 1]) {
                translate([total_length - hole_depth, sy * hole_y, hole_z])
                    rotate([0, 90, 0])
                        cylinder(d = hole_d, h = hole_depth + 1);
            }
        }
    }
}

spring_holding_bracket_test();
