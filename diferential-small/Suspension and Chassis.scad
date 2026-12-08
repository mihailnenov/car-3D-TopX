// ============================================================================
// 4x4 ОКАЧВАНЕ (4-LINK + ПРУЖИНИ Ф8x10 mm), РАМА, ЦЕНТРАЛНА РАЗДАТЪЧНА КУТИЯ,
// ТЕЛЕСКОПИЧНИ КАРДАНИ И 90° СПИРАЛНИ КОНУСНИ ПРЕДАВКИ ЗА ДВАТА МОСТА
//
// Координатна система на автомобила:
//   X = 0 : надлъжна ос на симетрия (-X ляво, +X дясно)
//   Y = 0 : среда на междуосието (-Y ПРЕДЕН мост, +Y ЗАДЕН мост)
//   Z = 0 : земя (ос на колелата Z = 21.50 mm, ос на диференциала Z = 36.155 mm)
// ============================================================================

use <Defential Stand Bottom.scad>
use <Flanges + Planet Gears.scad>
use <../wheel-and-transmission/Single Dogbone Shaft.scad>

$fn = 64;

/* [Избор на изглед за самостоятелно отваряне] */
// 0 = Пълна рама + окачване + кардани + раздатъчна кутия + конусни кутии (без мостовете)
// 1 = Надлъжни греди на рамата (2 бр. легнали на Z = 0 за печат)
// 2 = Централна плоча (skid plate) + напречни греди (за печат)
// 3 = 8x Носачи 4-link (4 долни + 4 горни триъгълни, легнали за печат)
// 4 = 90° спирална конусна двойка (m=0.85, Z=12) + корпус за моста (за печат)
// 5 = Части за кардана (вилка + телескопичен вал)
susp_view = 0;

/* [Параметри от модела на диференциала и стойката] */
wheel_d        = 43.0;
wheel_axis_h   = wheel_d / 2;                               // 21.50 mm
a_final        = stand_param("wheel_axis_drop");            // 14.655 mm
diff_axis_h    = wheel_axis_h + a_final;                    // 36.155 mm
stand_center_z = stand_param("stand_center_z");             // 29.655 mm
stand_base_h   = stand_param("stand_base_h");               // 3.00 mm
center_raise   = stand_param("center_raise");               // 6.50 mm
total_boss_w   = stand_param("total_boss_w");               // 9.00 mm
stand_inner_gap= stand_param("stand_inner_gap");            // 41.80 mm
stand_depth    = stand_param("stand_depth");                // 28.00 mm
ear_ext        = stand_param("ear_ext");                    // 12.00 mm
corner_r       = stand_param("corner_r");                   // 4.00 mm
mount_boss_d   = stand_param("mount_boss_d");               // 10.00 mm
wb_x0          = stand_param("wb_x0");                      // 38.45 mm
wb_total_w     = stand_param("wb_total_w");                 // 6.50 mm

ring_m         = carrier_param("ring_m");                   // 1.20 mm
ring_z         = carrier_param("ring_z");                   // 27
ring_x         = carrier_param("ring_x");                   // 0.00
a_drive        = ring_m * ((ring_z + 12) / 2 + ring_x * 0.85) + 0.05; // 23.45 mm

/* [Междуосие и пружини (височина 10.0 mm, диаметър 8.0 mm)] */
wheelbase      = 210.0; // Междуосие: преден мост на Y = -105.0, заден на Y = +105.0
spring_od      = 8.0;   // Външен диаметър на металните пружини
spring_free_h  = 10.0;  // Свободна височина на пружината
spring_ride_h  = 8.5;   // Работна височина под теглото на колата (1.5 mm преднатяг)
spring_wire_d  = 0.7;   // Диаметър на телта (визуален)
spring_cup_id  = 8.4;   // Вътрешен диаметър на чашките за пружината
spring_x       = 42.0;  // Позиция на пружините по X (точно над лагерните стойки MR128)
spring_z0      = 30.0;  // Долна опора на пружината (над горния ръб Z=29.5 на MR128 стойката)

/* [Надлъжна рама (Ladder Frame)] */
rail_x         = spring_x;          // 42.0 mm (вътрешно лице 39.5 mm -> +2.0 mm над Z=10/Z=14)
rail_t         = 5.0;               // Дебелина на гредите по X
rail_h         = 8.0;               // Височина на гредите
rail_z0        = 43.0;              // Долен ръб на гредите (+3.2 mm над скобата при пълен ход)
rail_half_y    = wheelbase / 2 + 12.0; // 117.0 mm (обща дължина на рамата 234.0 mm)

