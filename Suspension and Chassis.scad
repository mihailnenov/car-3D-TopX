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
use <wheel-and-transmission/Front Steering CMS MG90S.scad>

$fn = 120;

/* [Избор на изглед за самостоятелно отваряне] */
// 0 = Пълна рама + окачване + dogbone кардани + раздатъчна кутия + стойки на комбинираните пиньони
// 1 = Надлъжни полугреди на рамата + съединителни втулки (4x полугреди + 2x втулки за Prusa Mini 180x180)
// 2 = Централна плоча (skid plate) + напречни греди + задна броня със скоби (за печат)
// 3 = 8x Носачи 4-link (4 долни + 4 горни триъгълни, легнали за печат)
// 4 = Комбиниран пиньон (16T/17T) + чашка (17T) + стойка + капак за печат
// 5 = Централна dogbone полуоска (кучешка кост) за печат
// 6 = Комплект за печат на пружинното окачване (4x горни кули + 4x долни конзоли за пружини, БЕЗ подпори)
// 7 = Плоча за печат на кормилната система CMS MG90S + задна броня (6 детайла, 113.5 x 113.4 mm, Prusa Mini)
// 8 = Задна дъговидна напречна греда / броня със скоби за рамата (rear_bumper_crossmember_print, 113.5 x 20.9 mm, БЕЗ подпори)
susp_view = 7;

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
spring_cup_id  = 8.4;   // Вътрешен диаметър на чашките за пружината (+0.4 mm хлабина за наклон)
spring_cup_od  = 11.5;  // Външен диаметър на чашките (1.5 mm стена)
wb_center_x    = wb_x0 + wb_total_w / 2;              // 41.70 mm (център на MR128 стойката 38.45..44.95)
sb_bearing_cx  = spring_bracket_param("bearing_cx");      // 19.00 mm
sb_thickness   = spring_bracket_param("thickness");       // 6.60 mm
sb_nest_z      = spring_bracket_param("nest_z");          // 5.00 mm
sb_nest_depth  = spring_bracket_param("nest_depth");      // 1.00 mm
spring_span_x  = 84.50;                                   // Реално измерено разстояние между центровете на пружините
spring_x       = spring_span_x / 2;                       // 42.25 mm (център на леглото ф8.2 на Spring Holding Bracket)
spring_z0      = wheel_axis_h + sb_bearing_cx - sb_nest_depth; // 39.50 mm (дъно на леглото ф8.2 x 1.0 mm)
spring_upper_z = spring_z0 + spring_ride_h;               // 48.00 mm горно легло на пружината при статичен клиренс
spring_rim_h   = 1.0;   // ~1 mm от пружината влиза в страничния цилиндър (Z = 47.00..48.00, +2.50 mm над конзолата при +4.0 mm)
spring_droop_lim = -1.0; // Ограничител на провисването (пружината остава свита на 9.5 mm)
spring_floor_t     = 1.0;                                                                              // Дебелина на пружинното легло (без конуса за главата на болта, макс. 1.0 mm)
spring_bolt_head_d = 5.4;                                                                              // Конусовидна глава M3 (90° конус) откъм дълбоката горна страна
spring_bolt_hole_d = 3.0;                                                                              // Точен проходен отвор ф3.0 mm към пружината
spring_seat_z      = spring_upper_z + spring_floor_t + (spring_bolt_head_d - spring_bolt_hole_d) / 2;  // 50.20 mm горен ръб на конусното легло ф5.4 mm
captive_screw_len  = 16.0;                                                                             // Стандартна дължина на водещия болт M3x16 (подходящ за 50.20 mm легло)

