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
use <wheel-and-transmission/Rear Spring And Bearing Holder.scad>
use <wheel-and-transmission/Front Steering CMS MG90S.scad>
use <wheel-and-transmission/Suspension Links Print-In-Place.scad>

$fn = 120;

/* [Избор на изглед за самостоятелно отваряне] */
// 0 = Пълна рама + окачване + dogbone кардани + раздатъчна кутия + стойки на комбинираните пиньони
// 1 = Надлъжни полугреди на рамата + съединителни втулки (4x полугреди + 2x втулки за Prusa Mini 180x180)
// 2 = Голяма централна платформа с 4-те крака нагоре (chassis_upper_deck_print, 113.5 x 146.0 x 38.5 mm, БЕЗ подпори, Prusa Mini)
// 3 = 8x Print-in-place ябълковидни носачи 4-link (ф7/ф5 mm) + 4x долни конзоли + 4x горни кули (БЕЗ подпори, Prusa Mini)
// 4 = Комбиниран пиньон (16T/17T) + чашка (17T) + стойка + капак за печат
// 5 = Централна dogbone полуоска (кучешка кост 30.0 mm) за печат — легнала на плоската страна (Z = 0, отвори ф1.5 mm, БЕЗ подпори)
// 6 = Комплект за печат на пружинното окачване (4x горни кули + 2x предни конзоли + 2x комбинирани задни държача MR128/пружина, БЕЗ подпори)
// 7 = Плоча за печат на кормилната система CMS MG90S + задна броня (6 детайла, 113.5 x 113.4 mm, Prusa Mini)
// 8 = Задна дъговидна напречна греда / броня със скоби за рамата (rear_bumper_crossmember_print, 113.5 x 20.9 mm, БЕЗ подпори)
// 9 = Стойка + капак за конусните колела (pinion_bevel_stand_print_plate, 60.8 x 54.4 x 26.2 mm, БЕЗ подпори)
// 10 = Малка долна платформа (skid plate, chassis_lower_skid_print, 60.0 x 86.0 x 9.0 mm, плоска отдолу, БЕЗ подпори, Prusa Mini)
// 11 = Само 8-те print-in-place 4-link щанги (4 долни + 4 горни, 113.0 x 62.6 x 9.30 mm, БЕЗ подпори, Prusa Mini)
// 12 = Двете стойки за мотора Pololu 37D (предна + задна, motor_mounts_print_plate, 144.0 x 58.2 x 7.4 mm, БЕЗ подпори, Prusa Mini)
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

/* [Централен мотор Pololu 37D 12V 19:1 (530 RPM, 37Dx52L) и раздатъчна кутия 1:1 — ЦЕНТРАЛНО X=0!] */
transfer_z       = 35.5;   // Ниво на централния вал (+1.70 mm над skid plate за Z=16 колело)
transfer_cup_y   = 38.0;   // Външен ръб на предната/задната dogbone чашка при раздатката (Y = ±38.0 mm)
transfer_ball_y  = 34.0;   // Център на сферата в чашката (симетрични 30.0 mm полуоски, 1.25° / 8.82° @ +4 mm)
transfer_gear_m  = 1.00;   // Модул на централните колела (m=1.0, ISO 21771, Build123d: transfer_gears_m1.py)
transfer_gear_z  = 19;     // 1:1 шевронна предавка Z=19 -> Z=19 (x=+0.104, β=20°, a=19.20 mm за готовите стойки)
transfer_a       = 19.20;  // Точно междуосие на раздатката (съвпада с motor_mount_front/rear_plate!)

p37d_gb_d        = 36.8;   // Редуктор Pololu 37D (OD 36.8 mm)
p37d_gb_l        = 22.0;   // Дължина на редуктора 19:1 (21.5..22.0 mm)
p37d_can_d       = 34.8;   // Тяло на мотора (OD 34.8 mm)
p37d_body_l      = 52.0;   // Обща дължина без енкодер (37Dx52L #4741)
p37d_boss_d      = 12.0;   // Центроващ праг отпред около оста
p37d_boss_h      = 6.0;    // Височина на центроващия праг пред фланеца
p37d_shaft_d     = 6.0;    // D-вал (5.4 mm през фаската)
p37d_shaft_l     = 16.0;   // Издаване на вала след прага (22.0 mm общо от фланеца — побира се без рязане!)
p37d_shaft_off   = 7.0;    // Ексцентрицитет на изходящата ос (насочена право надолу -Z!)
p37d_pcd_r       = 15.5;   // Радиус на 6-те M3 отвора (Ø31.0 mm PCD, макс. 3.0 mm дълбочина в редуктора!)

motor_offset_x   = 0.0;    // Точно в средата на колата (100% баланс ляво/дясно!)
motor_shaft_x    = 0.0;    // Оста на мотора е право над централния вал X = 0.00 mm
motor_shaft_z    = transfer_z + transfer_a;      // 54.70 mm
motor_z          = motor_shaft_z + p37d_shaft_off; // 61.70 mm (редуктор Z = 43.3..80.1, +31.9 mm под тавана!)
motor_face_y     = -15.6;  // Чело на редуктора: изтеглен +2.9 mm назад за плътна предна стойка 7.4 mm без чупки; тяло Y = -15.6..+36.4 mm, +3.6 mm пред задната площадка +40.0!
motor_shaft_ang  = -90.0;  // Ексцентричната ос сочи вертикално надолу (-Z)

/* [Print-in-place ябълковидни съединения (внесени от Suspension Links Print-In-Place.scad) и точки 4-link] */
link_tab_t       = 4.00;  // Дебелина на всяко монтажно ухо (мост и платформи)
pip_sock_bot     = pip_link_param("sock_bot");     // 2.35 mm (симетрична полувисочина)
pip_cbore_d      = pip_link_param("cbore_d");      // 5.25 mm външно разширение (за вече разпечатаната платформа!)
pip_cbore_depth  = pip_link_param("cbore_depth");  // 2.00 mm дълбочина в 4.00 mm ухо
pip_stem_len     = pip_link_param("stem_len");     // 6.95 mm център сфера -> чело на цилиндъра ф5.00 mm
pip_ball_to_tab  = pip_link_param("ball_to_tab");  // 4.95 mm център сфера -> чело на ухото
link_x_off       = link_tab_t / 2 + pip_ball_to_tab; // 6.95 mm ос на ухото -> център на сферата
plat_ear_d       = 9.00;  // Външен диаметър на всички 16 уши (1.88 mm стена около ф5.25 mm разширението)
plat_ear_hole_d  = 3.20;  // Проходен отвор ф3.20 mm през оставащите 2.00 mm стена (винт M3)

low_ax_tab_x     = 32.50; // Долно ухо на моста: |X| = 30.50..34.50 mm (сферата е отвън при ±39.45 mm)
low_ax_y         = 29.50; // +10.5 mm пред стъпалото на пантата (Y<=19.0) и +3.5 mm пред BevelBaseEar
low_ch_tab_x     = 28.00; // Долно ухо на малката платформа: |X| = 26.00..30.00 mm (сферата е отвън при ±34.95 mm)
low_ch_y         = 38.50; // Чисто пред/зад skid plate (±34.0)

