// ============================================================================
// 4x4 ОКАЧВАНЕ (4-LINK + ПРУЖИНИ Ф8x10 mm), РАМА, ЦЕНТРАЛНА РАЗДАТЪЧНА КУТИЯ,
// DOGBONE (КУЧЕШКИ КОСТИ) КАРДАНИ И СТОЙКА ЗА КОМБИНИРАНИЯ ПИНЬОН 16T/17T
//
// Координатна система на автомобила:
//   X = 0 : надлъжна ос на симетрия (-X ляво, +X дясно)
//   Y = 0 : среда на междуосието (-Y ПРЕДЕН мост, +Y ЗАДЕН мост)
//   Z = 0 : земя (ос на колелата Z = 21.50 mm, ос на диференциала Z = 36.155 mm)
// ============================================================================

use <diferential-small/Defential Stand Bottom.scad>
use <diferential-small/Flanges + Planet Gears.scad>
use <wheel-and-transmission/Single Dogbone Shaft.scad>
use <wheel-and-transmission/Spring Holding Bracket.scad>

$fn = 64;

/* [Избор на изглед за самостоятелно отваряне] */
// 0 = Пълна рама + окачване + dogbone кардани + раздатъчна кутия + стойки на комбинираните пиньони
// 1 = Надлъжни греди на рамата (2 бр. легнали на Z = 0 за печат)
// 2 = Централна плоча (skid plate) + напречни греди (за печат)
// 3 = 8x Носачи 4-link (4 долни + 4 горни триъгълни, легнали за печат)
// 4 = Комбиниран пиньон (16T/17T) + чашка (17T) + стойка + капак за печат
// 5 = Централна dogbone полуоска (кучешка кост) за печат
// 6 = Комплект за печат на пружинното окачване (4x горни кули + 4x долни конзоли за пружини, БЕЗ подпори)
susp_view = 0;

/* [Параметри от модела на диференциала и стойката] */
wheel_d        = 43.0;
wheel_axis_h   = wheel_d / 2;                               // 21.50 mm
a_final        = stand_param("wheel_axis_drop");            // 14.655 mm
diff_axis_h    = wheel_axis_h + a_final;                    // 36.155 mm
stand_center_z = stand_param("stand_center_z");             // 29.655 mm
stand_base_h   = stand_param("stand_base_h");               // 3.00 mm
center_raise   = stand_param("center_raise");               // 6.50 mm
center_deck_top= stand_param("center_deck_top");            // 9.50 mm
center_bottom_z= stand_param("center_bottom_z");            // 5.50 mm
stand_bottom_h = diff_axis_h - stand_center_z;              // 6.50 mm над земята
deck_top_car_z = stand_bottom_h + center_deck_top;          // 16.00 mm над земята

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
ring_beta      = carrier_param("ring_beta");                // 20.0
carrier_gap    = carrier_param("carrier_gap");              // 28.0
flange_thick   = carrier_param("flange_thick");             // 6.0
pinion_z       = 16;                                        // Комбиниран шевронен пиньон Z=16
a_drive        = ring_m * ((ring_z + pinion_z) / 2 + ring_x * 0.85) + 0.05; // 25.85 mm

/* [Междуосие и пружини (височина 10.0 mm, диаметър 8.0 mm)] */
wheelbase      = 210.0; // Междуосие: преден мост на Y = -105.0, заден на Y = +105.0
spring_od      = 8.0;   // Външен диаметър на металните пружини
spring_free_h  = 10.0;  // Свободна височина на пружината
spring_ride_h  = 8.5;   // Работна височина под теглото на колата (1.5 mm преднатяг)
spring_wire_d  = 0.7;   // Диаметър на телта (визуален)
spring_cup_id  = 8.5;   // Вътрешен диаметър на чашките за пружината (+0.5 mm хлабина за наклон)
spring_cup_od  = 11.5;  // Външен диаметър на чашките (1.5 mm стена)
wb_center_x    = wb_x0 + wb_total_w / 2;              // 41.70 mm (център на MR128 стойката 38.45..44.95)
sb_bearing_cx  = spring_bracket_param("bearing_cx");      // 19.00 mm
sb_thickness   = spring_bracket_param("thickness");       // 6.60 mm
sb_nest_z      = spring_bracket_param("nest_z");          // 5.00 mm
sb_nest_depth  = spring_bracket_param("nest_depth");      // 1.00 mm
spring_x       = wb_center_x - sb_thickness / 2 + sb_nest_z; // 43.40 mm (център на леглото ф8.2 на Spring Holding Bracket)
spring_z0      = wheel_axis_h + sb_bearing_cx - sb_nest_depth; // 39.50 mm (дъно на леглото ф8.2 x 1.0 mm)
spring_upper_z = spring_z0 + spring_ride_h;               // 48.00 mm горно легло на пружината при статичен клиренс
spring_rim_h   = 1.8;   // Дълбочина на горната чашка (Z = 46.20..48.00, +1.70 mm над конзолата при ход +4.0 mm)
spring_droop_lim = -1.0; // Ограничител на провисването (пружината остава свита на 9.5 mm)
spring_seat_z  = spring_upper_z + 7.5; // 55.50 mm цил. джоб ф7.6 в горната кула (конусно легло 45° за винт M3x20)
captive_screw_len = 20.0; // Стандартна дължина на водещия болт M3x20 (4.05 mm резба под дъното на леглото)