/* [Надлъжна рама (Ladder Frame) + П-образни горни носачи на пружините] */
tower_offset_x = 9.40;                   // Отстояние от оста на пружината (42.25 mm) до оста на гредата
rail_x         = spring_x + tower_offset_x; // 51.65 mm (гредите X = ±49.15..54.15 mm — широка рама, кулите обърнати навън)
rail_t         = 5.0;                    // Дебелина на гредите по X
rail_h         = 8.0;                    // Височина на гредите (Z = 51.0..59.0 mm)
rail_z0        = spring_upper_z + 3.0;   // 51.00 mm (+3.0 mm над горната чашка на пружината)
rail_half_y    = wheelbase / 2 + 27.0;   // 132.0 mm -> броните са при Y = ±129.0 mm
bumper_y       = 129.0;
tower_rail_clr = 0.10;                   // Хлабина по X в П-канала за гредата (5.20 mm канал за 5.00 mm греда)
tower_wall_in  = 2.5;                    // Външна стена на П-профила (скрита глава M3x12 отвън, X = 54.25..56.75 mm)
tower_wall_out = 3.5;                    // Вътрешна стена на П-профила към пружината (резба M3, X = 45.55..49.05 mm)
tower_bolt_dy  = 10.0;                   // Междуосие на двата хоризонтални болта M3x12 на носача (±10 mm)
tower_cap_h    = 2.0;                    // Горна стена на П-профила над гредата (Z = 59.0..61.0 mm)

/* [Сглобяема надлъжна греда на 2 половини + втулка (за Prusa Mini 180x180 mm)] */
joiner_len        = 36.0;  // Дължина на съединителната втулка в средата на рамата (Y = -18..+18 mm)
joiner_clr        = 0.15;  // PETG хлабина на стена във втулката (отвор 5.30 x 8.55 mm за греда 5.0 x 8.0 mm)
joiner_bridge_clr = 0.25;  // Допълнителен резерв отгоре за провисване на моста при PETG печат (4.50 mm чист мост)
joiner_seam_gap   = 0.15;  // Хлабина на половина в челото при Y = 0 (0.30 mm общо -> точни 264.0 mm по болтовете)
joiner_wall_in    = 2.5;   // Вътрешна стена на втулката (скрита глава M3x12, X = 46.50..49.00 mm)
joiner_wall_out   = 3.0;   // Външна стена на втулката (резба M3, X = 54.30..57.30 mm)
joiner_wall_bot   = 2.0;   // Долна стена на втулката (Z = 48.85..50.85 mm)
joiner_wall_top   = 2.0;   // Горна стена на втулката (Z = 59.15..61.15 mm)
joiner_bolt_y     = 11.0;  // Междуосие на 2x M3x12 болтовете във втулката (±11.0 mm)
joiner_bore_chamf = 0.45;  // Входни 45° фаски в двата края на втулката и на челото на полугредата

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
    translate([0, -wheelbase / 2, 0]) axle_suspension_hardware(is_rear = false, steer = 0);
    translate([0,  wheelbase / 2, 0]) rotate([0, 0, 180]) axle_suspension_hardware(is_rear = true);
}
else if (susp_view == 1) {
    for (i = [0 : 3])
        translate([0, (i - 1.5) * 16.0, 0])
            chassis_side_rail_half_print();
    for (sx = [-1, 1])
        translate([sx * 26.0, -44.0, 0])
            rail_joiner_sleeve_print();
}
else if (susp_view == 2) {
    translate([0, 0, -20.0])
        chassis_skid_and_crossmembers();
    translate([0, 68, 0])
        rear_bumper_crossmember_print();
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
    // 4x П-образни горни носачи за пружините (с главата надолу на Z=0, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-39 + i * 26, -22, 0])
            upper_spring_tower_print();

    // 4x конзоли за пружини Spring Holding Bracket (2x предни + 2x задни къси, легнали на Z=0)
    sb_len = spring_bracket_param("total_length");
    for (cx = [-54, -18])
        translate([cx - sb_len / 2, 24, 0])
            spring_holding_bracket(is_rear = false);
    for (cx = [18, 54])
        translate([cx - sb_len / 2, 24, 0])
            spring_holding_bracket(is_rear = true);
}
else if (susp_view == 7) {
    translate([0, 12, 0]) {
        cms_print_plate();
        translate([0, -58, 0])
            rear_bumper_crossmember_print();
    }
}
else if (susp_view == 8) {
    rear_bumper_crossmember_print();
}