upp_ax_tab_x     = 32.50; // Горно ухо на моста: |X| = 30.50..34.50 mm (сферата е отвътре при ±25.55 mm)
upp_ax_y         = 14.00; // Чисто пред лявата опора на пиньона (Y>=19.85) и Pinion16T_L
upp_ch_tab_x     = 30.50; // Горно ухо на голямата платформа: |X| = 28.50..32.50 mm (сферата е отвътре при ±23.55 mm)
upp_ch_y         = 39.50; // Чисто зад Pololu 37D (+33.5, X<=18.4) за ф11.0 mm гнездо!

front_lower_axle = [-(low_ax_tab_x + link_x_off), -(wheelbase / 2 - low_ax_y), 18.0];
front_lower_ch   = [-(low_ch_tab_x + link_x_off), -low_ch_y,                   20.0 + plat_ear_d / 2]; // Z=24.50 -> 100% плоска отдолу на Z=20.0!
front_upper_axle = [-(upp_ax_tab_x - link_x_off), -(wheelbase / 2 - upp_ax_y), 49.5];
front_upper_ch   = [-(upp_ch_tab_x - link_x_off), -upp_ch_y,                   47.0];

assert(abs(norm(front_lower_axle - front_lower_ch) - pip_link_param("short_len")) < 0.001,
       "Дължината на малката (долна) 4-link щанга не съвпада с Suspension Links Print-In-Place.scad!");
assert(abs(norm(front_upper_axle - front_upper_ch) - pip_link_param("long_len")) < 0.001,
       "Дължината на голямата (горна) 4-link щанга не съвпада с Suspension Links Print-In-Place.scad!");

/* [Разглобяема централна двойна платформа: 4 крака с M3x10 отдолу] */
plat_leg_bot_x   = 23.50; // Център на 4-те болта M3x10 за малката платформа (+0.5 mm от пилона на мотора ±19.0)
plat_leg_top_x   = 37.50; // Горен корен на краката под страничните площадки (наклон 64.2° -> БЕЗ подпори)
plat_leg_y       = 28.50; // (+0.5 mm зад задната стойка на мотора +24.0, +1.5 mm вътре в малката плоча ±34.0)
plat_leg_w       = 8.00;  // Сечение на краката 8.0 x 8.0 mm (2.67 mm стена около резбата M3)

/* [Закрепване на стойките на мотора към горната и долната платформа (8x M3x10, БЕЗ връзка към гредите)] */
mm_front_t    = 7.40;                           // Плътна дебелина на предната стойка без чупки (M3x10 -> 2.60 mm резба в редуктора ≤ 3.0 mm!)
mm_rear_t     = 7.40;                           // Плътна дебелина на задната стойка без чупки (Y = +16.6..+24.0 mm)
mm_arm_x_max  = 34.00;                          // Край на горните уши (+12.50 mm от втулката 46.50, +15.15 mm от гредите 49.15)
mm_top_bolt_x = 28.00;                          // X на 4-те горни болта M3x10 (в страничните площадки ±21.5..±46.0)
mm_bot_bolt_x = 13.00;                          // X на 4-те долни болта M3x10 (в малката плоча ±30.0)
mm_y_plate_f  = motor_face_y - mm_front_t;      // -23.00 mm (предна стойка: Y = -23.0..-15.6 mm)
mm_y_plate_r  = 24.00 - mm_rear_t;              // +16.60 mm (задна стойка: Y = +16.6..+24.0 mm)
mm_f_bolt_y   = mm_y_plate_f + mm_front_t / 2;  // -19.30 mm (точно в средата на 7.40 mm предната стойка)
mm_r_bolt_y   = mm_y_plate_r + mm_rear_t / 2;   // +20.30 mm (точно в средата на 7.40 mm задната стойка)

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
    chassis_upper_deck_print();
}
else if (susp_view == 3) {
    // 4x долни (малки) print-in-place носача (легнали плоско на Z=0, цилиндрите ф5.0 mm сочат нагоре, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-60 + i * 14, -54, 0])
            short_suspension_link_print(center = false);
    // 4x горни (големи) print-in-place носача (легнали плоско на Z=0, цилиндрите ф5.0 mm сочат нагоре, БЕЗ подпори)
    for (i = [0 : 3])
        translate([10 + i * 14, -54, 0])
            long_suspension_link_print(center = false);
    // 4x долни конзоли за мостовете (2x L + 2x R, легнали на Z=0, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-36 + i * 24, 28, 0])
            lower_link_bracket_print(sx = (i < 2) ? -1 : 1);
    // 4x горни кули за мостовете (2x L + 2x R, легнали на плоската външна страна Z=0, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-36 + i * 24, 52, 0])
            upper_link_tower_print(sx = (i < 2) ? -1 : 1);
}
else if (susp_view == 4) {
    translate([-28, 0, 0]) {
        herringbone_gear_3d(z = pinion_z, m_val = ring_m, w = 6.0, beta_val = ring_beta, x_val = 0, hand = -1);
        translate([0, 0, 5.5]) cylinder(d = 12.0, h = 6.5);
        _sc_spiral_bevel(z_b = bevel_z, m_b = bevel_m, fw_b = bevel_fw, hand = 1, apex_z = 20.0);
    }
    translate([28, 0, 0])
        _sc_mating_bevel_cup();
    translate([0, -62.0, 20.155]) pinion_bevel_stand_scad();
    translate([0,  45.0, 0.0]) rotate([-90, 0, 0]) translate([0, -46.50, 0]) bevel_cup_cap_scad();
}
else if (susp_view == 5) {
    center_dogbone_shaft_print();
}
else if (susp_view == 6) {
    // 4x П-образни горни носачи за пружините (с главата надолу на Z=0, БЕЗ подпори)
    for (i = [0 : 3])
        translate([-39 + i * 26, -22, 0])
            upper_spring_tower_print();

    // 2x предни конзоли Spring Holding Bracket + 2x комбинирани задни държача MR128/пружина (легнали на Z=0)
    sb_len = spring_bracket_param("total_length");
    for (cx = [-58, -20])
        translate([cx - sb_len / 2, 24, 0])
            spring_holding_bracket(is_rear = false);
    for (cx = [20, 60])
        translate([cx - 2.05, 24, 0])
            rear_spring_bearing_holder_print();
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
else if (susp_view == 9) {
    pinion_bevel_stand_print_plate();
}
else if (susp_view == 10) {
    chassis_lower_skid_print();
}
else if (susp_view == 11) {
    suspension_links_print_plate();
}
else if (susp_view == 12) {
    motor_mounts_print_plate();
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

    // 4x Долни + 4x Горни print-in-place ябълковидни носача (4-link)
    for (sx = [-1, 1]) {
        // Преден мост (долните шийки сочат навътре -sx, горните навън +sx)
        color("SlateGray")
            suspension_link([sx * abs(front_lower_axle[0]), front_lower_axle[1], front_lower_axle[2] + susp_f],
                            [sx * abs(front_lower_ch[0]),   front_lower_ch[1],   front_lower_ch[2]],
                            stem_dir = -sx);
        color("DimGray")
            suspension_link([sx * abs(front_upper_axle[0]), front_upper_axle[1], front_upper_axle[2] + susp_f],
                            [sx * abs(front_upper_ch[0]),   front_upper_ch[1],   front_upper_ch[2]],
                            stem_dir = sx);

        // Заден мост (огледален по Y)
        color("SlateGray")
            suspension_link([sx * abs(front_lower_axle[0]), -front_lower_axle[1], front_lower_axle[2] + susp_r],
                            [sx * abs(front_lower_ch[0]),   -front_lower_ch[1],   front_lower_ch[2]],
                            stem_dir = -sx);
        color("DimGray")
            suspension_link([sx * abs(front_upper_axle[0]), -front_upper_axle[1], front_upper_axle[2] + susp_r],
                            [sx * abs(front_upper_ch[0]),   -front_upper_ch[1],   front_upper_ch[2]],
                            stem_dir = sx);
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
module axle_suspension_hardware(is_rear = false, steer = 0, show_rear_holders = true) {
    // А) Предни конзоли Spring Holding Bracket / задни комбинирани държачи MR128 + пружинно легло
    if (!is_rear) {
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0])
            color("MediumSeaGreen")
            translate([spring_x - sb_nest_z, 0, wheel_axis_h + sb_bearing_cx])
            rotate([0, 90, 0])
                spring_holding_bracket(is_rear = false);
    } else if (show_rear_holders) {
        translate([0, 0, wheel_axis_h - stand_param("wheel_axis_z")])
        for (side = [-1, 1])
            mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(wb_x0 + wb_total_w), 0, 0])
                rear_spring_bearing_holder();
    }

    // Б) 2x Долни 4-link конзоли (под ушите на центъра Z=9.0..12.0, ухо 4.0 mm при |X|=32.5, Y=29.5, Z=18.0; сферата е отвън при ±39.15)
    for (sx = [-1, 1])
        lower_link_bracket(sx);

    // В) 2x Горни 4-link кули (върху +Y ушите на MR128 капаците Z=40.255, ухо 4.0 mm при |X|=31.0, Y=14.0, Z=49.5; сферата е отвътре при ±24.35)
    for (sx = [-1, 1])
        upper_link_tower(sx);

    // Г) Стойка pinion_bevel_stand + полукапак + комбиниран пиньон 16T/17T + чашка 17T (от Build123d)
    translate([0, 0, diff_axis_h])
        pinion_bevel_unit();

    // Д) Кормилни носачи на шенкелите + съединителна щанга (CMS, само на предния мост)
    if (!is_rear)
        cms_axle_steering_hardware(steer = steer);
}