/* [Надлъжна рама (Ladder Frame) + отделни горни пружинни кули] */
rail_x         = 33.0;                   // Ос на плоските греди (30.5..35.5 mm, чисто от MR128 капак и пружинната кула)
rail_t         = 5.0;                    // Дебелина на гредите по X
rail_h         = 8.0;                    // Височина на гредите (Z = 51.0..59.0 mm)
rail_z0        = spring_upper_z + 3.0;   // 51.00 mm (+3.0 mm над горната чашка на пружината)
rail_half_y    = wheelbase / 2 + 27.0;   // 132.0 mm -> броните са при Y = ±129.0 mm
bumper_y       = 129.0;
tower_key_y    = 8.0;                    // Ширина по Y на шпонката на горната пружинна кула
tower_key_z    = 4.0;                    // Дълбочина от горния ръб на гредата (Z = 55.0..59.0 mm)
tower_bolt_dy  = 10.0;                   // Междуосие на двата хоризонтални болта M3x10 на кулата (±10 mm)
tower_cap_h    = 2.0;                    // Горна капачка на кулата над гредата (Z = 59.0..61.0 mm)

/* [Комбиниран пиньон 16T/17T и централна 90° конусна чашка (X=0, Y_ax = 25.85)] */
bevel_m          = 0.90;
bevel_z          = 17;
bevel_fw         = 5.5;
bevel_spiral     = 30;
bevel_pa         = 20;
bevel_backlash   = 0.10;
bevel_rp         = bevel_m * bevel_z / 2;       // 7.65 mm
mate_hub_h       = 11.5;                        // Задна чашка (8.0 mm 2x6700 + преход до конуса)
bevel_apex_z     = mate_hub_h + bevel_rp;       // 19.15 mm
bevel_cup_mouth_y= a_drive + bevel_apex_z;      // 45.00 mm (отвор на чашката при +Y)
bevel_ball_y     = bevel_cup_mouth_y - 4.0;     // 41.00 mm (център на сферата в чашката на моста)

/* [Централен мотор и раздатъчна кутия (2:1 редукция, без колизии с плочите)] */
transfer_z       = 36.5;   // Ниво на централния вал (+1.3 mm над skid plate, почти хоризонтални dogbone полуоски)
transfer_cup_y   = 30.5;   // Външен ръб на предната/задната dogbone чашка при раздатката (Y = ±30.5 mm)
transfer_ball_y  = 26.5;   // Център на сферата в чашката на раздатката (полуоски ~37.5 mm)
motor_offset_x   = 15.30;  // Моторът е вляво/вдясно от вала при Z = 36.5 -> a = 15.30 mm за Z=12 -> Z=24 (m=0.85)
motor_z          = 36.5;   // Мотор OD 24.4 -> Z = 24.3..48.7 (+1.3 mm над skid, +2.3 mm под батерията!)

/* [Точки за 4-link носачите (проверени за 0 колизии при ход -2.0 .. +4.0 mm)] */
front_lower_axle = [-34.0, -(wheelbase / 2 - 25.0), 18.0];
front_lower_ch   = [-28.0, -30.0,                   20.0];
front_upper_axle = [-25.4, -(wheelbase / 2 - 16.0), 48.5];
front_upper_ch   = [-22.0, -34.0,                   46.5];