/* [90° Спирална конусна предавка на мостовете (m=0.85, Z=12, 1:1)] */
bevel_m        = 0.85;
bevel_z        = 12;
bevel_fw       = 3.8;
bevel_spiral   = 30;
bevel_pa       = 20;
bevel_backlash = 0.10;
bevel_rp       = bevel_m * bevel_z / 2;          // 5.10 mm
bevel_hub_d    = 9.0;
bevel_hub_h    = 5.4;
bevel_apex_z   = bevel_hub_h + bevel_rp;         // 10.50 mm
bevel_uj_y     = 45.0;  // Шарнир на кардана (локално Y от оста на диференциала -> Y_car = ±60.0)

/* [Централна раздатъчна кутия и мотор] */
transfer_z     = 44.0;  // Височина на централния вал на раздатъчната кутия
transfer_uj_y  = 22.0;  // Преден и заден шарнир на изхода на раздатъчната кутия (Y = ±22.0)
motor_offset_x = 13.5;  // Моторът е вдигнат вдясно (разстояние до вала: hypot(13.5, 7.2) = 15.30 mm)
motor_z        = 51.2;  // Точно за Z=12 -> Z=24 при модул m=0.85 (a = 15.30 mm)

/* [Точки за 4-link носачите (в глобални координати за предния мост; задният е огледален по Y)] */
front_lower_axle = [-28.0, -(wheelbase / 2 - 24.0), 18.0];
front_lower_ch   = [-24.0, -28.0,                   20.0];
front_upper_axle = [-18.0, -(wheelbase / 2 - 18.0), 44.0];
front_upper_ch   = [ -8.0, -34.0,                   42.0];