// Долна 4-link конзола (под ухото ±25.4, 21.0, Z=9.0..12.0 -> стъпка напред пред стъпалото на пантата Y=19.0 ->
// навън до ухо 4.0 mm при |X|=32.5, Y=29.5, Z=18.0 с 2.0 mm външно разширение ф5.25 mm; сферата е отвън при ±40.45 mm)
module lower_link_bracket(sx = 1) {
    ear_x     = 25.40;
    ear_y     = 21.00;
    tab_x     = low_ax_tab_x;          // 32.50 mm (|X| = 30.50..34.50 mm)
    tab_y     = low_ax_y;              // 29.50 mm
    tab_z     = front_lower_axle[2];   // 18.00 mm
    ear_r     = plat_ear_d / 2;        // 4.50 mm (1.88 mm стена около ф5.25 mm)
    z_bot     = 9.00;
    z_pad_top = 12.00;

    color("RoyalBlue")
    mirror([sx < 0 ? 1 : 0, 0, 0])
    difference() {
        union() {
            // 1) Кръгла основа под ухото на централната плоча (Z=9.0..12.0)
            translate([ear_x, ear_y, z_bot])
                cylinder(d = 9.0, h = z_pad_top - z_bot);
            // 2) Плоска стъпка напред (+Y) пред стъпалото на пантата (Y <= 19.0 mm)
            translate([ear_x - 4.5, ear_y, z_bot])
                cube([9.0, (tab_y + ear_r) - ear_y, z_pad_top - z_bot]);
            // 3) Основа на антиротационния зъб (Z=9.0..12.0)
            translate([ear_x, ear_y, z_bot])
                cube([32.05 - ear_x, 4.5, z_pad_top - z_bot]);
            // 4) Антиротационен зъб до плоския ръб X=29.90 mm (0.15 mm хлабина, 0.30 mm под BevelBase Z=16.0)
            translate([30.05, ear_y, z_pad_top - 0.05])
                cube([2.0, 4.5, 3.75]);
            // 5) Мост навън (+X) при Y=25.0..34.0 (+6.0 mm пред стъпалото на пантата)
            translate([ear_x, tab_y - ear_r, z_bot])
                cube([(tab_x + link_tab_t / 2) - ear_x, plat_ear_d, z_pad_top - z_bot]);
            // 6) Вътрешна усилваща косинка (Z <= 15.70 mm, под BevelBase / BevelBaseEar)
            hull() {
                translate([28.0, tab_y - 3.0, z_bot])
                    cube([3.0, 6.0, z_pad_top - z_bot]);
                translate([tab_x - link_tab_t / 2, tab_y - 3.0, z_pad_top])
                    cube([1.0, 6.0, 3.70]);
            }
            // 7) Вертикално монтажно ухо 4.00 mm (X=30.5..34.5, Y=25.0..34.0, Z=9.0..22.5, ф9.0 mm)
            hull() {
                translate([tab_x - link_tab_t / 2, tab_y - ear_r, z_bot])
                    cube([link_tab_t, plat_ear_d, z_pad_top - z_bot]);
                translate([tab_x, tab_y, tab_z])
                    rotate([0, 90, 0]) cylinder(d = plat_ear_d, h = link_tab_t, center = true);
            }
        }
        // Резбови отвор M3 под болта на централното ухо + 0.40 mm фаска 45° отгоре
        translate([ear_x, ear_y, z_bot - 1.0])
            cylinder(d = 2.65, h = (z_pad_top - z_bot) + 2.0);
        translate([ear_x, ear_y, z_pad_top - 0.40])
            cylinder(d1 = 2.65, d2 = 3.55, h = 0.45);
        // Проходен отвор ф3.2 mm + външно разширение ф5.25 x 2.00 mm за цилиндъра на сферата
        translate([tab_x, tab_y, tab_z])
            rotate([0, 90, 0]) cylinder(d = plat_ear_hole_d, h = link_tab_t + 2.0, center = true);
        translate([tab_x + link_tab_t / 2 - pip_cbore_depth, tab_y, tab_z])
            rotate([0, 90, 0]) cylinder(d = pip_cbore_d, h = pip_cbore_depth + 0.5, $fn = 32);
    }
}