// ============================================================================
// 1. ЦЯЛАТА НАДСТРОЙКА: РАМА + ОКАЧВАНЕ + МОТОР + РАЗДАТКА + DOGBONE ПОЛУОСКИ
// ============================================================================
module full_chassis_and_suspension(susp_f = 0, susp_r = 0, steer = 0) {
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

    // Предна дъговидна стойка с MG90S серво на рамата + дълга кормилна щанга към десния шенкел
    translate([0, -wheelbase / 2, 0])
        cms_chassis_steering_hardware(steer = steer, susp_f = susp_f, show_servo = true);
}


// ============================================================================
// 2. ВСИЧКИ ЕЛЕМЕНТИ НА ОКАЧВАНЕТО + СТОЙКА И КОМБИНИРАН ПИНЬОН 16T/17T
// Локални координати на моста: X = 0 център, +Y = навътре към средата на колата,
// Z = 0 земя.
// ============================================================================
module axle_suspension_hardware(is_rear = false, steer = 0) {
    // А) 2x Конзоли Spring Holding Bracket (легло ф8.2x1.0 центрирано точно на X=±42.25, Z_дъно=39.50)
    for (sx = [-1, 1])
        mirror([sx < 0 ? 1 : 0, 0, 0])
        color("MediumSeaGreen")
        translate([spring_x - sb_nest_z, 0, wheel_axis_h + sb_bearing_cx])
        rotate([0, 90, 0])
            spring_holding_bracket(is_rear = is_rear);

    // Б) 2x Долни 4-link конзоли (завинтват се отдолу под ушите на центъра Z=9.5..12.0, ухо при X=±34, Y=25, Z=18)
    for (sx = [-1, 1])
        lower_link_bracket(sx);

    // В) 2x Горни 4-link кули (завинтват се отгоре на +Y ушите на MR128 капаците Z=40.25, ухо при X=±25.4, Y=16, Z=48.5)
    for (sx = [-1, 1])
        upper_link_tower(sx);

    // Г) Стойка pinion_bevel_stand + полукапак + комбиниран пиньон 16T/17T + чашка 17T (от Build123d)
    translate([0, 0, diff_axis_h])
        pinion_bevel_unit();

    // Д) Кормилни носачи на шенкелите + съединителна щанга (CMS, само на предния мост)
    if (!is_rear)
        cms_axle_steering_hardware(steer = steer);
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
    rear_bumper_crossmember();
}

module chassis_side_rail_half(side = 1, dir = 1) {
    x_pos    = side * rail_x;
    z_mid    = rail_z0 + rail_h / 2;
    y_start  = joiner_seam_gap;
    half_len = rail_half_y - y_start; // 131.85 mm
    c        = joiner_bore_chamf;
    eps      = 0.01;