// Достъп до параметрите от други файлове
function chassis_param(key) =
    let (t = [
        ["wheelbase", wheelbase],
        ["spring_od", spring_od],
        ["spring_free_h", spring_free_h],
        ["spring_ride_h", spring_ride_h],
        ["diff_axis_h", diff_axis_h],
        ["wheel_axis_h", wheel_axis_h]
    ], i = search([key], t)[0])
    assert(is_num(i), str("chassis_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if (susp_view == 0) {
    full_chassis_and_suspension(susp_f = 0, susp_r = 0);
    translate([0, -wheelbase / 2, 0]) axle_suspension_hardware();
    translate([0,  wheelbase / 2, 0]) rotate([0, 0, 180]) axle_suspension_hardware();
}
else if (susp_view == 1) {
    // 2x Надлъжни греди на рамата, легнали на Z = 0
    for (sx = [-1, 1])
        translate([sx * 24, 0, rail_t / 2])
        rotate([0, 90, 0])
        translate([-rail_x, 0, -(rail_z0 + rail_h / 2)])
            chassis_side_rail(side = 1);
}
else if (susp_view == 2) {
    // Централна плоча + предна и задна напречна греда на Z = 0
    translate([0, 0, -20.0])
        chassis_skid_and_crossmembers();
}
else if (susp_view == 3) {
    // 8x Носачи 4-link, подредени на Z = 0
    l_low = norm(front_lower_axle - front_lower_ch);
    l_upp = norm(front_upper_axle - front_upper_ch);
    for (i = [0 : 3])
        translate([-18 + i * 12, -32, 3.75])
        rotate([-90, 0, 0])
            suspension_link([0, 0, 0], [0, l_low, 0]);
    for (i = [0 : 3])
        translate([-18 + i * 12,  32, 3.75])
        rotate([-90, 0, 0])
            suspension_link([0, 0, 0], [0, l_upp, 0]);
}
else if (susp_view == 4) {
    // 90° конусна двойка + корпус на моста за печат
    translate([-15, 0, 0]) compact_spiral_bevel_gear(hand = 1);
    translate([ 15, 0, 0]) compact_spiral_bevel_gear(hand = -1);
    translate([0, 35, -16.0]) axle_bevel_housing_only();
}
else if (susp_view == 5) {
    // Части за кардана (вилка + телескопичен вал)
    translate([-15, 0, 0]) cardan_yoke();
    translate([ 15, 0, 0]) cylinder(d = 5.0, h = 24.0);
}


// ============================================================================
// 1. ЦЯЛАТА НАДСТРОЙКА: РАМА + ОКАЧВАНЕ + МОТОР + РАЗДАТКА + КАРДАНИ
// ============================================================================
module full_chassis_and_suspension(susp_f = 0, susp_r = 0) {
    chassis_ladder_frame();
    central_motor_transfer_unit();

    // 4x Пружини ф8x10 mm (реагират динамично на susp_f и susp_r)
    for (sx = [-1, 1]) {
        color("Silver")
        translate([sx * spring_x, -wheelbase / 2, spring_z0 + susp_f])
            coil_spring_8x10(h_curr = max(4.2, spring_ride_h - susp_f));

        color("Silver")
        translate([sx * spring_x,  wheelbase / 2, spring_z0 + susp_r])
            coil_spring_8x10(h_curr = max(4.2, spring_ride_h - susp_r));
    }

    // 4x Долни + 4x Горни триъгълни носача (4-link)
    for (sx = [-1, 1]) {
        mx = [sx < 0 ? 1 : -1, 1, 1];
        // Преден мост
        color("SlateGray")
            suspension_link([sx * abs(front_lower_axle[0]), front_lower_axle[1], front_lower_axle[2] + susp_f],
                            [sx * abs(front_lower_ch[0]),   front_lower_ch[1],   front_lower_ch[2]]);
        color("DimGray")
            suspension_link([sx * abs(front_upper_axle[0]), front_upper_axle[1], front_upper_axle[2] + susp_f],
                            [sx * abs(front_upper_ch[0]),   front_upper_ch[1],   front_upper_ch[2]]);

        // Заден мост (огледален по Y)
        color("SlateGray")
            suspension_link([sx * abs(front_lower_axle[0]), -front_lower_axle[1], front_lower_axle[2] + susp_r],
                            [sx * abs(front_lower_ch[0]),   -front_lower_ch[1],   front_lower_ch[2]]);
        color("DimGray")
            suspension_link([sx * abs(front_upper_axle[0]), -front_upper_axle[1], front_upper_axle[2] + susp_r],
                            [sx * abs(front_upper_ch[0]),   -front_upper_ch[1],   front_upper_ch[2]]);
    }

    // Преден и заден телескопичен кардан
    telescopic_driveshaft([0, -wheelbase / 2 + bevel_uj_y, diff_axis_h + susp_f],
                          [0, -transfer_uj_y, transfer_z]);
    telescopic_driveshaft([0,  wheelbase / 2 - bevel_uj_y, diff_axis_h + susp_r],
                          [0,  transfer_uj_y, transfer_z]);
}


// ============================================================================
// 2. ВСИЧКИ ЕЛЕМЕНТИ НА ОКАЧВАНЕТО И 90° КОНУСНАТА КУТИЯ ВЪРХУ МОСТА
// Локални координати на моста: X = 0 център, +Y = навътре към средата на колата,
// Z = 0 земя.
// ============================================================================
module axle_suspension_hardware() {
    // А) 2x Долни чашки за пружините ф8x10 mm (стъпват върху MR128 стойките при X = ±42 mm)
    for (sx = [-1, 1])
        translate([sx * spring_x, 0, 0])
            lower_spring_perch();

    // Б) 2x Долни планки/уши за 4-link носачите (X = ±28, Y = +24, Z = 18.0 mm)
    for (sx = [-1, 1])
        link_clevis_ear([sx * abs(front_lower_axle[0]), 24.0, front_lower_axle[2]],
                        [sx * 25.4, 21.0, 16.0]);

    // В) Модулна 90° спирална конусна кутия (завинтва се за 4-те M3 уши на моста)
    axle_bevel_gearbox();
}

module lower_spring_perch() {
    cup_rim_h = 2.0;
    pin_h     = 2.0;
    color("DarkCyan")
    difference() {
        union() {
            // Чашка над лагера MR128 (Z = 29.5..32.0 mm)
            translate([0, 0, 29.5])
                cylinder(d = spring_cup_id + 3.0, h = (spring_z0 - 29.5) + cup_rim_h);

            // Две странични уши, захващащи корпуса на MR128 стойката (X = ±3.25 mm)
            for (sy = [-1, 1])
                translate([-3.25, sy * 7.5 - 1.5, 22.0])
                    cube([6.5, 3.0, 8.0]);
        }

        // Вътрешен джоб за пружината ф8.4 mm
        translate([0, 0, spring_z0])
            cylinder(d = spring_cup_id, h = cup_rim_h + 1.0);
    }

    // Вътрешен водач за пружината ф5.2 x 2.0 mm
    color("DarkCyan")
    translate([0, 0, spring_z0 - 0.05])
        cylinder(d1 = 5.2, d2 = 4.6, h = pin_h);
}

module link_clevis_ear(p_pin, p_anchor) {
    color("RoyalBlue")
    difference() {
        hull() {
            translate(p_pin) rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
            translate(p_anchor) cylinder(d = 9.0, h = 3.0);
        }
        translate(p_pin) rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
        translate([p_anchor[0], p_anchor[1], p_anchor[2] - 1]) cylinder(d = 3.4, h = 10.0);
    }
}


// ============================================================================
// 3. МОДУЛНА 90° СПИРАЛНА КОНУСНА ПРЕДАВКА НА МОСТА
// ============================================================================
module axle_bevel_gearbox() {
    axle_bevel_housing_only();

    // Предавателен вал по X (от пиньона Z=12 до Bevel #1) + лагери MR128
    color("Gold")
    translate([-24.5, a_drive, diff_axis_h])
    rotate([0, 90, 0])
        cylinder(d = 5.0, h = 39.0);

    color("LightSlateGray", 0.7)
    for (x0 = [-24.5, 10.5])
        translate([x0, a_drive, diff_axis_h])
        rotate([0, 90, 0])
            _sc_bearing(12.0, 8.0, 3.5);

    // Bevel #1 (на напречния вал по X, връх на конуса в [0, a_drive, diff_axis_h])
    color("Crimson")
    translate([bevel_apex_z, a_drive, diff_axis_h])
    rotate([0, -90, 0])
        compact_spiral_bevel_gear(hand = 1);

    // Bevel #2 (на надлъжния входен вал по +Y, зацепен под 90°)
    color("OrangeRed")
    translate([0, a_drive + bevel_apex_z, diff_axis_h])
    rotate([90, 0, 0])
    rotate([0, 0, 180 / bevel_z])
        compact_spiral_bevel_gear(hand = -1);

    // Надлъжен входен вал + 2x MR128 лагери + вилка на кардана при Y = 45.0 mm
    color("Gold")
    translate([0, a_drive + bevel_apex_z - 5.0, diff_axis_h])
    rotate([-90, 0, 0])
        cylinder(d = 5.0, h = bevel_uj_y - (a_drive + bevel_apex_z - 5.0));

    color("LightSlateGray", 0.7)
    for (y0 = [a_drive + bevel_apex_z + 0.05, a_drive + bevel_apex_z + 3.55])
        translate([0, y0, diff_axis_h])
        rotate([-90, 0, 0])
            _sc_bearing(12.0, 8.0, 3.45);

    color("DimGray")
    translate([0, bevel_uj_y, diff_axis_h])
    rotate([-90, 0, 0])
        cardan_yoke();
}

module axle_bevel_housing_only() {
    ear_x = stand_inner_gap / 2 + total_boss_w / 2; // 25.4 mm
    ear_y = stand_depth / 2 + ear_ext - mount_boss_d / 2; // 21.0 mm

    color("SlateBlue", 0.85)
    difference() {
        union() {
            // А) Лява колонка към левия MR128 на пиньона (X = -25.4..-20.5, оставя Z=12 напълно свободен)
            hull() {
                translate([-ear_x, -ear_y, 16.0]) cylinder(d = 9.0, h = 2.5);
                translate([-ear_x,  ear_y, 16.0]) cylinder(d = 9.0, h = 2.5);
                translate([-22.5, a_drive, diff_axis_h]) rotate([0, 90, 0]) cylinder(d = 16.5, h = 4.0, center = true);
            }

            // Б) Дясна колонка към корпуса на конусната предавка (X = +15..+25.4)
            hull() {
                translate([ear_x, -ear_y, 16.0]) cylinder(d = 9.0, h = 2.5);
                translate([ear_x,  ear_y, 16.0]) cylinder(d = 9.0, h = 2.5);
                translate([12.5, a_drive, diff_axis_h]) rotate([0, 90, 0]) cylinder(d = 16.5, h = 5.0, center = true);
            }

            // В) Надлъжен корпус около конусните колела и 2x MR128 (X = -8.5..+15.0, Y = 18.0..41.5)
            hull() {
                translate([-8.5, a_drive, diff_axis_h]) rotate([0, 90, 0]) cylinder(d = 16.5, h = 23.5);
                translate([0, a_drive + bevel_apex_z, diff_axis_h]) rotate([-90, 0, 0]) cylinder(d = 16.5, h = 7.5);
            }

            // Г) Горен мост над пиньона Z=12 + 2x горни уши за 4-link носачите (X = ±18, Y = 18, Z = 44.0)
            hull() {
                translate([-22.5, 18.0, 46.5]) cube([5.0, 7.0, 4.0], center = true);
                translate([ 12.5, 18.0, 46.5]) cube([5.0, 7.0, 4.0], center = true);
            }
            for (sx = [-1, 1])
                hull() {
                    translate([sx * abs(front_upper_axle[0]), 18.0, front_upper_axle[2]])
                        rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
                    translate([sx * abs(front_upper_axle[0]), 18.0, 46.5])
                        cube([6.0, 7.0, 4.0], center = true);
                }
        }

        // Отвори за напречните лагери MR128 (ляво X = -25..-20.5 и дясно X = +10.5..+15.5) и проход за вала ф5.5
        translate([-25.5, a_drive, diff_axis_h])
        rotate([0, 90, 0])
            cylinder(d = 12.15, h = 5.0);
        translate([10.5, a_drive, diff_axis_h])
        rotate([0, 90, 0])
            cylinder(d = 12.15, h = 5.5);
        translate([-25.5, a_drive, diff_axis_h])
        rotate([0, 90, 0])
            cylinder(d = 6.0, h = 42.0);

        // Вътрешна кухина за двете конусни зъбни колела (X = -6.5..+10.5, отворена отпред/отдолу)
        translate([2.0, a_drive + 1.5, diff_axis_h])
            cube([17.0, 15.0, 14.0], center = true);

        // Отвор за 2x MR128 на надлъжния входен вал
        translate([0, a_drive + bevel_apex_z - 0.5, diff_axis_h])
        rotate([-90, 0, 0])
            cylinder(d = 12.15, h = 9.0);

        // Отвори M3 в 4-те монтажни крачета и 2-те горни 4-link уши
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * ear_x, sy * ear_y, 15.0])
                cylinder(d = 3.4, h = 6.0);

        for (sx = [-1, 1])
            translate([sx * abs(front_upper_axle[0]), 18.0, front_upper_axle[2]])
            rotate([0, 90, 0])
                cylinder(d = 3.2, h = 8.0, center = true);
    }
}