// За 3D печат БЕЗ подпори: ляга плоско на дъното Z=9.0 -> Z=0 (13.6 x 17.5 x 13.5 mm)
module lower_link_bracket_print(sx = 1) {
    translate([-sx * 28.0, -25.0, -9.0])
        lower_link_bracket(sx);
}

// Горна 4-link кула (върху +Y ухото на MR128 капака при Z=40.255 -> ухо 4.0 mm по външния ръб |X|=32.5
// с 2.0 mm вътрешно разширение ф5.25 mm; оставя отвора (±25.4, 11.2) напълно свободен отгоре)
module upper_link_tower(sx = 1) {
    cap_top_z = diff_axis_h + 4.10;    // 40.255 mm (горна повърхност на ухото на полукапака)
    ear_x     = 25.40;
    ear_y     = 11.20;
    foot_h    = 3.00;
    lip_d     = 2.50;
    tab_x     = upp_ax_tab_x;          // 32.50 mm (|X| = 30.50..34.50 mm)
    tab_y     = upp_ax_y;              // 14.00 mm
    tab_z     = front_upper_axle[2];   // 49.50 mm
    ear_r     = plat_ear_d / 2;        // 4.50 mm (1.88 mm стена около ф5.25 mm)
    x_out     = tab_x + link_tab_t / 2; // 34.50 mm (плоска външна стена за печат БЕЗ подпори)

    color("RoyalBlue")
    mirror([sx < 0 ? 1 : 0, 0, 0])
    difference() {
        union() {
            // 1) Монтажна пета върху ухото на полукапака (Y=8.50..14.20 -> +0.49 mm до купола)
            translate([21.40, 8.50, cap_top_z])
                cube([x_out - 21.40, 5.70, foot_h]);
            // 2) Мост над 0.10 mm хлабина при задния ръб Y=14.20 (само над cap_top_z)
            translate([21.40, 14.10, cap_top_z])
                cube([x_out - 21.40, 0.30, foot_h]);
            // 3) Пълноширочинен антиротационен борд зад Y=14.20 (Y=14.30..16.30, Z=37.755..43.255)
            translate([21.40, 14.30, cap_top_z - lip_d])
                cube([x_out - 21.40, 2.00, foot_h + lip_d]);
            // 4) Задно усилващо ребро зад главата на болта M3 (0 надвис при печат на x_out)
            hull() {
                translate([26.00, 14.30, cap_top_z])
                    cube([x_out - 26.00, 2.00, foot_h]);
                translate([tab_x - link_tab_t / 2, 14.30, cap_top_z])
                    cube([link_tab_t, 2.00, foot_h + 2.50]);
            }
            // 5) Вертикално монтажно ухо 4.00 mm (X=30.5..34.5, Y=9.5..18.5, Z=40.255..54.0, ф9.0 mm)
            hull() {
                translate([tab_x - link_tab_t / 2, tab_y - ear_r, cap_top_z])
                    cube([link_tab_t, plat_ear_d, foot_h]);
                translate([tab_x, tab_y, tab_z])
                    rotate([0, 90, 0]) cylinder(d = plat_ear_d, h = link_tab_t, center = true);
            }
        }
        // Проходен отвор M3 със скрита конусна фаска отгоре за болта на полукапака
        translate([ear_x, ear_y, cap_top_z - 1.0])
            cylinder(d = 3.40, h = foot_h + 2.0);
        translate([ear_x, ear_y, cap_top_z + foot_h - 1.65])
            cylinder(d1 = 3.40, d2 = 5.60, h = 1.75);
        // Проходен отвор ф3.2 mm + вътрешно разширение ф5.25 x 2.00 mm за цилиндъра на сферата
        translate([tab_x, tab_y, tab_z])
            rotate([0, 90, 0]) cylinder(d = plat_ear_hole_d, h = link_tab_t + 2.0, center = true);
        translate([tab_x - link_tab_t / 2 - 0.5, tab_y, tab_z])
            rotate([0, 90, 0]) cylinder(d = pip_cbore_d, h = pip_cbore_depth + 0.5, $fn = 32);
    }
}

// За 3D печат БЕЗ подпори: ляга на плоската външна стена |X|=x_out -> Z=0 (16.2 x 10.0 x 13.1 mm)
module upper_link_tower_print(sx = 1) {
    x_out = upp_ax_tab_x + link_tab_t / 2;
    z_mid = ((diff_axis_h + 4.10 - 2.50) + (front_upper_axle[2] + plat_ear_d / 2)) / 2;
    y_mid = (8.50 + (upp_ax_y + plat_ear_d / 2)) / 2;
    if (sx >= 0) {
        translate([-z_mid, -y_mid, x_out])
        rotate([0, 90, 0])
            upper_link_tower(1);
    } else {
        translate([ z_mid, -y_mid, x_out])
        rotate([0, -90, 0])
            upper_link_tower(-1);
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

        // Отвори M3 в ушите (със скрита фаска ф5.4x1.65 отгоре) + достъп за шестогран при (-25.4, 21.0)
        for (sx = [-1, 1]) {
            translate([sx * ear_x, ear_y, stand_top_z - 1.0]) cylinder(d = 3.4, h = 6.0);
            translate([sx * ear_x, ear_y, base_top_z - 1.65]) cylinder(d1 = 3.4, d2 = 5.7, h = 1.90);
        }
        translate([-ear_x, ear_y, base_top_z]) cylinder(d = 6.4, h = 11.655);
        translate([-ear_x, ear_y, -4.50]) cylinder(d1 = 6.4, d2 = 3.6, h = 1.40);
        translate([-ear_x, ear_y, base_top_z]) cylinder(d = 3.6, h = 30.0);

        // Отвор ф5.05 mm за оста + горен M3 стопорен отвор ф2.65 mm в лявата опора (X = -22.75)
        translate([-26.0, a_drive, 0]) rotate([0, 90, 0]) cylinder(d = 5.05, h = 42.0);
        translate([-22.75, a_drive, 2.0]) cylinder(d = 2.65, h = 4.5);
        translate([-22.75, a_drive, 5.6]) cylinder(d1 = 2.65, d2 = 3.65, h = 0.5);

        // Легло ф15.10 mm за 2x 6700 (с входна фаска 0.25 mm) + външен аксиален борд ф13.0 mm
        translate([0, cradle_y0 - 0.5, 0]) rotate([-90, 0, 0]) cylinder(d = 15.10, h = 8.55);
        translate([0, cradle_y0 - 0.1, 0]) rotate([-90, 0, 0]) cylinder(d1 = 15.60, d2 = 15.10, h = 0.35);
        translate([0, cradle_y0 + 7.55, 0]) rotate([-90, 0, 0]) cylinder(d = 13.00, h = 2.50);

        for (sx = [-1, 1]) {
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, -6.5]) cylinder(d = 2.65, h = 7.0);
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, -0.4]) cylinder(d1 = 2.65, d2 = 3.65, h = 0.5);
        }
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
        translate([0, cradle_y0 - 0.1, 0]) rotate([-90, 0, 0]) cylinder(d1 = 15.60, d2 = 15.10, h = 0.35);
        translate([0, cradle_y0 + 7.55, 0]) rotate([-90, 0, 0]) cylinder(d = 13.00, h = 2.50);
        for (sx = [-1, 1]) {
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, 0.0]) cylinder(d = 3.4, h = 5.0);
            translate([sx * 11.2, cradle_y0 + cradle_len / 2, 4.10 - 1.65]) cylinder(d1 = 3.4, d2 = 5.7, h = 1.90);
        }
    }
}

