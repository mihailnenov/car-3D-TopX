// ============================================================================
// ЦЯЛА 4x4 СГЛОБКА НА КОЛАТА (ПРЕДЕН МОСТ + ЗАДЕН МОСТ + РАМА + ОКАЧВАНЕ + ЗАДВИЖВАНЕ)
//
// Този файл е най-горното ниво на сглобката и преизползва без дублиране:
//   - Front Axle Stand.scad        -> преден завиващ мост (диференциал + стойка + шенкели + колела)
//   - Rear Axle Stand.scad         -> заден незавиващ мост (диференциал + стойка + 2x 6700 + колела)
//   - Suspension and Chassis.scad  -> рама, 4-link щанги, пружини Ф8x10, 90° конусни редуктори,
//                                     централен мотор 370 + раздатка 2:1 + кардани + CMS кормилна система MG90S
// ============================================================================

use <diferential-small/Front Axle Stand.scad>
use <diferential-small/Rear Axle Stand.scad>
use <Suspension and Chassis.scad>
use <Volvo XC90 Body.scad>

$fn = 90;

/* [Избор на изглед] */
// 0 = Пълна 4x4 кола (преден + заден мост + рама + окачване + мотор + раздатка)
// 1 = 1/2 надлъжен разрез (X > 0) на цялата 4x4 кола
// 2 = Разглобен изглед (Exploded View) на мостовете
view_mode = 0;

/* [Управление на модела] */
steer_deg    = 0;     // [-25 : 1 : 25] Ъгъл на завиване на предните колела
susp_front   = 0;     // [-1.0 : 0.5 : 4.0] Ход на предното окачване (+ нагоре / свиване)
susp_rear    = 0;     // [-1.0 : 0.5 : 4.0] Ход на задното окачване (+ нагоре / свиване)
show_chassis = true;  // true = показва рамата, 4-link окачването, пружините, мотора, раздатката и карданите
show_stand   = true;  // true = показва стойките на мостовете и конзолите за пружини/4-link
show_wheels  = true;  // true = показва полуоските, главините, джантите и гумите
show_body    = true;  // true = показва купето Volvo XC90 (модули + врати + таван)
show_windows = true;  // true = показва стъклата на купето
show_roof    = true;  // true = показва сваляемия таван и релсите
door_fl_deg  = 0;     // [0 : 1 : 75] Отваряне на предна лява врата [deg]
door_fr_deg  = 0;     // [0 : 1 : 75] Отваряне на предна дясна врата [deg]
door_rl_deg  = 0;     // [0 : 1 : 75] Отваряне на задна лява врата [deg]
door_rr_deg  = 0;     // [0 : 1 : 75] Отваряне на задна дясна врата [deg]
show_ground  = true;  // true = показва земята (320 x 360 mm)

wb        = chassis_param("wheelbase"); // 210.0 mm
tire_d    = 56.0; // LEGO 56x26 гуми (OD 56.0 mm, ширина 26.0 mm)
tire_lift = tire_d / 2 - chassis_param("wheel_axis_h"); // +6.50 mm, за да лежат гумите точно на Z = 0


// ============================================================================
// РЕНДЕРИРАНЕ
// ============================================================================

if      (view_mode == 0) car_4x4_assembly(cutaway = false, exploded = false);
else if (view_mode == 1) car_4x4_assembly(cutaway = true,  exploded = false);
else if (view_mode == 2) car_4x4_assembly(cutaway = false, exploded = true);


// ============================================================================
// МОДУЛ: ПЪЛНА 4x4 КОЛА
// ============================================================================

module car_4x4_assembly(cutaway = false, exploded = false) {
    difference() {
        translate([0, 0, tire_lift])
        union() {
            // 1. ПРЕДЕН ЗАВИВАЩ МОСТ (Y = -wheelbase / 2)
            translate([0, -wb / 2, susp_front])
                front_axle_assembly(
                    cutaway         = false,
                    exploded        = exploded,
                    steer           = steer_deg,
                    show_stand_opt  = show_stand,
                    show_wheels_opt = show_wheels,
                    show_pinion_opt = false
                );

            if (show_stand)
                translate([0, -wb / 2, susp_front])
                    axle_suspension_hardware(is_rear = false, steer = steer_deg);

            // 2. ЗАДЕН НЕЗАВИВАЩ МОСТ (Y = +wheelbase / 2, завъртян на 180° с пиньона напред)
            translate([0, wb / 2, susp_rear])
            rotate([0, 0, 180])
                rear_axle_assembly(
                    cutaway         = false,
                    exploded        = exploded,
                    show_stand_opt  = show_stand,
                    show_wheels_opt = show_wheels,
                    show_pinion_opt = false
                );

            if (show_stand)
                translate([0, wb / 2, susp_rear])
                rotate([0, 0, 180])
                    axle_suspension_hardware(is_rear = true);

            // 3. РАМА, 4-LINK ОКАЧВАНЕ, ПРУЖИНИ Ф8x10, 90° КОРОННИ РЕДУКТОРИ, МОТОР И РАЗДАТКА + CMS КОРМИЛНА СТОЙКА
            if (show_chassis && !exploded)
                full_chassis_and_suspension(susp_f = susp_front, susp_r = susp_rear, steer = steer_deg);

            // 4. КУПЕ VOLVO XC90 (ПРЕДЕН, СРЕДЕН, ЗАДЕН МОДУЛ + ТАВАН + 4 ВРАТИ НА ПАНТИ + СТЪКЛА)
            if (show_body)
                xc90_full_body(
                    door_fl      = door_fl_deg,
                    door_fr      = door_fr_deg,
                    door_rl      = door_rl_deg,
                    door_rr      = door_rr_deg,
                    show_windows = show_windows,
                    show_roof    = show_roof,
                    exploded     = exploded
                );
        }

        if (cutaway)
            translate([0, -180, -10]) cube([160, 360, 200]);
    }

    // ЗЕМЯ под цялата 4x4 кола (320 x 360 mm)
    if (show_ground && !exploded)
        color("DarkOliveGreen", 0.25)
        translate([-160, -180, -1])
            cube([320, 360, 1]);
}