// ============================================================================
// 4. РАМА НА АВТОМОБИЛА (LADDER FRAME + ПРУЖИННИ КУЛИ + SKID PLATE)
// ============================================================================
module chassis_ladder_frame() {
    for (sx = [-1, 1])
        chassis_side_rail(side = sx);
    chassis_skid_and_crossmembers();
}

module chassis_side_rail(side = 1) {
    x_pos = side * rail_x;
    color("SteelBlue")
    difference() {
        union() {
            // Основна надлъжна греда (Z = 43.0..51.0 mm, Y = -117..+117 mm)
            translate([x_pos - rail_t / 2, -rail_half_y, rail_z0])
                cube([rail_t, 2 * rail_half_y, rail_h]);

            // 2x Горни пружинни кули при Y = ±105 mm (спускат чашките до Z = 38.5 mm)
            for (sy = [-1, 1]) {
                y_ax = sy * wheelbase / 2;
                z_cup_bot = spring_z0 + spring_ride_h; // 38.5 mm
                hull() {
                    translate([x_pos - rail_t / 2, y_ax - 6.0, rail_z0])
                        cube([rail_t, 12.0, rail_h]);
                    translate([x_pos, y_ax, z_cup_bot - 2.0])
                        cylinder(d = spring_cup_id + 3.0, h = 4.0);
                }
            }
        }

        // Кухини в горните чашки за пружините ф8.4 mm
        for (sy = [-1, 1]) {
            y_ax = sy * wheelbase / 2;
            z_cup_bot = spring_z0 + spring_ride_h;
            translate([x_pos, y_ax, z_cup_bot - 3.0])
                cylinder(d = spring_cup_id, h = 3.0);
        }

        // Олекотяващи отвори по надлъжната греда
        for (y = [-78, -56, 56, 78])
            translate([x_pos, y, rail_z0 + rail_h / 2])
            rotate([0, 90, 0])
                cylinder(d = 4.0, h = rail_t + 2.0, center = true);
    }