// Плоча за печат: стойка (легнала на дъното Z=0) + притискащ капак (легнал на външния борд Y=46.50 -> Z=0)
// Габарит: 60.8 x 54.4 x 26.2 mm, 8.0 mm междина, 100% БЕЗ подпори (Prusa Mini)
module pinion_bevel_stand_print_plate() {
    translate([0, -24.0, center_center_z_offset()])
        pinion_bevel_stand_scad();
    translate([0, -32.0, 0.0])
    rotate([-90, 0, 0])
    translate([0, -46.50, 0.0])
        bevel_cup_cap_scad();
}
function center_center_z_offset() = stand_center_z - center_deck_top;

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

// Двуетажната централна платформа е разделена на 2 отделни детайла за печат БЕЗ подпори:
//   1) Голяма горна платформа с 4 крака (susp_view = 2, обърната наопаки -> краката стърчат нагоре!)
//   2) Малка долна плоча skid plate (susp_view = 10, 100% плоска отдолу, ушите стърчат само нагоре, 4x M3x10 отдолу)
module chassis_skid_and_crossmembers() {
    chassis_upper_deck_with_legs();
    chassis_lower_skid_plate();
}

// 1) ГОЛЯМА ГОРНА ПЛАТФОРМА + 4 КРАКА (с отвори ф4.0 mm в горните уши и резби M3 в краката)
module chassis_upper_deck_with_legs() {
    clr_x    = 0.10;
    wall_in  = 2.50;
    wall_out = 2.50;
    x_slot0  = rail_x - rail_t / 2 - clr_x;  // 49.05 mm
    x_slot1  = rail_x + rail_t / 2 + clr_x;  // 54.25 mm
    x_in     = x_slot0 - wall_in;            // 46.55 mm
    x_out    = x_slot1 + wall_out;           // 56.75 mm
    deck_z0  = rail_z0 + rail_h;             // 59.00 mm (ляга плътно върху гредите)
    deck_z1  = deck_z0 + 2.50;               // 61.50 mm
    pinch_z  = rail_z0 + rail_h / 2;         // 55.00 mm (съвпада със съществуващите ф4.0 mm отвори)

    color("DarkSlateGray")
    union() {
        // А) 4 симетрични крака (при печат наопаки стърчат нагоре под 64.2° БЕЗ подпори!)
        //    Завършват с вертикален бос 8x8x10 mm (Z=23.0..33.0) и отвор ф2.65x9 mm за резба M3 (M3x10 отдолу)
        for (sx = [-1, 1], sy = [-1, 1]) {
            difference() {
                union() {
                    hull() {
                        translate([sx * plat_leg_top_x, sy * plat_leg_y, deck_z0 - 0.5])
                            cube([plat_leg_w, plat_leg_w, 1.0], center = true);
                        translate([sx * plat_leg_bot_x, sy * plat_leg_y, 30.0])
                            cube([plat_leg_w, plat_leg_w, 1.0], center = true);
                    }
                    translate([sx * plat_leg_bot_x - plat_leg_w / 2, sy * plat_leg_y - plat_leg_w / 2, 23.0])
                        cube([plat_leg_w, plat_leg_w, 10.0]);
                }
                // Вертикален отвор ф2.65 x 9.0 mm за резба M3 + водеща фаска 0.40 mm x 45° откъм Z=23.0
                translate([sx * plat_leg_bot_x, sy * plat_leg_y, 22.9])
                    cylinder(d = 2.65, h = 9.1, $fn = 24);
                translate([sx * plat_leg_bot_x, sy * plat_leg_y, 22.95])
                    cylinder(d1 = 3.55, d2 = 2.65, h = 0.45, $fn = 24);
            }
        }

        // Б) Вътрешни уши 4.0 mm за горните носачи (|X|=29.0, Y=±39.5, Z=47.0, отвор ф3.2 mm; сферата е отвътре при ±22.35 mm)
        //    със странични рамена до |X|=46.0 (оставят центъра X ∈ [-21.5, +21.5] отворен за Pololu 37D!)
        for (sy = [-1, 1], sx = [-1, 1]) {
            translate([sx > 0 ? 21.5 : -46.0, sy * upp_ch_y - 3.0, deck_z0 - 2.5])
                cube([46.0 - 21.5, 6.0, 2.5]);
            difference() {
                hull() {
                    translate([sx * upp_ch_tab_x, sy * upp_ch_y, front_upper_ch[2]])
                        rotate([0, 90, 0]) cylinder(d = plat_ear_d, h = link_tab_t, center = true);
                    translate([sx * upp_ch_tab_x, sy * upp_ch_y, deck_z0 - 1.25])
                        cube([link_tab_t, plat_ear_d, 2.5], center = true);
                }
                translate([sx * upp_ch_tab_x, sy * upp_ch_y, front_upper_ch[2]])
                    rotate([0, 90, 0]) cylinder(d = plat_ear_hole_d, h = link_tab_t + 2.0, center = true);
                // Вътрешно разширение ф5.25 x 2.00 mm (сферата е отвътре; остават 2.0 mm стена за главата M3)
                translate([sx * (upp_ch_tab_x - link_tab_t / 2 + pip_cbore_depth / 2 - 0.25), sy * upp_ch_y, front_upper_ch[2]])
                    rotate([0, 90, 0]) cylinder(d = pip_cbore_d, h = pip_cbore_depth + 0.5, center = true, $fn = 32);
            }
        }

        // В) Затворена централна горна рама (Z = 59.0..61.5 mm) с 3-странни П-скоби и 6x M3x12
        //    към съществуващите отвори в надлъжните греди (Y = -56, +56, +78 mm, Z = 55.0 mm!)
        difference() {
            union() {
                // Преден мост (Y = -62..-46 mm, затваря предната част пред оста на Pololu 37D)
                translate([-x_out, -62.0, deck_z0])
                    cube([2 * x_out, 16.0, deck_z1 - deck_z0]);
                // Странични площадки за електроника (X = ±21.5..±46.0, Y = -46..+40 — чисто от втулките!)
                for (sx = [-1, 1])
                    translate([sx > 0 ? 21.5 : -46.0, -46.0, deck_z0])
                        cube([24.5, 86.0, deck_z1 - deck_z0]);
                // Задна площадка за батерия (Y = +40..+84 mm, +6.5 mm зад мотора)
                translate([-x_out, 40.0, deck_z0])
                    cube([2 * x_out, 44.0, deck_z1 - deck_z0]);
                // П-образни обхващащи скоби на двете греди (отпред Y=-62..-46, отзад Y=+40..+84)
                for (sx = [-1, 1])
                    mirror([sx < 0 ? 1 : 0, 0, 0]) {
                        translate([x_in, -62.0, rail_z0])
                            cube([x_out - x_in, 16.0, deck_z1 - rail_z0]);
                        translate([x_in, 40.0, rail_z0])
                            cube([x_out - x_in, 44.0, deck_z1 - rail_z0]);
                    }
            }

            // Канали за надлъжните греди (5.20 x 8.10 mm, отворени отдолу)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0]) {
                    translate([x_slot0, -62.5, rail_z0 - 0.1])
                        cube([x_slot1 - x_slot0, 17.0, rail_h + 0.1]);
                    translate([x_slot0, 39.5, rail_z0 - 0.1])
                        cube([x_slot1 - x_slot0, 45.0, rail_h + 0.1]);
                }