// Достъп до параметрите от други файлове
function chassis_param(key) =
    let (t = [
        ["wheelbase", wheelbase],
        ["spring_od", spring_od],
        ["spring_free_h", spring_free_h],
        ["spring_ride_h", spring_ride_h],
        ["spring_x", spring_x],
        ["spring_z0", spring_z0],
        ["rail_x", rail_x],
        ["rail_z0", rail_z0],
        ["diff_axis_h", diff_axis_h],
        ["wheel_axis_h", wheel_axis_h],
        ["a_drive", a_drive],
        ["bevel_ball_y", bevel_ball_y],
        ["transfer_ball_y", transfer_ball_y]
    ], i = search([key], t)[0])
    assert(is_num(i), str("chassis_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if (susp_view == 0) {
    full_chassis_and_suspension(susp_f = 0, susp_r = 0);
    translate([0, -wheelbase / 2, 0]) axle_suspension_hardware(is_rear = false);
    translate([0,  wheelbase / 2, 0]) rotate([0, 0, 180]) axle_suspension_hardware(is_rear = true);
}
else if (susp_view == 1) {
    for (sx = [-1, 1])
        translate([sx * 24, 0, rail_t / 2])
        rotate([0, 90, 0])
        translate([-rail_x, 0, -(rail_z0 + rail_h / 2)])
            chassis_side_rail(side = 1);
}
else if (susp_view == 2) {
    translate([0, 0, -20.0])
        chassis_skid_and_crossmembers();
}
else if (susp_view == 3) {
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
    translate([-28, 0, 0]) {
        herringbone_gear_3d(z = pinion_z, m_val = ring_m, w = 6.0, beta_val = ring_beta, x_val = 0, hand = -1);
        translate([0, 0, 5.5]) cylinder(d = 12.0, h = 6.5);
        _sc_spiral_bevel(z_b = bevel_z, m_b = bevel_m, fw_b = bevel_fw, hand = 1, apex_z = 20.0);
    }
    translate([28, 0, 0])
        _sc_mating_bevel_cup();
    translate([0, -45, 20.155]) pinion_bevel_stand_scad();
    translate([0,  45, 19.15]) rotate([-90, 0, 0]) translate([0, -46.50, 0]) bevel_cup_cap_scad();
}
else if (susp_view == 5) {
    _sc_center_dogbone_body(shaft_len = (wheelbase / 2 - bevel_ball_y) - transfer_ball_y);
}
else if (susp_view == 6) {
    // 4x горни пружинни кули (с главата надолу на Z=0, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-36 + i * 24, -22, 0])
            upper_spring_tower_print();

    // 4x конзоли за пружини Spring Holding Bracket (легнали на плоската страна Z=0)
    for (i = [0 : 3])
        translate([-48 + i * 32, 24, 0])
            spring_holding_bracket();
}


// ============================================================================
// 1. ЦЯЛАТА НАДСТРОЙКА: РАМА + ОКАЧВАНЕ + МОТОР + РАЗДАТКА + DOGBONE ПОЛУОСКИ
// ============================================================================
module full_chassis_and_suspension(susp_f = 0, susp_r = 0) {
    chassis_ladder_frame();
    central_motor_transfer_unit();

    // 4x Пружини ф8x10 mm + 4x водещи ограничителни болта M3x20 (реагират динамично на susp_f и susp_r)
    for (sx = [-1, 1]) {
        color("Silver")
        translate([sx * spring_x, -wheelbase / 2, spring_z0 + susp_f])
            coil_spring_8x10(h_curr = max(4.2, spring_ride_h - susp_f));
        color("DimGray")
        translate([sx * spring_x, -wheelbase / 2, (spring_seat_z - 1.05 - spring_droop_lim) + susp_f])
            captive_m3_guide_screw(len = captive_screw_len);

        color("Silver")
        translate([sx * spring_x,  wheelbase / 2, spring_z0 + susp_r])
            coil_spring_8x10(h_curr = max(4.2, spring_ride_h - susp_r));
        color("DimGray")
        translate([sx * spring_x,  wheelbase / 2, (spring_seat_z - 1.05 - spring_droop_lim) + susp_r])
            captive_m3_guide_screw(len = captive_screw_len);
    }

    // 4x Долни + 4x Горни триъгълни носача (4-link)
    for (sx = [-1, 1]) {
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

    // Предна и задна централна полуоска-кучешка кост (dogbone, сфери + ф1.5 щифтове в чашките)
    center_dogbone_shaft([0, -wheelbase / 2 + bevel_ball_y, diff_axis_h + susp_f],
                         [0, -transfer_ball_y, transfer_z]);
    center_dogbone_shaft([0,  wheelbase / 2 - bevel_ball_y, diff_axis_h + susp_r],
                         [0,  transfer_ball_y, transfer_z]);
}


// ============================================================================
// 2. ВСИЧКИ ЕЛЕМЕНТИ НА ОКАЧВАНЕТО + СТОЙКА И КОМБИНИРАН ПИНЬОН 16T/17T
// Локални координати на моста: X = 0 център, +Y = навътре към средата на колата,
// Z = 0 земя.
// ============================================================================
module axle_suspension_hardware(is_rear = false) {
    // А) 2x Конзоли Spring Holding Bracket върху MR128 стойките (легло ф8.2x1.0 при X=±43.40, Z_дъно=39.50)
    for (sx = [-1, 1])
        mirror([sx < 0 ? 1 : 0, 0, 0])
        color("MediumSeaGreen")
        translate([wb_center_x - sb_thickness / 2, 0, wheel_axis_h + sb_bearing_cx])
        rotate([0, 90, 0])
            spring_holding_bracket();

    // Б) 2x Долни 4-link конзоли (завинтват се отдолу под ушите на центъра Z=9.5..12.0, ухо при X=±34, Y=25, Z=18)
    for (sx = [-1, 1])
        lower_link_bracket(sx);

    // В) 2x Горни 4-link кули (завинтват се отгоре на +Y ушите на MR128 капаците Z=40.25, ухо при X=±25.4, Y=16, Z=48.5)
    for (sx = [-1, 1])
        upper_link_tower(sx);

    // Г) Стойка pinion_bevel_stand + полукапак + комбиниран пиньон 16T/17T + чашка 17T (от Build123d)
    translate([0, 0, diff_axis_h])
        pinion_bevel_unit();
}

// Долна 4-link конзола (под ушите ±25.4, 21.0, Z=9.5..12.0 -> навън до X=±34.0, Y=25.0, Z=18.0)
module lower_link_bracket(sx) {
    ax_x = sx * abs(front_lower_axle[0]); // ±34.0
    ax_y = 25.0;
    ax_z = front_lower_axle[2];           // 18.0
    ear_x = sx * 25.4;

    color("RoyalBlue")
    difference() {
        union() {
            hull() {
                translate([ear_x, 21.0, 9.5]) cylinder(d = 9.0, h = 2.5);
                translate([ax_x,  21.0, 9.5]) cube([6.0, 7.0, 2.5], center = true);
            }
            hull() {
                translate([ax_x, 21.0, 10.75]) cube([6.0, 7.0, 2.5], center = true);
                translate([ax_x, ax_y, ax_z]) rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
            }
        }
        translate([ear_x, 21.0, 8.5]) cylinder(d = 3.4, h = 5.0);
        translate([ax_x, ax_y, ax_z]) rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
    }
}

// Горна 4-link кула (върху +Y ухото на MR128 капака при Z=40.255 -> X=±25.4, Y=16.0, Z=48.5)
module upper_link_tower(sx) {
    cap_top_z = diff_axis_h + 4.10; // 40.255 mm (горна повърхност на ухото на полукапака)
    tx = sx * abs(front_upper_axle[0]); // ±25.4
    ty = 16.0;
    tz = front_upper_axle[2];           // 48.5

    color("RoyalBlue")
    difference() {
        union() {
            translate([tx - 3.0, 8.2, cap_top_z])
                cube([6.0, 6.0, 2.5]);
            hull() {
                translate([tx - 3.0, 10.0, cap_top_z]) cube([6.0, 4.2, 2.5]);
                translate([tx, ty, tz]) rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
            }
        }
        translate([tx, 11.2, cap_top_z - 1.0]) cylinder(d = 3.4, h = 5.0);
        translate([tx, ty, tz]) rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
    }
}


// ============================================================================
// 3. МОДУЛ НА КОМБИНИРАНИЯ ПИНЬОН 16T/17T, ЧАШКАТА И СТОЙКАТА (X=0, Y=0, Z=0 е ос на дифа)
// ============================================================================
module pinion_bevel_unit() {
    pinion_bevel_stand_scad();
    bevel_cup_cap_scad();

    // Комбиниран пиньон: 16T шеврон (X=-20..-14) + шийка ф12 + 17T спирален конус (връх X=0)
    translate([-20.0, a_drive, 0])
    rotate([0, 90, 0])
    rotate([0, 0, 5.625]) {
        color("Crimson") {
            difference() {
                union() {
                    herringbone_gear_3d(z = pinion_z, m_val = ring_m, w = 6.0,
                                        beta_val = ring_beta, x_val = 0.0, hand = -1);
                    translate([0, 0, 5.5])
                        cylinder(d = 12.0, h = 6.5);
                    _sc_spiral_bevel(z_b = bevel_z, m_b = bevel_m, fw_b = bevel_fw,
                                     hand = 1, apex_z = 20.0);
                }
                translate([0, 0, -1.0]) cylinder(d = 8.08, h = 13.5);
                translate([0, 0, -1.0]) cylinder(d = 5.30, h = 18.0);
            }
        }
    }

    // 2x MR85 (5x8x2.5 mm) + дистанционна втулка + неподвижна ос ф5.0 x 40 mm
    color("LightSlateGray", 0.75)
    for (x0 = [-20.0, -10.0])
        translate([x0, a_drive, 0])
        rotate([0, 90, 0])
            _sc_bearing(8.0, 5.0, 2.5);

    color("SteelBlue")
    translate([-17.5, a_drive, 0])
    rotate([0, 90, 0])
        _sc_bearing(7.95, 6.60, 7.5);

    color("DimGray")
    translate([-25.0, a_drive, 0])
    rotate([0, 90, 0])
        cylinder(d = 5.0, h = 40.0);

    // Насрещно 17T конусно колело с интегрирана чашка при X = 0.000 mm (отвор на Y = +45.0 mm)
    translate([0, bevel_cup_mouth_y, 0])
    rotate([90, 0, 0])
    rotate([0, 0, -0.40])
        _sc_mating_bevel_cup();

    // 2x 6700 (10x15x4 mm) лагери при Y = 37.00 .. 45.00 mm
    color("LightSlateGray", 0.75)
    for (y0 = [37.0, 41.0])
        translate([0, y0, 0])
        rotate([-90, 0, 0])
            _sc_bearing(15.0, 10.0, 4.0);
}

// Точна OpenSCAD реплика на pinion_bevel_stand.py (локални координати спрямо центъра на диференциала)
module pinion_bevel_stand_scad() {
    stand_top_z = center_deck_top - stand_center_z; // -20.155 mm (Z_car = 16.00 mm)
    base_top_z  = stand_top_z + 4.0;                // -16.155 mm
    ear_x       = stand_inner_gap / 2 + total_boss_w / 2; // 25.40 mm
    ear_y       = stand_depth / 2 + ear_ext - mount_boss_d / 2; // 21.00 mm
    cradle_y0   = 36.95;
    cradle_len  = 9.55; // 36.95 .. 46.50

    color("SteelBlue", 0.90)
    difference() {
        union() {
            // Плоска основа + уши + стабилизиращ език зад диференциала + преход до люлката 6700
            translate([-ear_x, ear_y - 5.0, stand_top_z])
                cube([2 * ear_x, 10.0, 4.0]);
            for (sx = [-1, 1])
                translate([sx * ear_x, ear_y, stand_top_z])
                    cylinder(d = 10.0, h = 4.0);
            translate([-18.5, 10.5, stand_top_z])
                cube([37.0, ear_y - 10.5, 4.0]);
            translate([0, 0, stand_top_z])
                linear_extrude(height = 4.0)
                    polygon([
                        [-ear_x, ear_y], [ear_x, ear_y], [ear_x, a_drive + 5.0],
                        [14.2, cradle_y0 + 1.5], [14.2, cradle_y0 + cradle_len],
                        [-14.2, cradle_y0 + cradle_len], [-14.2, cradle_y0 + 1.5],
                        [-ear_x, a_drive + 5.0]
                    ]);

            // Лява опора за ос ф5 mm (X = -25.0..-20.5) + втулка 0.5 mm (X = -20.5..-20.0)
            translate([-25.0, a_drive - 6.0, base_top_z - 0.1])
                cube([4.5, 12.0, -base_top_z + 0.1]);
            translate([-25.0, a_drive, 0]) rotate([0, 90, 0]) cylinder(d = 12.0, h = 4.5);
            translate([-20.6, a_drive, 0]) rotate([0, 90, 0]) cylinder(d = 6.6, h = 0.6);

            // Дясна опора за ос ф5 mm (X = +10.0..+15.0)
            translate([10.0, a_drive - 6.0, base_top_z - 0.1])
                cube([5.0, 12.0, -base_top_z + 0.1]);
            translate([10.0, a_drive, 0]) rotate([0, 90, 0]) cylinder(d = 12.0, h = 5.0);

            // Долно легло за 2x 6700 (срязано на Z <= 0.00)
            intersection() {
                union() {
                    translate([0, cradle_y0, 0]) rotate([-90, 0, 0]) cylinder(d = 21.0, h = cradle_len);
                    translate([-10.5, cradle_y0, base_top_z - 0.1]) cube([21.0, cradle_len, -base_top_z + 0.1]);
                    translate([-14.2, cradle_y0, -6.0]) cube([28.4, cradle_len, 6.0]);
                }
                translate([-25, 30, -50]) cube([50, 25, 50]);
            }

            // Странични ребра под люлката (Z <= -11.50 mm)
            for (sx = [-1, 1])
                translate([sx * 12.7 - 1.5, a_drive, base_top_z - 0.1])
                    cube([3.0, cradle_y0 - a_drive + 1.0, -11.50 - base_top_z + 0.1]);
        }

        // Отвори M3 в ушите + достъп за шестогран при (-25.4, 21.0)
        for (sx = [-1, 1])
            translate([sx * ear_x, ear_y, stand_top_z - 1.0]) cylinder(d = 3.4, h = 6.0);
        translate([-ear_x, ear_y, base_top_z]) cylinder(d = 6.4, h = 11.655);
        translate([-ear_x, ear_y, base_top_z]) cylinder(d = 3.6, h = 30.0);

        // Отвор ф5.05 mm за оста
        translate([-26.0, a_drive, 0]) rotate([0, 90, 0]) cylinder(d = 5.05, h = 42.0);

        // Легло ф15.10 mm за 2x 6700 + външен аксиален борд ф13.0 mm
        translate([0, cradle_y0 - 0.5, 0]) rotate([-90, 0, 0]) cylinder(d = 15.10, h = 8.55);
        translate([0, cradle_y0 + 7.55, 0]) rotate([-90, 0, 0]) cylinder(d = 13.00, h = 2.50);

        for (sx = [-1, 1])
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, -6.5]) cylinder(d = 2.65, h = 7.0);
    }
}