    // Горни водачи за пружините ф5.2 x 2.0 mm
    color("SteelBlue")
    for (sy = [-1, 1])
        translate([x_pos, sy * wheelbase / 2, spring_z0 + spring_ride_h - 2.0])
            cylinder(d1 = 4.6, d2 = 5.2, h = 2.05);
}

module chassis_skid_and_crossmembers() {
    color("DarkSlateGray")
    union() {
        // А) Централна носеща плоча (skid plate) при Z = 20.0..23.0 mm
        translate([-30.0, -34.0, 20.0])
            cube([60.0, 68.0, 3.0]);

        // Б) 4 наклонени подпори от плочата към надлъжните греди на рамата
        for (sx = [-1, 1], sy = [-1, 1]) {
            hull() {
                translate([sx * 27.0, sy * 30.0, 20.0]) cube([6.0, 6.0, 3.0], center = true);
                translate([sx * rail_x, sy * 38.0, rail_z0 + 2.0]) cube([rail_t, 6.0, 4.0], center = true);
            }
        }

        // В) Вътрешни уши за долните 4-link носачи (Y = ±28, X = ±24, Z = 20.0)
        for (sx = [-1, 1], sy = [-1, 1]) {
            difference() {
                translate([sx * abs(front_lower_ch[0]), sy * abs(front_lower_ch[1]), front_lower_ch[2]])
                    rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
                translate([sx * abs(front_lower_ch[0]), sy * abs(front_lower_ch[1]), front_lower_ch[2]])
                    rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
            }
        }