            // 6x хоризонтални отвора M3x12 (външна фаска ф5.65 -> ф3.4 проходен -> ф2.65 резба) на Y = -56, +56, +78
            for (sx = [-1, 1], py = [-56.0, 56.0, 78.0])
                mirror([sx < 0 ? 1 : 0, 0, 0]) {
                    translate([x_slot1 - 0.1, py, pinch_z])
                    rotate([0, 90, 0]) {
                        cylinder(d = 3.4, h = wall_out + 0.3);
                        translate([0, 0, wall_out + 0.1 - 1.45])
                            cylinder(d1 = 3.4, d2 = 5.65, h = 1.55);
                    }
                    translate([x_in - 0.5, py, pinch_z])
                    rotate([0, 90, 0])
                        cylinder(d = 2.65, h = wall_in + 1.0);
                }

            // 2x вертикални проходни отвора ф3.2 mm за болтовете M3 на подпорните скоби (Upper Deck Support Bracket, Y = 0)
            for (sx = [-1, 1])
                translate([sx * (rail_x + (joiner_wall_out - joiner_wall_in) / 2 - 9.0), 0.0, deck_z0 - 0.5])
                    cylinder(d = 3.2, h = (deck_z1 - deck_z0) + 1.0, $fn = 24);

            // 4x скрити конусни отвора отгоре (Z = 61.50 mm) за M3x10 към стойките на мотора Pololu 37D
            for (sx = [-1, 1], py = [mm_f_bolt_y, mm_r_bolt_y]) {
                translate([sx * mm_top_bolt_x, py, deck_z0 - 0.5])
                    cylinder(d = 3.40, h = (deck_z1 - deck_z0) + 1.0, $fn = 24);
                translate([sx * mm_top_bolt_x, py, deck_z1 - 1.05])
                    cylinder(d1 = 3.40, d2 = 5.50, h = 1.10, $fn = 24);
            }
        }
    }
}

// За 3D печат БЕЗ подпори: обърната с горната плоска страна на Z=0 (краката стърчат нагоре до Z=38.5 mm!)
module chassis_upper_deck_print() {
    deck_z1 = rail_z0 + rail_h + 2.50; // 61.50 mm
    translate([0, 11.0, deck_z1])
    rotate([180, 0, 0])
        chassis_upper_deck_with_legs();
}

// 2) МАЛКА ДОЛНА ПЛАТФОРМА (skid plate, 100% плоска отдолу на Z=20.0 mm, ушите стърчат само нагоре, отвори ф3.2 mm)
module chassis_lower_skid_plate() {
    color("SlateGray")
    difference() {
        union() {
            // Основна плоча (60.0 x 68.0 x 3.0 mm, Z = 20.0..23.0 mm)
            translate([-30.0, -34.0, 20.0])
                cube([60.0, 68.0, 3.0]);

            // 4 долни уши 4.0 mm за 4-link носачите (стърчат САМО нагоре: Z = 20.0..28.0 mm, отвор ф3.2 mm)
            for (sx = [-1, 1], sy = [-1, 1]) {
                hull() {
                    translate([sx * low_ch_tab_x - link_tab_t / 2,
                               sy > 0 ? 32.5 : -(low_ch_y + plat_ear_d / 2),
                               20.0])
                        cube([link_tab_t, (low_ch_y + plat_ear_d / 2) - 32.5, 3.0]);
                    translate([sx * low_ch_tab_x, sy * low_ch_y, front_lower_ch[2]])
                        rotate([0, 90, 0]) cylinder(d = plat_ear_d, h = link_tab_t, center = true);
                }
            }
        }

        // 4x отвора ф3.20 mm + външно разширение ф5.25 x 2.00 mm в долните уши (винт M3)
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * low_ch_tab_x, sy * low_ch_y, front_lower_ch[2]])
                rotate([0, 90, 0]) cylinder(d = plat_ear_hole_d, h = link_tab_t + 2.0, center = true);
            translate([sx * (low_ch_tab_x + link_tab_t / 2 - pip_cbore_depth / 2 + 0.25), sy * low_ch_y, front_lower_ch[2]])
                rotate([0, 90, 0]) cylinder(d = pip_cbore_d, h = pip_cbore_depth + 0.5, center = true, $fn = 32);
        }

        // 4x скрити конусни отвора отдолу (Z=20.0) за винтове M3x10 към 4-те крака на голямата платформа
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * plat_leg_bot_x, sy * plat_leg_y, 19.5])
                cylinder(d = 3.40, h = 4.0, $fn = 24);
            translate([sx * plat_leg_bot_x, sy * plat_leg_y, 19.95])
                cylinder(d1 = 5.65, d2 = 3.40, h = 1.70, $fn = 24);
        }

        // 4x скрити конусни отвора отдолу (Z=20.0) за винтове M3x10 към стойките на мотора Pololu 37D
        for (sx = [-1, 1], py = [mm_f_bolt_y, mm_r_bolt_y]) {
            translate([sx * mm_bot_bolt_x, py, 19.5])
                cylinder(d = 3.40, h = 4.0, $fn = 24);
            translate([sx * mm_bot_bolt_x, py, 19.95])
                cylinder(d1 = 5.65, d2 = 3.40, h = 1.70, $fn = 24);
        }
    }
}

// За 3D печат БЕЗ подпори: напълно плоска долна страна на Z=0 (ушите стърчат нагоре до Z=8.0 mm)
module chassis_lower_skid_print() {
    translate([0, 0, -20.0])
        chassis_lower_skid_plate();
}


// ============================================================================
// 5. ЦЕНТРАЛЕН МОТОР POLOLU 37D 12V 19:1 (530 RPM, 37Dx52L) — ТОЧНО В СРЕДАТА (X=0)!
//    (1:1 шевронна раздатка Z=19 -> Z=19, m=1.0, x=+0.104, β=20°, a=19.20 mm — transfer_gears_m1.py;
//     стойките се завинтват с 8x M3x10 към горната и долната платформа, БЕЗ контакт със страничните греди!)
// ============================================================================
module central_motor_transfer_unit() {
    y_plate_f = mm_y_plate_f;        // -23.0 .. -15.6 mm (плътна предна стойка 7.4 mm без чупки!)
    y_plate_r = mm_y_plate_r;        // +16.6 .. +24.0 mm (плътна задна стойка 7.4 mm без чупки!)
    r_add     = 10.60;               // Външен радиус на Z=19, m=1.0, x=+0.104 (OD = 21.19 mm, transfer_gears_m1.py)

