// ============================================================================
// ПРЕДЕН ЗАВИВАЩ МОСТ: СТОЙКА + СПИРАЛЕН ДИФЕРЕНЦИАЛ + КРАЙНА ПРЕДАВКА + ШЕНКЕЛИ
//
// Този файл сглобява целия преден завиващ мост, като преизползва диференциала
// от "Helical Gear Deferantial - New Small.scad" и детайлите от:
//   - Helical Gear Deferantial - New Small.scad -> differential_unit_local(), diff_param()
//   - Defential Stand Bottom.scad              -> П-образна стойка + скоби + лагерни стойки
//   - Flanges + Planet Gears.scad              -> bearing_ring() за 6700 на шенкелите
//   - ../wheel-and-transmission/...            -> шенкел, полуоска-кучешка кост, Z=14 + MR128,
//                                                 главина с чашка, джанта
// ============================================================================

use <Helical Gear Deferantial - New Small.scad>
use <Flanges + Planet Gears.scad>
use <Defential Stand Bottom.scad>
use <../wheel-and-transmission/Shenkel.scad>
use <../wheel-and-transmission/Single Dogbone Shaft.scad>
use <../wheel-and-transmission/Wheel Axle with Integrated Drive Cup.scad>
use <../wheel-and-transmission/Wheel Drum.scad>

$fn = 90;

/* [Избор на изглед / Експорт] */
// 0 = Пълна сглобка на предния завиващ мост
// 1 = 1/2 надлъжен разрез на предния мост
// 2 = Разглобен изглед (Exploded View)
// 3 = П-образна стойка с удължение до шенкелите - за печат (1 брой)
// 4 = Шевронно колело Z=14 с главина за MR128 - за печат (2 броя)
// 5 = Скоба на горната панта L - за печат (1 брой)
// 6 = Скоба на горната панта R (огледална) - за печат (1 брой)
// 7 = Отделна лагерна стойка за MR128 на колелото Z=14 - за печат (2 еднакви броя)
// 8 = Отделна голяма лагерна стойка 2x MR128 на диференциала - за печат (2 еднакви броя)
// 9 = Полукапак (скоба) за 2x MR128 на диференциала - за печат (2 еднакви броя)
view_mode = 0;

show_ground = true;   // true = показва земята под предния мост
show_stand  = true;   // true = показва стойката, скобите и лагерните стойки
show_wheels = true;   // true = показва шенкелите, полуоските-кучешки кости, главините и колелата
steer_deg   = 0;      // [-30 : 1 : 30] Ъгъл на завиване на предните колела (около пантите)


// ============================================================================
// РАЗМЕРИ И ПРЕДАТОЧНИ ОТНОШЕНИЯ (четат се чрез *_param() от детайлните файлове)
// ============================================================================

carrier_gap   = diff_param("carrier_gap");    // 28.0
explode_dist  = diff_param("explode_dist");   // 28.0
a_final       = diff_param("a_final");        // 14.655
fd_z_drive    = diff_param("fd_z_drive");     // 10
fd_z_wheel    = diff_param("fd_z_wheel");     // 14
fd_w          = diff_param("fd_w");           // 7.0
fd_z0         = diff_param("fd_z0");          // -23.5
sun_f_phase   = diff_param("sun_f_phase");
sun_m_phase   = diff_param("sun_m_phase");
ring_z        = diff_param("ring_z");         // 27
pinion_z      = diff_param("pinion_z");       // 12

dogbone_len   = dogbone_param("half_len");      // 27.415
wg_shoulder_h = dogbone_param("wg_shoulder_h"); // 1.0
brg_mr128_w   = dogbone_param("brg_mr128_w");   // 3.5

hub_kingpin_z = hub_param("cup_len") / 2;     // 4.0
hub_face_z    = hub_param("face_z");          // 33.0
tire_d        = 56.0;                         // Истинска гума LEGO 56x26 (OD = 56.0 mm)
tire_w        = 26.0;                         // Истинска гума LEGO 56x26 (ширина = 26.0 mm)
drum_bottom_t = 3.0;
drum_w        = 20.0;
drum_board_t  = 2.0;
drum_cone_h   = 0.8;
drum_bed_d    = 27.0;

wheel_axis_h  = 21.50;                        // Вътрешна базова височина на оста (не променяме геометрията на моста!)
diff_axis_h   = wheel_axis_h + a_final;       // 36.155
kingpin_z     = fd_z0 + fd_w - dogbone_len;   // -43.915 (локално)
kingpin_d     = carrier_gap / 2 - kingpin_z;  // 57.915 mm от центъра

// Проверки за съвпадение с размерите на стойката
if (abs(stand_param("wheel_axis_drop") - a_final) > 0.001)
    echo(str("ВНИМАНИЕ: wheel_axis_drop = ", stand_param("wheel_axis_drop"),
             " mm в \"Defential Stand Bottom.scad\" не съвпада с a_final = ", a_final, " mm!"));
if (abs(stand_param("kingpin_from_center") - kingpin_d) > 0.001)
    echo(str("ВНИМАНИЕ: kingpin_from_center = ", stand_param("kingpin_from_center"),
             " mm в \"Defential Stand Bottom.scad\" не съвпада с ", kingpin_d, " mm!"));