    mirror([0, dir < 0 ? 1 : 0, 0])
    color("SteelBlue")
    difference() {
        // Полугреда по +Y (Y = 0.15..132.0 mm, с 45° входна фаска на челото за лесно влизане във втулката)
        union() {
            hull() {
                translate([x_pos - rail_t / 2 + c, y_start, rail_z0 + c])
                    cube([rail_t - 2 * c, eps, rail_h - 2 * c]);
                translate([x_pos - rail_t / 2, y_start + c, rail_z0])
                    cube([rail_t, eps, rail_h]);
            }
            translate([x_pos - rail_t / 2, y_start + c, rail_z0])
                cube([rail_t, half_len - c, rail_h]);
        }

        // 2x проходни отвора ф3.4 mm при Y = 105 ± 10 mm за стягане на П-образните носачи с M3x12
        for (dy = [-tower_bolt_dy, tower_bolt_dy])
            translate([x_pos, wheelbase / 2 + dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 3.4, h = rail_t + 2.0, center = true);

        // Олекотяващи отвори по полугредата
        for (y = [56, 78])
            translate([x_pos, y, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 4.0, h = rail_t + 2.0, center = true);

        // Проходен отвор ф3.4 mm при Y = 11.0 mm за болта M3x12 на съединителната втулка
        translate([x_pos, joiner_bolt_y, z_mid])
        rotate([0, 90, 0])
            cylinder(d = 3.4, h = rail_t + 2.0, center = true);

        // Проходен отвор ф3.4 mm при Y = 126.5 mm (Y_ax = -21.5) за предната дъговидна стойка на MG90S
        translate([x_pos, wheelbase / 2 + 21.5, z_mid])
        rotate([0, 90, 0])
            cylinder(d = 3.4, h = rail_t + 2.0, center = true);
    }
}

module rail_joiner_sleeve(side = 1) {
    x_bore_in  = (rail_x - rail_t / 2) - joiner_clr;                   // 49.00 mm
    x_bore_out = (rail_x + rail_t / 2) + joiner_clr;                   // 54.30 mm
    x_j_in     = x_bore_in - joiner_wall_in;                           // 46.50 mm
    x_j_out    = x_bore_out + joiner_wall_out;                         // 57.30 mm
    z_bore_bot = rail_z0 - joiner_clr;                                 // 50.85 mm
    z_bore_top = rail_z0 + rail_h + joiner_clr + joiner_bridge_clr;    // 59.40 mm (+0.25 mm за моста при печат)
    z_j_bot    = z_bore_bot - joiner_wall_bot;                         // 48.85 mm
    z_j_top    = z_bore_top + joiner_wall_top;                         // 61.40 mm
    z_mid      = rail_z0 + rail_h / 2;                                 // 55.00 mm
    y_half     = joiner_len / 2;                                       // 18.00 mm
    c          = joiner_bore_chamf;
    roof_bevel = 0.40;                                                 // 45° скосяване на горните вътрешни ръбове (мост 4.50 mm)
    eps        = 0.01;

    mirror([side < 0 ? 1 : 0, 0, 0])
    color("DodgerBlue")
    difference() {
        // Външно тяло на втулката (10.80 x 36.0 x 12.55 mm)
        translate([x_j_in, -y_half, z_j_bot])
            cube([x_j_out - x_j_in, joiner_len, z_j_top - z_j_bot]);

        // Проходен правоъгълен канал 5.30 x 8.55 mm с 45° скосяване на горния мост (чист мост 4.50 mm)
        translate([0, -(y_half + 1.0), 0])
        rotate([-90, 0, 0])
            linear_extrude(height = joiner_len + 2.0)
                polygon([
                    [x_bore_in, -z_bore_bot],
                    [x_bore_out, -z_bore_bot],
                    [x_bore_out, -(z_bore_top - roof_bevel)],
                    [x_bore_out - roof_bevel, -z_bore_top],
                    [x_bore_in + roof_bevel, -z_bore_top],
                    [x_bore_in, -(z_bore_top - roof_bevel)]
                ]);

        // Входни 45° фаски в двата края на втулката (Y = ±18.0 mm)
        for (sy = [-1, 1])
            mirror([0, sy < 0 ? 1 : 0, 0])
                hull() {
                    translate([x_bore_in - c, y_half + eps, z_bore_bot - c])
                        cube([x_bore_out - x_bore_in + 2 * c, eps, z_bore_top - z_bore_bot + 2 * c]);
                    translate([x_bore_in, y_half - c, z_bore_bot])
                        cube([x_bore_out - x_bore_in, eps, z_bore_top - z_bore_bot]);
                }

        // 2x хоризонтални отвора M3 (скрита глава отвътре в 2.5 mm стена -> проходен в гредата -> резба 3.0 mm отвън)
        for (dy = [-joiner_bolt_y, joiner_bolt_y]) {
            translate([x_j_in - 0.5, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 3.4, h = joiner_wall_in + 1.0);

            translate([x_j_in - 0.05, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d1 = 5.5, d2 = 3.4, h = 1.70);

            translate([x_bore_out - 0.5, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 2.65, h = joiner_wall_out + 1.0);
            translate([x_bore_out - 0.05, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d1 = 3.45, d2 = 2.65, h = 0.45);
        }
    }
}

module chassis_side_rail(side = 1) {
    chassis_side_rail_half(side = side, dir = -1);
    chassis_side_rail_half(side = side, dir = 1);
    rail_joiner_sleeve(side = side);
}

module chassis_side_rail_half_print() {
    y_mid = (joiner_seam_gap + rail_half_y) / 2; // 66.075 mm -> центрирана по X [-65.925, +65.925]
    translate([0, 0, rail_t / 2])
    rotate([0, 90, 90])
    translate([-rail_x, -y_mid, -(rail_z0 + rail_h / 2)])
        chassis_side_rail_half(side = 1, dir = 1);
}

module rail_joiner_sleeve_print() {
    x_mid = (rail_x - rail_t / 2 - joiner_clr - joiner_wall_in + rail_x + rail_t / 2 + joiner_clr + joiner_wall_out) / 2;
    z_bot = rail_z0 - joiner_clr - joiner_wall_bot;
    translate([0, 0, -z_bot])
    rotate([0, 0, 90])
    translate([-x_mid, 0, 0])
        rail_joiner_sleeve(side = 1);
}

module chassis_side_rail_print() {
    translate([0, 0, rail_t / 2])
    rotate([0, 90, 0])
    translate([-rail_x, 0, -(rail_z0 + rail_h / 2)])
        chassis_side_rail(side = 1);
}

// П-образен горен носач за пружината (4 еднакви броя за четирите ъгъла на колата):
// обхваща широката греда X = ±51.65 mm (Z = 51.0..61.0 mm) и поставя пружинния цилиндър навътре при X = ±42.25 mm.
// Геометрията е идентична с вече принтирания детайл, завъртян на 180° навън.
// Принтира се с главата надолу на плоската горна страна (Z_car = 61.00 -> Z_print = 0), 100% БЕЗ подпори.
module upper_spring_tower() {
    x_slot_in  = (rail_x - rail_t / 2) - tower_rail_clr; // 49.05 mm
    x_slot_out = (rail_x + rail_t / 2) + tower_rail_clr; // 54.25 mm
    x_u_in     = x_slot_in - tower_wall_out;             // 45.55 mm (3.5 mm стена с резба M3 към пружината)
    x_u_out    = x_slot_out + tower_wall_in;             // 56.75 mm (2.5 mm външна стена със скрита глава M3)
    z_rail_top = rail_z0 + rail_h;                       // 59.00 mm
    z_top      = z_rail_top + tower_cap_h;               // 61.00 mm
    z_cup_bot  = spring_upper_z - spring_rim_h;          // 47.00 mm (1.0 mm влизане на пружината)
    cs_h       = (spring_bolt_head_d - spring_bolt_hole_d) / 2; // 1.20 mm (90° конусно легло ф5.4 -> ф3.0)
    z_cs_bot   = spring_seat_z - cs_h;                   // 49.00 mm = spring_upper_z + spring_floor_t
    z_mid      = rail_z0 + rail_h / 2;                   // 55.00 mm

    color("DodgerBlue")
    difference() {
        union() {
            // 1. Външен блок на П-образния профил (Z = 51.0..61.0 mm, X = 45.55..56.75 mm)
            translate([x_u_in, -14.0, rail_z0])
                cube([x_u_out - x_u_in, 28.0, z_top - rail_z0]);

            // 2. Плътен преход от вътрешната стена на П-профила до пружинния цилиндър (X = 42.25 mm)
            hull() {
                translate([x_u_in, -6.0, rail_z0])
                    cube([tower_wall_out, 12.0, z_top - rail_z0]);
                translate([spring_x, 0, rail_z0])
                    cylinder(d = spring_cup_od, h = z_top - rail_z0);
            }

            // 3. Страничен цилиндър за пружината при X = 42.25 mm (Z = 47.00..61.00 mm)
            translate([spring_x, 0, z_cup_bot])
                cylinder(d = spring_cup_od, h = z_top - z_cup_bot);
        }

        // А) Отворен отдолу П-образен канал за рамата (ширина 5.20 mm, Z = 50.0..59.0 mm)
        translate([x_slot_in, -15.0, rail_z0 - 1.0])
            cube([x_slot_out - x_slot_in, 30.0, rail_h + 1.0]);

        // Б) 2x хоризонтални отвора M3 (скрита глава отвън в 2.5 mm стена -> проходен в рамата -> резба 3.5 mm към пружината)
        for (dy = [-tower_bolt_dy, tower_bolt_dy]) {
            // Проходен отвор ф3.4 mm през външната стена (X = 54.25..56.75 mm)
            translate([x_slot_out - 0.5, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 3.4, h = tower_wall_in + 1.0);

            // Скрита конусна фаска M3 на външната стена (влиза откъм X = 56.75 mm навътре)
            translate([x_u_out + 0.05, dy, z_mid])
            rotate([0, -90, 0])
                cylinder(d1 = 5.5, d2 = 3.4, h = 1.70);

            // Отвор ф2.65 mm за резба M3 във вътрешната стена (X = 45.55..49.05 mm) + водеща фаска откъм гредата
            translate([x_u_in - 0.5, dy, z_mid])
            rotate([0, 90, 0])
                cylinder(d = 2.65, h = tower_wall_out + 1.0);
            translate([x_slot_in + 0.05, dy, z_mid])
            rotate([0, -90, 0])
                cylinder(d1 = 3.45, d2 = 2.65, h = 0.45);
        }

        // В) Гнездо ф8.4 mm за горния ~1.0 mm от пружината (Z = 46.50..48.00 mm)
        translate([spring_x, 0, z_cup_bot - 0.5])
            cylinder(d = spring_cup_id, h = spring_rim_h + 0.5);

        // Г) Точен проходен отвор ф3.0 mm (Z = 48.00..49.00 mm -> 1.00 mm легло)
        translate([spring_x, 0, spring_upper_z - 0.10])
            cylinder(d = spring_bolt_hole_d, h = (z_cs_bot - spring_upper_z) + 0.20);

        // Д) 90° конусно легло (45° на страна) за скрита глава ф5.4 mm (Z = 49.00..50.20 mm)
        translate([spring_x, 0, z_cs_bot - 0.02])
            cylinder(d1 = spring_bolt_hole_d, d2 = spring_bolt_head_d, h = cs_h + 0.04);

        // Е) Дълбок цилиндричен джоб ф5.4 mm откъм горната страна (Z = 50.20..61.00 mm)
        translate([spring_x, 0, spring_seat_z - 0.02])
            cylinder(d = spring_bolt_head_d, h = (z_top - spring_seat_z) + 1.0);

        // Ж) Входна 45° фаска 0.35 mm при Z_top (Z_print = 0) срещу разплескване на първия слой
        translate([spring_x, 0, z_top - 0.35])
            cylinder(d1 = spring_bolt_head_d, d2 = spring_bolt_head_d + 0.80, h = 0.40);
    }
}

module upper_spring_tower_print() {
    z_top = rail_z0 + rail_h + tower_cap_h; // 61.00 mm
    x_mid = (spring_x - spring_cup_od / 2 + rail_x + rail_t / 2 + tower_rail_clr + tower_wall_in) / 2; // 46.625 mm
    translate([-x_mid, 0, z_top])
    rotate([180, 0, 0])
        upper_spring_tower();
}

// Визуализация на водещия болт M3x20 (глава при Z = 0..3 mm, стебло надолу до Z = -len mm)
module captive_m3_guide_screw(len = 20.0) {
    cylinder(d = 5.5, h = 3.0, $fn = 24);
    translate([0, 0, -len])
        cylinder(d = 3.0, h = len + 0.05, $fn = 24);
}

// Дъговидна задна напречна греда / броня със скоби ОТГОРЕ на рамата (Z = 51..61 mm, изравнена
// с горните носачи на пружините на Z = 61 mm, по-малък радиус b = 9.0 mm -> Y_max = +140.0 mm).
// Принтира се С ГЛАВАТА НАДОЛУ на плоската горна страна (Z_car = 61.0 -> Z_print = 0), 100% БЕЗ подпори.
module _sc_rear_tail_2d(a, b, y0 = 132.0, y_front = 124.5, p = 3.0, steps = 72) {
    arc_pts = [
        for (i = [0 : steps])
            let (
                ang = 180 * (1 - i / steps),
                c   = cos(ang),
                s   = sin(ang),
                x   = a * (c >= 0 ? 1 : -1) * pow(max(0.0, abs(c)), 2 / p),
                y   = y0 + b * pow(max(0.0, abs(s)), 2 / p)
            )
            [x, y]
    ];
    polygon(concat([[-a, y_front]], arc_pts, [[a, y_front]]));
}

module rear_bumper_crossmember() {
    rail_clr   = 0.10;                                   // +0.20 mm хлабина за греди 5.0 mm (слот 5.20 mm)
    wall_t     = 2.50;
    x_slot_in  = rail_x - rail_t / 2 - rail_clr;         // 49.05 mm
    x_slot_out = rail_x + rail_t / 2 + rail_clr;         // 54.25 mm
    x_clamp_in = x_slot_in - wall_t;                     // 46.55 mm
    x_out      = x_slot_out + wall_t;                    // 56.75 mm

    clamp_y0   = rail_half_y - 12.90;                    // +119.10 mm (опира плътно в задната кула +119.0)
    clamp_y1   = rail_half_y;                            // +132.00 mm (равен със задния край на гредите)
    clamp_len  = clamp_y1 - clamp_y0;                    // 12.90 mm
    top_z      = rail_z0 + rail_h + tower_cap_h;         // 61.00 mm (изравнена с горните носачи на пружините!)
    deck_t     = 3.0;                                    // Горна плоча Z = 58.00..61.00 mm
    clamp_bot  = rail_z0;                                // 51.00 mm (равен с долния ръб на гредите 51..59 mm)
    pinch_z    = rail_z0 + rail_h / 2;                   // 55.00 mm (точно по средата на гредата 51..59 mm)
    pinch_y    = wheelbase / 2 + 21.5;                   // +126.50 mm (съвпада с отвора в полугредата!)

    tail_y0    = clamp_y1;                               // +132.00 mm (точно равен със задния край на скобите — плавен преход!)
    tail_b     = 8.0;                                    // По-компактна задна дъга до Y_car = +140.00 mm
    tail_y_fr  = wheelbase / 2 + 19.5;                   // +124.50 mm (+2.00 mm чисто след задния венец +122.5)
    rim_w_x    = wall_t;                                 // 2.50 mm отстрани -> изравнен точно с външната стена на скобата (54.25 mm)!
    rim_w_y    = 3.50;                                   // 3.50 mm дебелина на задния борд в средата

    color("SteelBlue")
    difference() {
        union() {
            // А) Лява и дясна П-скоба около задните краища на рамата (X = ±46.55..±56.75, Y = 121..132, Z = 51..61)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([x_clamp_in, clamp_y0, clamp_bot])
                        cube([x_out - x_clamp_in, clamp_len, top_z - clamp_bot]);

            // Б) Основна дъговидна горна плоча с отворена симетрична Warren-truss решетка (Z = 58.00..61.00 mm)
            translate([0, 0, top_z - deck_t])
                linear_extrude(height = deck_t)
                    difference() {
                        _sc_rear_tail_2d(a = x_out, b = tail_b, y0 = tail_y0, y_front = tail_y_fr, p = 3.0);

                        offset(r = 1.2)
                        offset(r = -1.2)
                            difference() {
                                intersection() {
                                    _sc_rear_tail_2d(a = x_out - 3.80, b = tail_b - 3.80,
                                                     y0 = tail_y0, y_front = tail_y_fr + 2.90, p = 3.0);
                                    translate([-44.20, tail_y_fr + 2.90])
                                        square([88.40, 20.0]);
                                }
                                // Симетрична фермена решетка (ширина 2.60 mm) за коравина без излишно тегло
                                for (sx = [-1, 1]) {
                                    hull() {
                                        translate([0, tail_y_fr + 2.0]) circle(d = 2.60);
                                        translate([sx * 16.5, tail_y0 + 6.0]) circle(d = 2.60);
                                    }
                                    hull() {
                                        translate([sx * 16.5, tail_y0 + 6.0]) circle(d = 2.60);
                                        translate([sx * 31.0, tail_y_fr + 2.0]) circle(d = 2.60);
                                    }
                                    hull() {
                                        translate([sx * 31.0, tail_y_fr + 2.0]) circle(d = 2.60);
                                        translate([sx * 44.5, tail_y0 + 4.5]) circle(d = 2.60);
                                    }
                                }
                            }
                    }

            // В) Повдигнат 3.0 mm скулптурен заден кант надолу (общо 6.0 mm заден борд, Z = 55.00..58.05 mm)
            translate([0, 0, top_z - deck_t - 3.0])
                linear_extrude(height = 3.05)
                    difference() {
                        _sc_rear_tail_2d(a = x_out, b = tail_b, y0 = tail_y0, y_front = tail_y0, p = 3.0);
                        _sc_rear_tail_2d(a = x_out - rim_w_x, b = tail_b - rim_w_y,
                                         y0 = tail_y0, y_front = tail_y0 - 1.0, p = 3.0);
                    }

            // Г) Вътрешно усилващо ребро по цялата ширина (X = -46.55..+46.55, Z = 55.00..58.05 mm)
            translate([-x_clamp_in - 0.1, tail_y_fr, top_z - deck_t - 3.0])
                cube([2 * x_clamp_in + 0.2, 2.50, 3.05]);
        }

        // 1. Отворени отдолу П-канали за надлъжните греди (5.20 mm широки, Y = +118.6..+132.0 mm, БЕЗ изрязване на задната дъга!)
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0])
                translate([x_slot_in, clamp_y0 - 0.5, clamp_bot - 1.0])
                    cube([x_slot_out - x_slot_in, clamp_len + 0.5, rail_h + 1.0]);

        // 2. Стягащи хоризонтални отвори M3x12 през средата на гредите (Y = +126.50, Z = 55.0 mm)
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0]) {
                // Външна стена: проходен ф3.4 + скрита фаска отвън (ф5.5)
                translate([x_slot_out - 0.1, pinch_y, pinch_z])
                rotate([0, 90, 0]) {
                    cylinder(d = 3.4, h = wall_t + 0.3);
                    translate([0, 0, wall_t + 0.1 - 1.45])
                        cylinder(d1 = 3.4, d2 = 5.65, h = 1.55);
                }
                // Вътрешна стена: отвор ф2.65 за нарязване на резба M3
                translate([x_clamp_in - 0.5, pinch_y, pinch_z])
                rotate([0, 90, 0])
                    cylinder(d = 2.65, h = wall_t + 1.0);
            }
    }
}

module rear_bumper_crossmember_print() {
    z_top = rail_z0 + rail_h + tower_cap_h; // 61.00 mm
    y_mid = ((rail_half_y - 12.90) + (rail_half_y + 8.0)) / 2; // +129.55 mm (дълбочина 20.90 mm)
    translate([0, y_mid, z_top])
    rotate([180, 0, 0])
        rear_bumper_crossmember();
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

        // Д) Предната и задната дъговидна броня се монтират с отделни П-скоби и болтове M3x12 на Y = ±126.5 mm (извън този модул)

        // Е) Горна площадка за батерия и електроника (Z = 59.0..61.5 mm, с изрези за съединителните втулки!)
        difference() {
            translate([-(rail_x + rail_t / 2), -46.0, rail_z0 + rail_h])
                cube([2 * (rail_x + rail_t / 2), 92.0, 2.5]);
            for (sx = [-1, 1])
                translate([sx * (rail_x - rail_t / 2 - joiner_clr - joiner_wall_in + 5.0), 0, rail_z0 + rail_h + 1.25])
                    cube([12.0, joiner_len + 1.0, 4.0], center = true);
        }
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