    // Визуализация на Pololu 37D 12V 19:1 (X=0, Z=61.7, Y=-15.6..+36.4 mm — 100% баланс!)
    color("Silver") {
        translate([0, motor_face_y, motor_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_gb_d, h = p37d_gb_l);
        translate([0, motor_face_y + p37d_gb_l, motor_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_can_d, h = p37d_body_l - p37d_gb_l);
    }

    // Ексцентричен центроващ праг (Ø12x6 mm) + D-вал Ø6 mm (право надолу при Z=54.7, Y=-37.6..-21.6)
    color("DimGray") {
        translate([0, motor_face_y - p37d_boss_h, motor_shaft_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_boss_d, h = p37d_boss_h);
        translate([0, motor_face_y - p37d_boss_h - p37d_shaft_l, motor_shaft_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_shaft_d, h = p37d_shaft_l);
    }

    // 1:1 Раздатъчни шевронни колела Z=19 -> Z=19 (m=1.0, x=+0.104, β=20°, a=19.20 mm, w=6.0 mm, Y=-29.3..-23.3 — Build123d: transfer_gears_m1.py)
    gear_w  = 6.0;
    gear_y0 = mm_y_plate_f - 0.3 - gear_w; // -29.30 mm
    color("Crimson")
    translate([0, gear_y0, motor_shaft_z])
    rotate([-90, 0, 0])
        cylinder(r = r_add, h = gear_w);

    color("DarkOrange")
    translate([0, gear_y0, transfer_z])
    rotate([-90, 0, 0])
        cylinder(r = r_add, h = gear_w);

    // Централен вал на раздатъчната кутия (X=0, Z=35.5, Y=-30..+30) + 2x MR128
    color("Gold")
    translate([0, -30.0, transfer_z])
    rotate([-90, 0, 0])
        cylinder(d = 5.0, h = 60.0);

    color("LightSlateGray", 0.7)
    for (y0 = [mm_y_plate_f + (mm_front_t - 3.5) / 2, mm_y_plate_r + (mm_rear_t - 3.5) / 2])
        translate([0, y0, transfer_z])
        rotate([-90, 0, 0])
            _sc_bearing(12.0, 8.0, 3.5);

    // Две симетрични dogbone чашки (ID 6.0 x 8.0 mm, Y = ±38.0 mm -> 30.0 mm полуоски)
    for (sy = [-1, 1]) {
        color("Gold")
        translate([0, sy * transfer_cup_y, transfer_z])
        rotate([sy > 0 ? 90 : -90, 0, 0])
            _sc_drive_cup_only();
    }

    // Предна и задна носеща стойка (8x M3x10 към горната и долната платформа, БЕЗ връзка към гредите)
    motor_mount_front_plate();
    motor_mount_rear_plate();
}

// Предна стойка на мотора — изцяло плоска 7.40 mm без чупки (Y = -23.0..-15.6 mm, |X| <= 34.0 mm)
module motor_mount_front_plate() {
    color("SteelBlue", 0.85)
    difference() {
        union() {
            // Централен пилон до skid plate (X = -19..+19, Z = 23.0..61.7, дебелина 7.40 mm)
            translate([-19.0, mm_y_plate_f, 23.0])
                cube([38.0, mm_front_t, motor_z - 23.0]);
            // Кръгъл фланец за редуктора Pololu 37D (Ø39.0 mm, дебелина 7.40 mm)
            translate([0, mm_y_plate_f, motor_z])
            rotate([-90, 0, 0])
                cylinder(d = p37d_gb_d + 2.2, h = mm_front_t);
            // Горни рамена (Z = 51.0..59.0 mm, дебелина 7.40 mm — лягат плътно под горната платформа!)
            translate([-mm_arm_x_max, mm_y_plate_f, rail_z0])
                cube([2 * mm_arm_x_max, mm_front_t, rail_h]);
        }
        // Легло MR128 за централния вал (Z=35.5)
        translate([0, mm_y_plate_f - 0.5, transfer_z])
        rotate([-90, 0, 0])
            cylinder(d = 12.15, h = mm_front_t + 1.0);
        // Пилотен отвор Ø12.3 mm за ексцентричния праг (Z=54.7)
        translate([0, mm_y_plate_f - 0.5, motor_shaft_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_boss_d + 0.30, h = mm_front_t + 1.0);
        // 6x проходни отвора M3 (ф3.4 mm) на PCD Ø31.0 mm (M3x10 -> 2.60 mm резба ≤3.0 mm макс.!)
        for (k = [0 : 5]) {
            th = motor_shaft_ang + 30 + k * 60;
            translate([p37d_pcd_r * cos(th), mm_y_plate_f - 0.5, motor_z + p37d_pcd_r * sin(th)])
            rotate([-90, 0, 0])
                cylinder(d = 3.4, h = mm_front_t + 1.0, $fn = 24);
        }
        // 2x горни глухи отвора ф2.65 x 7.6 mm за резба M3 (M3x10 отгоре през Z = 61.50 mm)
        for (sx = [-1, 1]) {
            translate([sx * mm_top_bolt_x, mm_f_bolt_y, 51.4])
                cylinder(d = 2.65, h = 7.7, $fn = 24);
            translate([sx * mm_top_bolt_x, mm_f_bolt_y, 58.65])
                cylinder(d1 = 2.65, d2 = 3.55, h = 0.45, $fn = 24);
        }
        // 2x долни глухи отвора ф2.65 x 7.6 mm за резба M3 (M3x10 отдолу през Z = 20.00 mm)
        for (sx = [-1, 1]) {
            translate([sx * mm_bot_bolt_x, mm_f_bolt_y, 22.9])
                cylinder(d = 2.65, h = 7.7, $fn = 24);
            translate([sx * mm_bot_bolt_x, mm_f_bolt_y, 22.95])
                cylinder(d1 = 3.55, d2 = 2.65, h = 0.45, $fn = 24);
        }
    }
}

// Задна стойка на мотора + U-люлка — изцяло плоска 7.40 mm без чупки (Y = +16.6..+24.0 mm, |X| <= 34.0 mm)
module motor_mount_rear_plate() {
    color("SteelBlue", 0.85)
    difference() {
        union() {
            // Централен пилон до skid plate (X = -19..+19, Z = 23.0..motor_z, дебелина 7.40 mm)
            translate([-19.0, mm_y_plate_r, 23.0])
                cube([38.0, mm_rear_t, motor_z - 23.0]);
            // Горни рамена (Z = 51.0..59.0 mm, дебелина 7.40 mm — лягат плътно под горната платформа!)
            translate([-mm_arm_x_max, mm_y_plate_r, rail_z0])
                cube([2 * mm_arm_x_max, mm_rear_t, rail_h]);
        }
        // Легло MR128 за централния вал (Z=35.5)
        translate([0, mm_y_plate_r - 0.5, transfer_z])
        rotate([-90, 0, 0])
            cylinder(d = 12.15, h = mm_rear_t + 1.0);
        // U-люлка Ø35.2 mm под тялото Ø34.8 mm на мотора (Z_center = 61.7)
        translate([0, mm_y_plate_r - 0.5, motor_z])
        rotate([-90, 0, 0])
            cylinder(d = p37d_can_d + 0.40, h = mm_rear_t + 1.0);
        // 2x горни глухи отвора ф2.65 x 7.6 mm за резба M3 (M3x10 отгоре през Z = 61.50 mm)
        for (sx = [-1, 1]) {
            translate([sx * mm_top_bolt_x, mm_r_bolt_y, 51.4])
                cylinder(d = 2.65, h = 7.7, $fn = 24);
            translate([sx * mm_top_bolt_x, mm_r_bolt_y, 58.65])
                cylinder(d1 = 2.65, d2 = 3.55, h = 0.45, $fn = 24);
        }
        // 2x долни глухи отвора ф2.65 x 7.6 mm за резба M3 (M3x10 отдолу през Z = 20.00 mm)
        for (sx = [-1, 1]) {
            translate([sx * mm_bot_bolt_x, mm_r_bolt_y, 22.9])
                cylinder(d = 2.65, h = 7.7, $fn = 24);
            translate([sx * mm_bot_bolt_x, mm_r_bolt_y, 22.95])
                cylinder(d1 = 3.55, d2 = 2.65, h = 0.45, $fn = 24);
        }
    }
}

// Плоча за 3D печат (susp_view = 12): предна (7.4 mm) + задна (7.4 mm) стойка легнали плоско на Z = 0 (144.0 x 58.2 x 7.4 mm, БЕЗ подпори)
module motor_mounts_print_plate() {
    translate([-38.0, 0, 0])
    rotate([90, 0, 0])
    translate([0, -mm_y_plate_f, -52.1])
        motor_mount_front_plate();

    translate([38.0, 0, 0])
    rotate([-90, 0, 0])
    translate([0, -(mm_y_plate_r + mm_rear_t), -42.35])
        motor_mount_rear_plate();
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

// Print-in-place 4-link щангите (_pip_chamf_cyl, suspension_link, short/long_suspension_link_print)
// са изнесени в самостоятелния файл: wheel-and-transmission/Suspension Links Print-In-Place.scad

// Централна dogbone полуоска (кучешка кост с две сфери ф5.8 mm, плоска база за печат и отвори ф1.5 mm за щифтове)
module center_dogbone_shaft(p_axle, p_transfer) {
    v   = p_transfer - p_axle;
    len = norm(v);
    ex  = v / len;
    up0 = (abs(ex[2]) < 0.99) ? [0, 0, 1] : [1, 0, 0];
    ey0 = cross(up0, ex);
    ey  = ey0 / norm(ey0);
    ez  = cross(ex, ey);

    multmatrix([
        [ex[0], ey[0], ez[0], p_axle[0]],
        [ex[1], ey[1], ez[1], p_axle[1]],
        [ex[2], ey[2], ez[2], p_axle[2]],
        [0,     0,     0,     1        ]
    ])
        _sc_center_dogbone_body(shaft_len = len, show_pins = true);
}

// Печатаема централна dogbone полуоска (по Х = 0..shaft_len, плоска база Z = -flat_z, вертикални отвори ф1.50 mm)
module _sc_center_dogbone_body(shaft_len = 30.0, show_pins = false) {
    ball_d        = dogbone_param("ball_d");      // 5.80 mm (за чашки ф6.0 mm)
    pin_hole_d    = dogbone_param("pin_hole_d");  // 1.50 mm (за набиване на стоманени щифтове ф1.5 x 9.5 mm)
    flat_z        = dogbone_param("flat_z");      // 2.45 mm (плоска основа за печат БЕЗ подпори)
    neck_free_len = 6.2;                          // Свободна шийка ф3.5 mm от центъра на всяка сфера (±20° ъгъл, +1.0 mm)
    body_d        = 5.4;                          // Заоблено централно тяло ф5.4 mm (плоска основа 2.27 mm без остри ръбове)
    body_x0       = min(7.6, shaft_len / 2 - 0.5);

    color("Gold")
    difference() {
        union() {
            // А) Двете крайни сфери ф5.8 mm (при X = 0 и X = shaft_len)
            sphere(d = ball_d, $fn = 48);
            translate([shaft_len, 0, 0]) sphere(d = ball_d, $fn = 48);

            // Б) Свободни шийки ф3.5 mm при двете сфери (свободна зона за ъгъла в чашките)
            rotate([0, 90, 0]) cylinder(d = 3.5, h = shaft_len, $fn = 36);

            // В) Плавен заоблен преход от шийките ф3.5 mm към усилено централно тяло ф5.4 mm (без правоъгълни ръбове)
            hull() {
                translate([neck_free_len, 0, 0]) sphere(d = 3.5, $fn = 36);
                translate([body_x0, 0, 0])       sphere(d = body_d, $fn = 44);
            }
            hull() {
                translate([body_x0, 0, 0])             sphere(d = body_d, $fn = 44);
                translate([shaft_len - body_x0, 0, 0]) sphere(d = body_d, $fn = 44);
            }
            hull() {
                translate([shaft_len - body_x0, 0, 0])       sphere(d = body_d, $fn = 44);
                translate([shaft_len - neck_free_len, 0, 0]) sphere(d = 3.5, $fn = 36);
            }
        }

        // Равно срязване отдолу за плътна база за печат (Z = -flat_z)
        translate([-10, -10, -flat_z - 10])
            cube([shaft_len + 20, 20, 10]);

        // Симетрично срязване отгоре за динамичен баланс (Z = +flat_z)
        translate([-10, -10, flat_z])
            cube([shaft_len + 20, 20, 10]);

        // 2x вертикални отвора ф1.50 mm за набиване на стоманени щифтове в двете сфери
        for (x0 = [0, shaft_len])
            translate([x0, 0, 0])
                cylinder(d = pin_hole_d, h = 12, center = true, $fn = 24);
    }

    // Визуализация на двата стоманени щифта ф1.5 x 9.5 mm (само в сглобения изглед)
    if (show_pins)
        color("Crimson")
        for (x0 = [0, shaft_len])
            translate([x0, 0, 0])
                cylinder(d = 1.5, h = 9.5, center = true, $fn = 16);
}

// Плоча за 3D печат (susp_view = 5): легнала на плоската страна (Z = 0..4.90 mm, 35.8 x 5.8 mm, БЕЗ подпори)
module center_dogbone_shaft_print() {
    shaft_len = (wheelbase / 2 - bevel_ball_y) - transfer_ball_y; // 30.00 mm
    flat_z    = dogbone_param("flat_z");                          // 2.45 mm
    translate([-shaft_len / 2, 0, flat_z])
        _sc_center_dogbone_body(shaft_len = shaft_len, show_pins = false);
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