module bevel_cup_cap_scad() {
    cradle_y0  = 36.95;
    cradle_len = 9.55;
    color("CadetBlue", 0.90)
    difference() {
        intersection() {
            union() {
                translate([0, cradle_y0, 0]) rotate([-90, 0, 0]) cylinder(d = 21.0, h = cradle_len);
                translate([-14.2, cradle_y0, 0.10]) cube([28.4, cradle_len, 4.0]);
            }
            translate([-25, 30, 0.10]) cube([50, 25, 20]);
        }
        translate([0, cradle_y0 - 0.5, 0]) rotate([-90, 0, 0]) cylinder(d = 15.10, h = 8.55);
        translate([0, cradle_y0 + 7.55, 0]) rotate([-90, 0, 0]) cylinder(d = 13.00, h = 2.50);
        for (sx = [-1, 1])
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, 0.0]) cylinder(d = 3.4, h = 5.0);
    }
}

// Точна OpenSCAD реплика на mating_bevel_cup_17T (чашка = колесната главина 10.1x8, ID=6.0, слот 5x1.8)
module _sc_mating_bevel_cup() {
    color("Gold")
    difference() {
        union() {
            _sc_spiral_bevel(z_b = bevel_z, m_b = bevel_m, fw_b = bevel_fw,
                             hand = -1, apex_z = bevel_apex_z);
            cylinder(d = 10.10, h = 8.0);
            translate([0, 0, 8.0]) cylinder(d = 12.0, h = 3.5);
        }
        translate([0, 0, -0.1]) cylinder(d = 6.0, h = 6.6);
        translate([0, 0, 6.5]) sphere(d = 6.0);
        translate([0, 0, -0.1]) cylinder(d1 = 7.0, d2 = 6.0, h = 0.8);
        hull() {
            translate([0, 0, 2.4]) rotate([90, 0, 0]) cylinder(d = 1.80, h = 14.0, center = true);
            translate([0, 0, 5.6]) rotate([90, 0, 0]) cylinder(d = 1.80, h = 14.0, center = true);
        }
        translate([0, 0, -1.0]) cylinder(d = 2.5, h = 18.0);
    }
}