if (abs(stand_param("wheel_gear_outer_d") - (carrier_gap / 2 - fd_z0)) > 0.001
    || abs(stand_param("wg_shoulder_h") - wg_shoulder_h) > 0.001)
    echo(str("ВНИМАНИЕ: wheel_gear_outer_d / wg_shoulder_h в \"Defential Stand Bottom.scad\" не съвпадат с ",
             carrier_gap / 2 - fd_z0, " / ", wg_shoulder_h, " mm!"));


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================

if      (view_mode == 0) {
    front_axle_assembly(cutaway = false, exploded = false, steer = steer_deg,
                        show_stand_opt = show_stand, show_wheels_opt = show_wheels);
    if (show_ground) front_ground_plane();
}
else if (view_mode == 1) {
    front_axle_assembly(cutaway = true,  exploded = false, steer = steer_deg,
                        show_stand_opt = show_stand, show_wheels_opt = show_wheels);
    if (show_ground) front_ground_plane();
}
else if (view_mode == 2) {
    front_axle_assembly(cutaway = false, exploded = true,  steer = steer_deg,
                        show_stand_opt = show_stand, show_wheels_opt = show_wheels);
}
else if (view_mode == 3) diff_u_stand();
else if (view_mode == 4) translate([0, 0, fd_w]) rotate([180, 0, 0]) wheel_gear();
else if (view_mode == 5) kingpin_bracket_print();
else if (view_mode == 6) mirror([1, 0, 0]) kingpin_bracket_print();
else if (view_mode == 7) wheel_bearing_block_print();
else if (view_mode == 8) diff_bearing_block_print();
else if (view_mode == 9) diff_bearing_cap_print();

module front_ground_plane() {
    color("DarkOliveGreen", 0.25)
    translate([-125, -125, wheel_axis_h - tire_d / 2 - 1])
        cube([250, 250, 1]);
}


// ============================================================================
// МОДУЛ: СГЛОБЕН ПРЕДЕН ЗАВИВАЩ МОСТ
// ============================================================================

// Световни координати: центърът на диференциала е на X = 0, Y = 0, Z = diff_axis_h,
// земята е на Z = 0, пиньонът сочи към +Y.
module front_axle_assembly(cutaway = false, exploded = false, steer = 0,
                           show_stand_opt = true, show_wheels_opt = true,
                           show_pinion_opt = true) {
    translate([-carrier_gap / 2, 0, diff_axis_h])
    rotate([0, 90, 0])
        front_axle_assembly_local(
            cutaway         = cutaway,
            exploded        = exploded,
            steer           = steer,
            show_stand_opt  = show_stand_opt,
            show_wheels_opt = show_wheels_opt,
            show_pinion_opt = show_pinion_opt
        );
}

// Локални координати (съвпадат с differential_unit_local):
// +X = надолу (към земята), +Z = по оста на моста (0 .. carrier_gap), +Y = към пиньона.
module front_axle_assembly_local(cutaway = false, exploded = false, steer = 0,
                                 show_stand_opt = true, show_wheels_opt = true,
                                 show_pinion_opt = true) {
    difference() {
        union() {
            // 1. САМИЯТ ДИФЕРЕНЦИАЛ (касета + полуоски + дистанционер + ос + пиньон Z=16 + колела Z=10)
            differential_unit_local(
                cutaway              = false,
                exploded             = exploded,
                show_pinion          = show_pinion_opt,
                show_final_drive_z10 = true
            );

            // 2. ПРЕДНА СТОЙКА + СКОБИ + ЛАГЕРНИ СТОЙКИ И КАПАЦИ
            if (show_stand_opt)
                translate([stand_param("stand_center_z"), 0, carrier_gap / 2])
                rotate([0, -90, 0]) {
                    diff_u_stand();
                    chassis_brackets();
                    translate([0, 0, exploded ? 14 : 0]) {
                        chassis_wheel_bearing_blocks();
                        chassis_diff_bearing_blocks();
                    }
                    translate([0, 0, exploded ? 28 : 0])
                        chassis_diff_bearing_caps();
                }

            // 3. КРАЙНА ПРЕДАВКА Z=14 + ПОЛУОСКИ КУЧЕШКА КОСТ + ГЛАВИНИ С ЧАШКИ + КОЛЕЛА
            front_final_drive_side(exploded = exploded, shaft_rot = sun_f_phase,
                                   steer = steer, show_wheels_opt = show_wheels_opt);

            translate([0, 0, carrier_gap])
            rotate([180, 0, 0])
                front_final_drive_side(exploded = exploded, shaft_rot = -sun_m_phase,
                                       steer = steer, show_wheels_opt = show_wheels_opt);

            // 4. ШЕНКЕЛИ + ЛАГЕРИ 6700 + ПАНТИ (огледални спрямо центъра, рамената сочат в -Y)
            if (show_wheels_opt) {
                steering_knuckle_side(exploded = exploded, steer = steer,
                                      show_stand_opt = show_stand_opt);

                translate([0, 0, carrier_gap])
                mirror([0, 0, 1])
                    steering_knuckle_side(exploded = exploded, steer = -steer,
                                          show_stand_opt = show_stand_opt);
            }
        }

        if (cutaway)
            translate([-80, 0, -100]) cube([160, 80, 230]);
    }
}