        // Г) Вътрешни уши за горните триъгълни носачи (Y = ±34, X = ±8, Z = 42.0) + мост до рамата
        for (sy = [-1, 1]) {
            hull() {
                translate([-rail_x, sy * abs(front_upper_ch[1]), rail_z0 + 1.0]) cube([rail_t, 6.0, 5.0], center = true);
                translate([ rail_x, sy * abs(front_upper_ch[1]), rail_z0 + 1.0]) cube([rail_t, 6.0, 5.0], center = true);
            }
            for (sx = [-1, 1]) {
                difference() {
                    hull() {
                        translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), front_upper_ch[2]])
                            rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
                        translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), rail_z0 + 2.0])
                            cube([6.0, 6.0, 3.0], center = true);
                    }
                    translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), front_upper_ch[2]])
                        rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
                }
            }
        }

        // Д) Предна и задна напречна греда (броня) при Y = ±114 mm
        for (sy = [-1, 1])
            translate([-rail_x - rail_t / 2, sy * 114.0 - 3.0, rail_z0])
                cube([2 * rail_x + rail_t, 6.0, rail_h]);

        // Е) Горна площадка за батерия и електроника (Z = 51.0..53.5 mm)
        translate([-(rail_x - rail_t / 2), -46.0, rail_z0 + rail_h])
            cube([2 * (rail_x - rail_t / 2), 92.0, 2.5]);
    }
}