// ============================================================================
// 4. РАМА НА АВТОМОБИЛА (ПЛОСКИ ГРЕДИ + ОТДЕЛНИ ГОРНИ ПРУЖИННИ КУЛИ + SKID PLATE)
// ============================================================================
module chassis_ladder_frame() {
    for (sx = [-1, 1])
        chassis_side_rail(side = sx);
    for (sx = [-1, 1], sy = [-1, 1])
        translate([0, sy * wheelbase / 2, 0])
        rotate([0, 0, sx < 0 ? 180 : 0])
            upper_spring_tower();
    chassis_skid_and_crossmembers();
}

module chassis_side_rail(side = 1) {
    x_pos    = side * rail_x;
    x_in     = (side > 0) ? (x_pos - rail_t / 2) : (x_pos + rail_t / 2);
    in_dir   = (side > 0) ? 1 : -1; // Посока от вътрешното лице навътре през гредата
    z_mid    = rail_z0 + rail_h / 2;
    cs_depth = 1.65;
    cs_top_d = 5.4;

    color("SteelBlue")
    difference() {
        // Чиста плоска надлъжна греда (Z = 51.0..59.0 mm, Y = -132..+132 mm, БЕЗ надвеси за печат!)
        translate([x_pos - rail_t / 2, -rail_half_y, rail_z0])
            cube([rail_t, 2 * rail_half_y, rail_h]);

        // Монтажни жлебове и 2x отвора M3 (скрита глава отвътре) при Y = ±105 mm за горните кули
        for (sy = [-1, 1]) {
            y_ax = sy * wheelbase / 2;

            // Отворен отгоре шпонков жлеб (ширина 8.30 mm, дълбочина 4.15 mm) -> 0 подпори
            translate([x_pos - rail_t / 2 - 1.0, y_ax - (tower_key_y / 2 + 0.15), rail_z0 + rail_h - (tower_key_z + 0.15)])
                cube([rail_t + 2.0, tower_key_y + 0.30, tower_key_z + 1.0]);

            // 2x хоризонтални проходни отвора ф3.4 mm със скрита фаска M3 от вътрешното лице на гредата
            for (dy = [-tower_bolt_dy, tower_bolt_dy]) {
                translate([x_pos, y_ax + dy, z_mid])
                rotate([0, 90, 0])
                    cylinder(d = 3.4, h = rail_t + 2.0, center = true);

                translate([x_in - in_dir * 0.05, y_ax + dy, z_mid])
                rotate([0, in_dir * 90, 0])
                    cylinder(d1 = cs_top_d + 0.1, d2 = 3.4, h = cs_depth + 0.05);
            }
        }

        // Олекотяващи отвори по надлъжната греда
        for (y = [-78, -56, 56, 78])
            translate([x_pos, y, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 4.0, h = rail_t + 2.0, center = true);
    }
}

// Отделна горна пружинна кула (4 еднакви броя за четирите ъгъла на колата)
// Локални координати: +X страна при Y = 0, Z = координати на колата (Z = 46.20..61.00 mm).
// Принтира се с главата надолу на плоския горен капак (Z_car = 61.00 -> Z_print = 0), 100% БЕЗ подпори.
module upper_spring_tower() {
    x_rail_in  = rail_x - rail_t / 2;   // 30.50 mm
    x_rail_out = rail_x + rail_t / 2;   // 35.50 mm
    flange_t   = 4.5;                   // 35.50..40.00 mm (дълбочина за резба M3x10)
    x_flange_out = x_rail_out + flange_t; // 40.00 mm
    z_rail_top = rail_z0 + rail_h;      // 59.00 mm
    z_top      = z_rail_top + tower_cap_h; // 61.00 mm
    z_cup_bot  = spring_upper_z - spring_rim_h; // 46.20 mm
    z_waist    = spring_seat_z - (7.6 - 3.8) / 2; // 53.60 mm (45° конусно легло -> ф3.8 мм стеснение)
    z_mid      = rail_z0 + rail_h / 2;  // 55.00 mm

