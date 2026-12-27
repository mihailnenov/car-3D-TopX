// ============================================================================
// ЦЯЛА 4x4 СГЛОБКА НА КОЛАТА (ПРЕДЕН МОСТ + ЗАДЕН МОСТ + РАМА + ОКАЧВАНЕ + ЗАДВИЖВАНЕ)
//
// Този файл е най-горното ниво на сглобката и преизползва без дублиране:
//   - Front Axle Stand.scad        -> преден завиващ мост (диференциал + стойка + шенкели + колела)
//   - Rear Axle Stand.scad         -> заден незавиващ мост (диференциал + стойка + 2x 6700 + колела)
//   - Suspension and Chassis.scad  -> рама, 4-link щанги, пружини Ф8x10, 90° конусни редуктори,
//                                     Pololu 37D 12V 19:1 (530 RPM) + раздатка 1:1 + кардани + CMS кормилна система MG90S
//   - Upper Deck Support Bracket.scad -> 2x подпорни скоби на горната платформа върху централните втулки (Y = 0)
//   - Electricronics Tray.scad     -> тава за електроника (82x95x15 mm) + 4x стойки + условен 3x18650 акумулатор (78x61x22 mm)
//   - Top Body With Wing.scad      -> плътно овално купе с вдлъбнати контури
// ============================================================================

use <diferential-small/Front Axle Stand.scad>
use <diferential-small/Rear Axle Stand.scad>
use <Suspension and Chassis.scad>
use <Upper Deck Support Bracket.scad>
use <Electricronics Tray.scad>
use <Top Body With Wing.scad>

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
show_chassis       = true;  // true = показва рамата, 4-link окачването, пружините, мотора, раздатката и карданите
show_deck_brackets = true;  // true = показва 2x подпорните скоби на горната платформа върху централните втулки (Y = 0)
show_electronics   = true;  // true = показва тавата за електроника (82x95) + условен 3x18650 акумулатор (78x61x22)
show_stand         = true;  // true = показва стойките на мостовете и конзолите за пружини/4-link
show_wheels        = true;  // true = показва полуоските, главините, джантите и гумите
show_ground        = true;  // true = показва земята (320 x 360 mm)
show_body          = true;  // true = показва плътното овално купе Porsche Cayenne
body_alpha         = 0.25;   // [0.15 : 0.05 : 1.0] Прозрачност на купето (намалете за преглед на шасито вътре)
show_body_contours = true;  // true = показва вдлъбнатите контури (false за по-бърз preview)
show_rear_wing     = true;  // true = показва състезателното задно крило (GT3 racer wing)

wb        = chassis_param("wheelbase"); // 210.0 mm
tire_d    = 56.0; // LEGO 56x26 гуми (OD 56.0 mm, ширина 26.0 mm)
tire_lift = tire_d / 2 - chassis_param("wheel_axis_h"); // +6.50 mm, за да лежат гумите точно на Z = 0
udsb_x0   = chassis_param("rail_x") + 0.25 - 12.50;              // 39.40 mm (джоб X = 46.40..57.40 около втулката 46.50..57.30)
udsb_y0   = -3.50;                                               // -3.50 mm (Y = -3.50..+3.50, центрирана при Y = 0 между болтовете ±11)
udsb_z0   = chassis_param("rail_z0") + 8.0 + 2.50 + 0.10 - 16.0; // 45.60 mm (джоб Z = 48.60..61.60, прорез 58.60..61.60 около плочата 59.0..61.5)
tray_z0   = 84.5;                // Дъно на тавата (+3.3 mm над предния фланец на мотора 81.2, +1.0 mm над батерията 83.5)
tray_y1   = 61.0;                // Заден ръб на тавата (Y = -21.0..+61.0, FROM 3S BATT сочи право към батерията!)
batt_dim  = [78.0, 61.0, 22.0];  // Условен паралелепипед за 3x18650 SMD държач (напречно по X)
batt_y0   = 54.0;                // Преден ръб на батерията (Y = +54.0..+115.0, Z = 61.5..83.5)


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
                    axle_suspension_hardware(is_rear = true, show_rear_holders = !show_stand);

            // 3. РАМА, 4-LINK ОКАЧВАНЕ, ПРУЖИНИ Ф8x10, 90° КОРОННИ РЕДУКТОРИ, МОТОР И РАЗДАТКА + CMS КОРМИЛНА СТОЙКА
            if (show_chassis && !exploded)
                full_chassis_and_suspension(susp_f = susp_front, susp_r = susp_rear, steer = steer_deg);

            // 3б. 2x ПОДПОРНИ СКОБИ НА ГОРНАТА ПЛАТФОРМА (X = ±39.40..±60.40, Y = -3.50..+3.50, Z = 45.60..64.60)
            if (show_chassis && show_deck_brackets && !exploded)
                color("DodgerBlue")
                for (sx = [-1, 1])
                    mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([udsb_x0, udsb_y0, udsb_z0])
                        bracket();

            // 3в. ТАВА ЗА ЕЛЕКТРОНИКА (X = ±47.5, Y = -21..+61, Z = 84.5..99.5) + 4x СТОЙКИ + УСЛОВЕН 3x18650 АКУМУЛАТОР
            if (show_chassis && show_electronics && !exploded) {
                // Тава завъртяна на -90° по Z (FROM 3S BATT отзад към батерията, Micro-USB отпред)
                color("DarkCyan")
                translate([-47.5, tray_y1, tray_z0])
                rotate([0, 0, -90])
                    compact_electronics_board();

                // 4x цилиндрични стойки (h = 23.0 mm, Z = 61.5..84.5) точно под 4-те вътрешни Ø3.2 отвора на тавата
                color("DimGray")
                for (p = [[-40.5, 8.0], [39.5, 8.0], [-40.5, 48.0], [39.5, 48.0]])
                    translate([p[0], p[1], 61.5])
                        difference() {
                            cylinder(d = 7.0, h = tray_z0 - 61.5, $fn = 24);
                            translate([0, 0, -0.5]) cylinder(d = 3.2, h = (tray_z0 - 61.5) + 1.0, $fn = 24);
                        }

                // Условен паралелепипед за 3x18650 батериен пакет (78 x 61 x 22 mm, Z = 61.5..83.5)
                color("DarkSeaGreen", 0.85)
                translate([-batt_dim[0] / 2, batt_y0, 61.5])
                    cube(batt_dim);
            }

            // 4. ПЛЪТНО ОВАЛНО КУПЕ PORSCHE CAYENNE (с вдлъбнати контури)
            if (show_body)
                translate([0, 0, exploded ? 55 : 0])
                    cayenne_full_body(show_c = show_body_contours, alpha = body_alpha, show_wing = show_rear_wing);
        }

        if (cutaway)
            translate([0, -185, -10]) cube([160, 380, 205]);
    }

    // ЗЕМЯ под цялата 4x4 кола (320 x 360 mm)
    if (show_ground && !exploded)
        color("DarkOliveGreen", 0.25)
        translate([-160, -180, -1])
            cube([320, 360, 1]);
}