// ============================================================================
// 5. ЦЕНТРАЛЕН МОТОР И РАЗДАТЪЧНА КУТИЯ (2:1 редукция, изход по Y = ±22 mm)
// ============================================================================
module central_motor_transfer_unit() {
    // Визуализация на DC мотор 370 (ф24.4 x 31 mm)
    color("Silver")
    translate([motor_offset_x, -18.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(d = 24.4, h = 31.0);

    color("DimGray")
    translate([motor_offset_x, -26.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(d = 2.0, h = 8.0);

    // Моторно зъбно колело Z=12 (m=0.85, Rp=5.10 mm)
    color("Crimson")
    translate([motor_offset_x, -25.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(r = 5.10 + 0.85, h = 5.5);

    // Раздатъчно зъбно колело Z=24 (m=0.85, Rp=10.20 mm -> a = 15.30 mm)
    color("DarkOrange")
    translate([0, -25.0, transfer_z])
    rotate([-90, 0, 0])
        cylinder(r = 10.20 + 0.85, h = 5.5);

    // Централен вал на раздатъчната кутия (X=0, Z=44, Y=-22..+22) + 2x MR128 + вилки
    color("Gold")
    translate([0, -transfer_uj_y, transfer_z])
    rotate([-90, 0, 0])
        cylinder(d = 5.0, h = 2 * transfer_uj_y);

    color("LightSlateGray", 0.7)
    for (y0 = [-14.0, 10.5])
        translate([0, y0, transfer_z])
        rotate([-90, 0, 0])
            _sc_bearing(12.0, 8.0, 3.5);

    for (sy = [-1, 1]) {
        color("DimGray")
        translate([0, sy * transfer_uj_y, transfer_z])
        rotate([sy > 0 ? -90 : 90, 0, 0])
            cardan_yoke();
    }

    // Две лагерни стойки на раздатъчната кутия (Z = 23.0 .. 52.0 mm)
    color("SteelBlue", 0.85)
    for (y0 = [-14.5, 10.0])
        difference() {
            union() {
                translate([-14.0, y0, 23.0]) cube([28.0, 4.5, 22.0]);
                translate([0, y0, transfer_z]) rotate([-90, 0, 0]) cylinder(d = 16.5, h = 4.5);
                if (y0 < 0) {
                    translate([motor_offset_x, y0 - 3.5, motor_z])
                    rotate([-90, 0, 0])
                        cylinder(d = 26.5, h = 3.5);
                }
            }
            translate([0, y0 - 0.5, transfer_z]) rotate([-90, 0, 0]) cylinder(d = 12.15, h = 5.5);
            if (y0 < 0) {
                translate([motor_offset_x, y0 - 4.0, motor_z])
                rotate([-90, 0, 0])
                    cylinder(d = 8.0, h = 5.0);
            }
        }
}


// ============================================================================
// 6. ПОМОЩНИ ДИНАМИЧНИ МОДУЛИ: ПРУЖИНА ф8x10, 4-LINK НОСАЧ, ТЕЛЕСКОПИЧЕН КАРДАН
// ============================================================================
module coil_spring_8x10(h_curr = 8.5) {
    coils = 5.5;
    steps = 66;
    r_mid = (spring_od - spring_wire_d) / 2;
    for (i = [0 : steps - 1]) {
        t0 = i / steps;
        t1 = (i + 1) / steps;
        p0 = [r_mid * cos(t0 * coils * 360), r_mid * sin(t0 * coils * 360), spring_wire_d / 2 + t0 * (h_curr - spring_wire_d)];
        p1 = [r_mid * cos(t1 * coils * 360), r_mid * sin(t1 * coils * 360), spring_wire_d / 2 + t1 * (h_curr - spring_wire_d)];
        hull() {
            translate(p0) sphere(d = spring_wire_d, $fn = 12);
            translate(p1) sphere(d = spring_wire_d, $fn = 12);
        }
    }
}

module suspension_link(p1, p2) {
    v   = p2 - p1;
    len = norm(v);
    if (len > 0.1) {
        hull() {
            translate(p1) sphere(d = 4.5, $fn = 16);
            translate(p2) sphere(d = 4.5, $fn = 16);
        }
        for (p = [p1, p2]) {
            difference() {
                translate(p) rotate([0, 90, 0]) cylinder(d = 7.5, h = 4.5, center = true, $fn = 24);
                translate(p) rotate([0, 90, 0]) cylinder(d = 3.1, h = 6.0, center = true, $fn = 24);
            }
        }
    }
}

module telescopic_driveshaft(p_axle, p_transfer) {
    v   = p_transfer - p_axle;
    len = norm(v);
    dir = v / len;
    ang_y = acos(dir[2]);
    ax_rot = cross([0, 0, 1], dir);

    color("Gold")
    translate(p_axle)
    rotate(a = norm(ax_rot) > 1e-5 ? ang_y : (dir[2] < 0 ? 180 : 0),
           v = norm(ax_rot) > 1e-5 ? ax_rot : [1, 0, 0]) {
        // Външна квадратна втулка откъм моста
        translate([0, 0, 3.0])
            cylinder(d = 7.2, h = len * 0.55, $fn = 24);
        // Вътрешен плъзгащ се вал откъм раздатъчната кутия
        translate([0, 0, len * 0.35])
            cylinder(d = 5.0, h = len * 0.65 - 3.0, $fn = 24);
        // Двата шарнирни кръста
        sphere(d = 5.8, $fn = 20);
        translate([0, 0, len]) sphere(d = 5.8, $fn = 20);
    }
}

module cardan_yoke() {
    difference() {
        union() {
            translate([0, 0, -4.5]) cylinder(d = 7.6, h = 4.5, $fn = 24);
            for (sx = [-1, 1])
                translate([sx * 2.8, 0, 1.5]) cube([1.6, 4.5, 5.0], center = true);
        }
        translate([0, 0, -5.0]) cylinder(d = 5.1, h = 6.0, $fn = 24);
        rotate([0, 90, 0]) translate([0, 0, 0]) cylinder(d = 2.0, h = 10.0, center = true, $fn = 16);
    }
}

module _sc_bearing(od, id, w) {
    difference() {
        cylinder(d = od, h = w, $fn = 36);
        translate([0, 0, -0.5]) cylinder(d = id, h = w + 1.0, $fn = 36);
    }
}


// ============================================================================
// 7. КОМПАКТНА 90° СПИРАЛНА КОНУСНА ПРЕДАВКА (m=0.85, Z=12, 1:1)
// ============================================================================
module compact_spiral_bevel_gear(hand = 1) {
    cone_slices    = 10;
    involute_steps = 6;
    pitch_angle    = 45;
    R_pitch_outer  = bevel_rp;                                   // 5.10 mm
    cone_dist_outer= R_pitch_outer / sin(pitch_angle);           // 7.212 mm
    cone_dist_inner= cone_dist_outer - bevel_fw;                 // 3.412 mm
    apex_z         = bevel_apex_z;                               // 10.50 mm

    difference() {
        union() {
            cylinder(d = bevel_hub_d, h = bevel_hub_h + 0.5, $fn = 48);
            intersection() {
                _bevel_crown(hand, apex_z, cone_slices, involute_steps, pitch_angle,
                             R_pitch_outer, cone_dist_outer, cone_dist_inner);
                cylinder(r = R_pitch_outer + 2 * bevel_m, h = apex_z, $fn = 64);
            }
        }
        translate([0, 0, -1])
            cylinder(d = 5.05, h = apex_z + 2, $fn = 36);
        translate([0, 0, bevel_hub_h * 0.48])
            rotate([0, 90, 0])
                cylinder(d = 2.2, h = bevel_hub_d, $fn = 24);
    }
}

module _bevel_crown(hand, apex_z, cone_slices, involute_steps, pitch_angle,
                    R_pitch_outer, cone_dist_outer, cone_dist_inner) {
    pts_per_tooth = 2 * involute_steps + 2;
    ring_pts = bevel_z * pts_per_tooth;

    all_points = [
        for (s = [0 : cone_slices])
            let (
                t = s / cone_slices,
                cd = cone_dist_outer - t * bevel_fw,
                scale_f = cd / cone_dist_outer,
                m_local = bevel_m * scale_f,
                twist = hand * ((cone_dist_outer - cd) / R_pitch_outer) * tan(bevel_spiral) * (180 / PI)
            )
            each _bevel_ring(cd, m_local, twist, apex_z, involute_steps, pitch_angle)
    ];

    side_faces = [
        for (s = [0 : cone_slices - 1])
            for (i = [0 : ring_pts - 1])
                let (i_next = (i + 1) % ring_pts, r0 = s * ring_pts, r1 = (s + 1) * ring_pts)
                [r0 + i, r0 + i_next, r1 + i_next, r1 + i]
    ];

    outer_center_idx = len(all_points);
    inner_center_idx = len(all_points) + 1;
    outer_cap_z = apex_z - cone_dist_outer * cos(pitch_angle);
    inner_cap_z = apex_z - cone_dist_inner * cos(pitch_angle);
    final_points = concat(all_points, [[0, 0, outer_cap_z], [0, 0, inner_cap_z]]);

    outer_cap_faces = [
        for (i = [0 : ring_pts - 1])
            let (i_next = (i + 1) % ring_pts)
            [outer_center_idx, i_next, i]
    ];
    last_ring_start = cone_slices * ring_pts;
    inner_cap_faces = [
        for (i = [0 : ring_pts - 1])
            let (i_next = (i + 1) % ring_pts)
            [inner_center_idx, last_ring_start + i, last_ring_start + i_next]
    ];

    polyhedron(points = final_points, faces = concat(side_faces, outer_cap_faces, inner_cap_faces), convexity = 10);
}

function _bevel_ring(cd, m_loc, twist, apex_z, involute_steps, pitch_angle) =
    let (
        z_v = bevel_z / cos(pitch_angle),
        r_p = (m_loc * z_v) / 2,
        r_b = r_p * cos(bevel_pa),
        r_a = r_p + 1.0 * m_loc,
        r_r = max(r_p - 1.2 * m_loc, r_b * 0.92),
        backlash_ang = (bevel_backlash / r_p) * (180 / PI),
        half_thick_ang = (90 / z_v) - (backlash_ang / 2),
        inv_p = tan(bevel_pa) * (180 / PI) - bevel_pa,
        base_half_ang = half_thick_ang + inv_p,
        t_max = sqrt(max(0, pow(r_a / r_b, 2) - 1)),
        t_min = sqrt(max(0, pow(r_r / r_b, 2) - 1))
    )
    [
        for (k = [0 : bevel_z - 1])
            let (tc = k * (360 / bevel_z) + twist)
            each concat(
                [_map_sphere(cd, r_r - r_p, tc - (180 / bevel_z), apex_z, pitch_angle)],
                [for (j = [0 : involute_steps - 1])
                    let (
                        u = t_min + (t_max - t_min) * (j / (involute_steps - 1)),
                        r_u = r_b * sqrt(1 + u * u),
                        inv_u = (u - atan(u) * PI / 180) * (180 / PI),
                        ang_off = (base_half_ang - inv_u) / cos(pitch_angle)
                    )
                    _map_sphere(cd, r_u - r_p, tc - ang_off, apex_z, pitch_angle)
                ],
                [for (j = [involute_steps - 1 : -1 : 0])
                    let (
                        u = t_min + (t_max - t_min) * (j / (involute_steps - 1)),
                        r_u = r_b * sqrt(1 + u * u),
                        inv_u = (u - atan(u) * PI / 180) * (180 / PI),
                        ang_off = (base_half_ang - inv_u) / cos(pitch_angle)
                    )
                    _map_sphere(cd, r_u - r_p, tc + ang_off, apex_z, pitch_angle)
                ],
                [_map_sphere(cd, r_r - r_p, tc + (180 / bevel_z), apex_z, pitch_angle)]
            )
    ];

function _map_sphere(cd, dr, theta, apex_z, pitch_angle) =
    let (
        phi = pitch_angle + (dr / cd) * (180 / PI),
        r_xy = cd * sin(phi),
        z_pos = apex_z - cd * cos(phi)
    )
    [r_xy * cos(theta), r_xy * sin(theta), z_pos];