    color("DodgerBlue")
    difference() {
        union() {
            // 1. Вертикален монтажен фланец към външното лице на гредата (Z = 51.0..61.0 mm)
            translate([x_rail_out, -14.0, rail_z0])
                cube([flange_t, 28.0, z_top - rail_z0]);

            // 2. Горна шапка (седло) върху гредата (Z = 59.0..61.0 mm, плоска основа за печат)
            translate([x_rail_in, -14.0, z_rail_top])
                cube([x_flange_out - x_rail_in, 28.0, tower_cap_h]);

            // 3. Шпонка, влизаща в горния жлеб на гредата (Z = 55.0..59.0 mm -> ляга директно върху шапката при печат!)
            translate([x_rail_out - 2.5, -tower_key_y / 2, z_rail_top - tower_key_z])
                cube([2.6, tower_key_y, tower_key_z + 0.1]);

            // 4. Ребрен преход от фланеца до цилиндричната кула на пружината (Z = 51.0..61.0 mm)
            hull() {
                translate([x_rail_out, -6.0, rail_z0])
                    cube([flange_t, 12.0, z_top - rail_z0]);
                translate([spring_x, 0, rail_z0])
                    cylinder(d = spring_cup_od, h = z_top - rail_z0);
            }

            // 5. Пружинна чашка / кула при X = 43.40 mm (Z = 46.20..61.00 mm)
            translate([spring_x, 0, z_cup_bot])
                cylinder(d = spring_cup_od, h = z_top - z_cup_bot);
        }

        // А) Горен джоб ф8.5 mm за пружината (Z = 45.70..48.00 mm)
        translate([spring_x, 0, z_cup_bot - 0.5])
            cylinder(d = spring_cup_id, h = spring_rim_h + 0.5);

        // Б) Двуконусен (hourglass) отвор за водещия болт M3x20 (позволява наклон до >12° при артикулация, без подпори)
        translate([spring_x, 0, spring_upper_z - 0.05])
            cylinder(d1 = 5.4, d2 = 3.8, h = z_waist - spring_upper_z + 0.10);

        // В) 45° конусно легло за главата на болта M3x20 (ф3.8 -> ф7.6 при Z = 53.60..55.50 mm)
        translate([spring_x, 0, z_waist - 0.05])
            cylinder(d1 = 3.8, d2 = 7.6, h = (spring_seat_z - z_waist) + 0.10);

        // Г) Горен цилиндричен джоб ф7.6 mm за главата и шестогран/отвертка (Z = 55.50..61.00 mm)
        translate([spring_x, 0, spring_seat_z - 0.05])
            cylinder(d = 7.6, h = (z_top - spring_seat_z) + 1.0);

        // Д) 2x хоризонтални отвора ф2.65 mm за резба M3 от вътрешното лице на гредата (Y = ±10.0 mm)
        for (dy = [-tower_bolt_dy, tower_bolt_dy]) {
            translate([x_rail_out - 0.5, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 2.65, h = flange_t + 1.0);
            translate([x_rail_out - 0.05, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d1 = 2.65 + 0.9, d2 = 2.65, h = 0.45);
        }
    }
}

module upper_spring_tower_print() {
    z_top = rail_z0 + rail_h + tower_cap_h; // 61.00 mm
    translate([-(rail_x + 4.0), 0, z_top])
    rotate([180, 0, 0])
        upper_spring_tower();
}

// Визуализация на водещия болт M3x20 (глава при Z = 0..3 mm, стебло надолу до Z = -len mm)
module captive_m3_guide_screw(len = 20.0) {
    cylinder(d = 5.5, h = 3.0, $fn = 24);
    translate([0, 0, -len])
        cylinder(d = 3.0, h = len + 0.05, $fn = 24);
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

        // В) Вътрешни уши за долните 4-link носачи (Y = ±30, X = ±28, Z = 20.0)
        for (sx = [-1, 1], sy = [-1, 1]) {
            difference() {
                hull() {
                    translate([sx * abs(front_lower_ch[0]), sy * abs(front_lower_ch[1]), front_lower_ch[2]])
                        rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
                    translate([sx * 27.0, sy * 30.0, 20.0]) cube([6.0, 6.0, 3.0], center = true);
                }
                translate([sx * abs(front_lower_ch[0]), sy * abs(front_lower_ch[1]), front_lower_ch[2]])
                    rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
            }
        }

        // Г) Вътрешни уши за горните носачи (Y = ±34, X = ±22, Z = 46.5) + горен мост Z=50.0..52.5 (равен с гредите)
        for (sy = [-1, 1]) {
            translate([-rail_x, sy * abs(front_upper_ch[1]) - 3.0, rail_z0 + rail_h - 2.5])
                cube([2 * rail_x, 6.0, 2.5]);
            for (sx = [-1, 1]) {
                difference() {
                    hull() {
                        translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), front_upper_ch[2]])
                            rotate([0, 90, 0]) cylinder(d = 8.0, h = 6.0, center = true);
                        translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), rail_z0 + rail_h - 1.25])
                            cube([6.0, 6.0, 2.5], center = true);
                    }
                    translate([sx * abs(front_upper_ch[0]), sy * abs(front_upper_ch[1]), front_upper_ch[2]])
                        rotate([0, 90, 0]) cylinder(d = 3.2, h = 8.0, center = true);
                }
            }
        }

        // Д) Предна и задна напречна греда (броня) при Y = ±129 mm (+3.6 mm извън диференциала!)
        for (sy = [-1, 1])
            translate([-rail_x - rail_t / 2, sy * bumper_y - 3.0, rail_z0])
                cube([2 * rail_x + rail_t, 6.0, rail_h]);

        // Е) Горна площадка за батерия и електроника (Z = 59.0..61.5 mm -> ляга върху двете надлъжни греди!)
        translate([-(rail_x + rail_t / 2), -46.0, rail_z0 + rail_h])
            cube([2 * (rail_x + rail_t / 2), 92.0, 2.5]);
    }
}