// Колело Z=14 + MR128 + кучешка кост + главина с чашка + джанта + гума (една страна)
module front_final_drive_side(exploded = false, shaft_rot = 0, steer = 0,
                              show_wheels_opt = true) {
    e_shaft   = exploded ? explode_dist * 1.60 : 0;
    e_wheel   = exploded ? explode_dist * 0.60 : 0;
    e_corner  = exploded ? explode_dist * 1.00 : 0;
    wheel_rot = 180 / fd_z_wheel - shaft_rot * fd_z_drive / fd_z_wheel;

    // Z=14 в зацепване с Z=10 + лагер MR128 + кучешка кост
    translate([a_final + e_wheel, 0, fd_z0 - e_shaft])
    rotate([0, 0, wheel_rot]) {
        color("Orchid")
            wheel_gear();

        color("LightSlateGray", 0.65)
        translate([0, 0, -wg_shoulder_h - brg_mr128_w - e_corner * 0.3])
            wheel_gear_bearing();

        if (show_wheels_opt)
            translate([0, 0, fd_w - dogbone_len - e_corner * 0.6])
                dogbone_in_gear_frame();
    }

    // Главина с чашка + джанта + гума (завиват около оста на пантата)
    if (show_wheels_opt)
        translate([a_final + e_wheel, 0, kingpin_z - e_shaft - e_corner])
        rotate([steer, 0, 0])
        rotate([0, 0, wheel_rot])
        rotate([180, 0, 0])
        translate([0, 0, -hub_kingpin_z]) {
            exact_wheel_hub_conical();

            translate([0, 0, hub_face_z + drum_bottom_t])
            mirror([0, 0, 1]) {
                color("DimGray")
                    wheel_drum_symmetrical();

                color("DarkSlateGray", 0.55)
                translate([0, 0, -(tire_w - drum_w) / 2])
                    difference() {
                        union() {
                            cylinder(d1 = tire_d - 5.0, d2 = tire_d, h = 3.0);
                            translate([0, 0, 3.0])
                                cylinder(d = tire_d, h = tire_w - 6.0);
                            translate([0, 0, tire_w - 3.0])
                                cylinder(d1 = tire_d, d2 = tire_d - 5.0, h = 3.0);
                        }
                        translate([0, 0, -1])
                            cylinder(d = drum_bed_d + 0.2, h = tire_w + 2);
                        translate([0, 0, (tire_w - drum_w) / 2 - 0.1])
                            cylinder(d = 30.2, h = drum_board_t + drum_cone_h + 0.1);
                        translate([0, 0, (tire_w + drum_w) / 2 - (drum_board_t + drum_cone_h)])
                            cylinder(d = 30.2, h = drum_board_t + drum_cone_h + 0.1);
                    }
            }
        }
}

// Полуоска-кучешка кост в координатите на колелото Z=14
module dogbone_in_gear_frame() {
    multmatrix([[0, 1, 0, 0], [0, 0, 1, 0], [1, 0, 0, 0]])
        single_dogbone_shaft_printable();

    // Стоманен щифт ф1.5 x 9.5 mm в сферата (лежи в каналите на чашката)
    color("Crimson")
    rotate([90, 0, 0])
        cylinder(d = 1.5, h = 9.5, center = true);
}

// Шенкел + 2 лагера 6700 + щифт и винт на пантата (една страна)
module steering_knuckle_side(exploded = false, steer = 0, show_stand_opt = true) {
    e_shaft  = exploded ? explode_dist * 1.60 : 0;
    e_corner = exploded ? explode_dist * 1.00 : 0;
    e_wheel  = exploded ? explode_dist * 0.60 : 0;

    translate([a_final + e_wheel, 0, kingpin_z - e_shaft - e_corner])
    rotate([steer, 0, 0]) {
        rotate([0, 0, -90])
        translate([0, 0, -4])
            steering_block_printable();

        color("Silver")
        for (z0 = [-4, 0])
            translate([0, 0, z0])
                bearing_ring(od = 15.0, id = 10.0, w = 4.0);
    }

    // Панта (+X = надолу): долу щифт ф3 x 6 в пода, горе винт M3x8 през скобата
    fb         = stand_param("floor_below_wheel_axis");
    pin_bottom = fb + stand_param("kp_pin_depth");
    arm_top    = fb + 0.3 + 4.0;
    if (show_stand_opt)
        color("DimGray")
        translate([a_final, 0, kingpin_z])
        rotate([0, 90, 0]) {
            translate([0, 0, pin_bottom - stand_param("kp_pin_len")])
                cylinder(d = stand_param("kp_pin_d"), h = stand_param("kp_pin_len"));
            translate([0, 0, -arm_top])       cylinder(d = 3.0, h = 8.0);
            translate([0, 0, -arm_top - 3.0]) cylinder(d = 5.5, h = 3.0);
        }
}