// ============================================================================
// 5. ЦЕНТРАЛЕН МОТОР И РАЗДАТЪЧНА КУТИЯ (2:1, Z=36.5 mm, dogbone чашки)
// ============================================================================
module central_motor_transfer_unit() {
    // Визуализация на DC мотор 370 (ф24.4 x 31 mm, Y = -14..+17, Z = 24.3..48.7 -> 0 колизии!)
    color("Silver")
    translate([motor_offset_x, -14.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(d = 24.4, h = 31.0);

    color("DimGray")
    translate([motor_offset_x, -26.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(d = 2.0, h = 12.0);

    // Моторно зъбно колело Z=12 (m=0.85, Rp=5.10 mm, Y = -25.0..-19.5)
    color("Crimson")
    translate([motor_offset_x, -25.0, motor_z])
    rotate([-90, 0, 0])
        cylinder(r = 5.10 + 0.85, h = 5.5);

    // Раздатъчно зъбно колело Z=24 (m=0.85, Rp=10.20 mm -> a = 15.30 mm, Y = -25.0..-19.5)
    color("DarkOrange")
    translate([0, -25.0, transfer_z])
    rotate([-90, 0, 0])
        cylinder(r = 10.20 + 0.85, h = 5.5);

    // Централен вал на раздатъчната кутия (X=0, Z=36.5, Y=-22.5..+22.5) + 2x MR128
    color("Gold")
    translate([0, -22.5, transfer_z])
    rotate([-90, 0, 0])
        cylinder(d = 5.0, h = 45.0);

    color("LightSlateGray", 0.7)
    for (y0 = [-18.0, 18.0])
        translate([0, y0, transfer_z])
        rotate([-90, 0, 0])
            _sc_bearing(12.0, 8.0, 3.5);

    // Две dogbone чашки (ID 6.0 x 8.0 mm, Y = -30.5..-22.5 и Y = +22.5..+30.5)
    for (sy = [-1, 1]) {
        color("Gold")
        translate([0, sy * transfer_cup_y, transfer_z])
        rotate([sy > 0 ? 90 : -90, 0, 0])
            _sc_drive_cup_only();
    }

    // Две лагерни стойки на раздатъчната кутия (Y = -18.5..-14.0 и +17.5..+22.0, Z = 23.0..49.8)
    color("SteelBlue", 0.85)
    for (y0 = [-18.5, 17.5])
        difference() {
            union() {
                translate([-14.0, y0, 23.0]) cube([28.0, 4.5, 22.0]);
                translate([0, y0, transfer_z]) rotate([-90, 0, 0]) cylinder(d = 16.5, h = 4.5);
                if (y0 < 0) {
                    translate([motor_offset_x, y0, motor_z])
                    rotate([-90, 0, 0])
                        cylinder(d = 26.5, h = 4.5);
                    translate([0, y0, 23.0]) cube([motor_offset_x, 4.5, 16.0]);
                }
            }
            translate([0, y0 - 0.5, transfer_z]) rotate([-90, 0, 0]) cylinder(d = 12.15, h = 5.5);
            if (y0 < 0) {
                translate([motor_offset_x, y0 - 0.5, motor_z])
                rotate([-90, 0, 0])
                    cylinder(d = 8.0, h = 5.5);
            }
        }
}

module _sc_drive_cup_only() {
    difference() {
        union() {
            cylinder(d = 10.10, h = 8.0);
            translate([0, 0, 8.0]) cylinder(d = 10.10, h = 2.0);
        }
        translate([0, 0, -0.1]) cylinder(d = 6.0, h = 6.6);
        translate([0, 0, 6.5]) sphere(d = 6.0);
        translate([0, 0, -0.1]) cylinder(d1 = 7.0, d2 = 6.0, h = 0.8);
        hull() {
            translate([0, 0, 2.4]) rotate([90, 0, 0]) cylinder(d = 1.80, h = 14.0, center = true);
            translate([0, 0, 5.6]) rotate([90, 0, 0]) cylinder(d = 1.80, h = 14.0, center = true);
        }
        translate([0, 0, -1.0]) cylinder(d = 5.05, h = 4.0);
    }
}


// ============================================================================
// 6. ПОМОЩНИ ДИНАМИЧНИ МОДУЛИ: ПРУЖИНА ф8x10, 4-LINK НОСАЧ, DOGBONE ПОЛУОСКА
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

// Централна dogbone полуоска (кучешка кост с две сфери ф5.8 mm и щифтове ф1.5 x 9.5 mm)
module center_dogbone_shaft(p_axle, p_transfer) {
    v   = p_transfer - p_axle;
    len = norm(v);
    dir = v / len;
    ang_y = acos(dir[2]);
    ax_rot = cross([0, 0, 1], dir);

    translate(p_axle)
    rotate(a = norm(ax_rot) > 1e-5 ? ang_y : (dir[2] < 0 ? 180 : 0),
           v = norm(ax_rot) > 1e-5 ? ax_rot : [1, 0, 0])
        _sc_center_dogbone_body(shaft_len = len);
}

module _sc_center_dogbone_body(shaft_len = 37.5) {
    color("Gold") {
        sphere(d = 5.8, $fn = 24);
        translate([0, 0, shaft_len]) sphere(d = 5.8, $fn = 24);
        cylinder(d = 4.0, h = shaft_len, $fn = 24);
    }
    color("Crimson")
    for (z0 = [0, shaft_len])
        translate([0, 0, z0])
        rotate([0, 90, 0])
            cylinder(d = 1.5, h = 9.5, center = true, $fn = 16);
}

module _sc_bearing(od, id, w) {
    difference() {
        cylinder(d = od, h = w, $fn = 36);
        translate([0, 0, -0.5]) cylinder(d = id, h = w + 1.0, $fn = 36);
    }
}


// ============================================================================
// 7. 90° СПИРАЛНА КОНУСНА ПРЕДАВКА (параметризирана за 17T m=0.90 fw=5.5)
// ============================================================================
module _sc_spiral_bevel(z_b = 17, m_b = 0.90, fw_b = 5.5, hand = 1, apex_z = 20.0) {
    cone_slices    = 10;
    involute_steps = 6;
    pitch_angle    = 45;
    R_pitch_outer  = (m_b * z_b) / 2;
    cone_dist_outer= R_pitch_outer / sin(pitch_angle);
    cone_dist_inner= cone_dist_outer - fw_b;

    intersection() {
        _bevel_crown(z_b, m_b, fw_b, hand, apex_z, cone_slices, involute_steps, pitch_angle,
                     R_pitch_outer, cone_dist_outer, cone_dist_inner);
        cylinder(r = R_pitch_outer + 2 * m_b, h = apex_z, $fn = 64);
    }
}

module _bevel_crown(z_b, m_b, fw_b, hand, apex_z, cone_slices, involute_steps, pitch_angle,
                    R_pitch_outer, cone_dist_outer, cone_dist_inner) {
    pts_per_tooth = 2 * involute_steps + 2;
    ring_pts = z_b * pts_per_tooth;

    all_points = [
        for (s = [0 : cone_slices])
            let (
                t = s / cone_slices,
                cd = cone_dist_outer - t * fw_b,
                scale_f = cd / cone_dist_outer,
                m_local = m_b * scale_f,
                twist = hand * ((cone_dist_outer - cd) / R_pitch_outer) * tan(bevel_spiral) * (180 / PI)
            )
            each _bevel_ring(z_b, cd, m_local, twist, apex_z, involute_steps, pitch_angle)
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

function _bevel_ring(z_b, cd, m_loc, twist, apex_z, involute_steps, pitch_angle) =
    let (
        z_v = z_b / cos(pitch_angle),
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
        for (k = [0 : z_b - 1])
            let (tc = k * (360 / z_b) + twist)
            each concat(
                [_map_sphere(cd, r_r - r_p, tc - (180 / z_b), apex_z, pitch_angle)],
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
                [_map_sphere(cd, r_r - r_p, tc + (180 / z_b), apex_z, pitch_angle)]
            )
    ];

function _map_sphere(cd, dr, theta, apex_z, pitch_angle) =
    let (
        phi = pitch_angle + (dr / cd) * (180 / PI),
        r_xy = cd * sin(phi),
        z_pos = apex_z - cd * cos(phi)
    )
    [r_xy * cos(theta), r_xy * sin(theta), z_pos];
