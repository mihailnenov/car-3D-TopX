// ============================================================================
// ПЛОЧИ ЗА 3D ПЕЧАТ (240 x 240 mm) — ДИФЕРЕНЦИАЛ И СТОЙКИ
//
// Този файл НЕ дублира геометрията на детайлите – всички модули се внасят
// директно от изходните файлове чрез use <...>, за да остават синхронизирани:
//   - Flanges + Planet Gears.scad                 -> фланци Z=27, сателитни оси
//   - Helical Gear Deferantial - New Small.scad   -> пиньон Z=12, колело Z=10
//   - ../wheel-and-transmission/Single Dogbone Shaft.scad -> колело Z=14 с главина MR128 + полуоска-кучешка кост
//   - ../wheel-and-transmission/Wheel Drum.scad           -> барабан / джанта (20 mm)
//   - ../wheel-and-transmission/Wheel Axle with Integrated Drive Cup.scad -> главина с чашка
//   - Defential Stand Bottom.scad                 -> шаси/стойка, лагерни стойки, полукапаци, скоби
//   - Rear Axle Stand.scad                       -> 3-делна задна стойка, задни лагерни стойки, главини, прави полуоски
//   - ../wheel-and-transmission/Spring Holding Bracket.scad -> предни скоби за пружините
//   - ../wheel-and-transmission/Rear Spring And Bearing Holder.scad -> комбинирани задни държачи MR128 + пружинно легло
//   - ../Suspension and Chassis.scad               -> надлъжни полугреди на рамата, съединителни втулки, П-образни горни държачи за пружините
//
// Изгледи (plate_view):
//   1 = Плоча 1 (9 бр.): 2 фланеца Z=27 + 5 външни зъбни колела + 2 полуоски-кучешки кости
//       (1x задвижващ пиньон Z=12, 2x крайни колела Z=10, 2x колела Z=14 за MR128, 2x полуоски)
//   2 = Плоча 2 (11 бр.): Всички стойки и скоби (100% без подпори)
//       (3-делна предна стойка: централна плоча + 2 крила, 2x големи лагерни стойки 2x MR128,
//        2x полукапаци/скоби 2x MR128, 2x малки лагерни стойки MR128,
//        1x скоба на горната панта L, 1x скоба на горната панта R)
//   3 = Плоча 3 (6 бр.): Само сателитните оси (40 mm, стъпка 20 mm за Brim)
//   4 = Плоча 4 (10 бр.): Преден мост — 2x колела Z=14 (dogbone), 2x полуоски-кучешки кости,
//       2x барабани, 2x главини с чашки, 2x малки лагерни стойки MR128 (преди полуоските)
//   5 = Плоча 5 (19 бр.): Заден мост — 3-делна задна стойка, 6 лагерни стойки/капаци,
//       2x барабани, 2x задни главини, 2x колела Z=14, 2x комбинирани задни държача MR128/пружина, 2x прави полуоски
//   6 = Плоча 6 (14 бр., Prusa Mini 180x180 mm): Горна рама и държачи за пружините — 4x полугреди (131.85 mm по X),
//       2x съединителни втулки (36 mm), 4x П-образни горни държачи, 2x предни конзоли + 2x комбинирани задни държача MR128/пружина
// ============================================================================

use <Flanges + Planet Gears.scad>
use <Helical Gear Deferantial - New Small.scad>
use <../wheel-and-transmission/Single Dogbone Shaft.scad>
use <../wheel-and-transmission/Wheel Drum.scad>
use <../wheel-and-transmission/Wheel Axle with Integrated Drive Cup.scad>
use <Defential Stand Bottom.scad>
use <Rear Axle Stand.scad>
use <../wheel-and-transmission/Spring Holding Bracket.scad>
use <../wheel-and-transmission/Rear Spring And Bearing Holder.scad>
use <../Suspension and Chassis.scad>

$fn = 120;

/* [Избор на плоча за печат] */
// 1 = Фланци (2) + Външни зъбни колела (5) + Полуоски-кучешки кости (2)
// 2 = Всички стойки и скоби (шаси + лагерни стойки + полукапаци + скоби L/R)
// 3 = Само сателитните оси (6 бр.)
// 4 = Преден мост: 2x Z=14 + 2x полуоски (dogbone) + 2x барабани + 2x главини с чашки + 2x стойки MR128
// 5 = Заден мост (19 бр.): 3-делна задна стойка + 6 лагерни стойки/капаци + 2x барабани + 2x главини + 2x Z=14 + 2x комбинирани задни държача MR128/пружина + 2x прави полуоски
// 6 = Горна рама и държачи за пружините (14 бр., Prusa Mini 180x180 mm): 4x полугреди по X + 2x втулки + 4x П-носачи + 2x предни конзоли + 2x комбинирани задни държача
plate_view = 6; // [1:Плоча 1 - Фланци, външни колела и полуоски, 2:Плоча 2 - Всички стойки и скоби, 3:Плоча 3 - Само сателитните оси (6 бр.), 4:Плоча 4 - Преден мост (Z=14, полуоски, барабани, чашки, стойки MR128), 5:Плоча 5 - Заден мост (всички 19 детайла без подпори), 6:Плоча 6 - Горна рама и държачи за Prusa Mini (180x180)]

/* [Опции на плочата] */
bed_size_x                    = 240;   // Размер на плочата по X [mm]
bed_size_y                    = 240;   // Размер на плочата по Y [mm]
show_bed_outline              = true;  // Показва контура 240x240 mm като фонов преглед (не се експортира в STL)
include_main_chassis          = true;  // Включва основната стойка/шаси в Плоча 2 и Плоча 5
include_rear_spring_brackets  = true;  // Включва 2x задни скоби за пружините в Плоча 5
include_lower_spring_brackets = true;  // Включва 4x долни конзоли за пружини (2x предни + 2x задни) в Плоча 6

// Параметри от изходните файлове за точно позициониране на Z = 0
flange_thick   = carrier_param("flange_thick"); // 6.0 mm
fd_w           = dogbone_param("fd_w");         // 7.0 mm
dogbone_z      = dogbone_param("flat_z");       // 2.45 mm
dogbone_len    = dogbone_param("half_len");     // 27.415 mm
dogbone_ball   = dogbone_param("ball_d");       // 5.8 mm
rear_shaft_len = rear_param("rear_shaft_len");         // 32.415 mm
spring_brk_len = spring_bracket_param("total_length"); // 28.5 mm

// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ
// ============================================================================

if (show_bed_outline) {
    print_bed_outline(bed_size_x, bed_size_y);
    if (plate_view == 6 && bed_size_x > 180)
        print_bed_outline(180, 180);
}

if (plate_view == 1)
    plate_1_gears_flanges_pins();
else if (plate_view == 2)
    plate_2_stands_and_brackets();
else if (plate_view == 3)
    plate_3_planet_pins();
else if (plate_view == 4)
    plate_4_front_wheels_and_knuckles();
else if (plate_view == 5)
    plate_5_rear_axle();
else if (plate_view == 6)
    plate_6_chassis_rails_and_spring_holders();


// ============================================================================
// ПЛОЧА 1: 2x ФЛАНЕЦ Z=27 + 5x ВЪНШНИ КОЛЕЛА + 2x ПОЛУОСКИ
// Габарит на подредбата: ~123 x 83 mm (Z = 0..11.4 mm) — изцяло в 240x240 mm
// ============================================================================

module plate_1_gears_flanges_pins() {
    // Ред 1 (горе, Y = +32): 2x Шевронен фланец Z=27 (OD 34.8 mm, Z = 0..7 mm)
    // Плоската външна страна ляга на Z = 0, трите дистанционни шайби сочат нагоре
    color("LightSteelBlue")
    for (sx = [-1, 1])
        translate([sx * 23, 32, flange_thick])
            carrier_flange();

    // Ред 2 (Y = -4): 5-те външни зъбни колела (център: пиньон Z=12, отстрани: 2x Z=10 и 2x Z=14)
    // 1x Задвижващ шевронен пиньон Z=12 (OD 16.8 mm, Z = 0..11 mm, главината нагоре)
    color("Crimson")
    translate([0, -4, 0])
        drive_pinion();

    // 2x Шевронно колело Z=10 за полуоските (OD 15.0 mm, Z = 0..7 mm)
    color("MediumSeaGreen")
    for (sx = [-1, 1])
        translate([sx * 26, -4, 0])
            final_drive_gear();

    // 2x Шевронно колело Z=14 с главина за MR128 (OD 19.2 mm, Z = 0..11.4 mm, главината нагоре)
    color("Orchid")
    for (sx = [-1, 1])
        translate([sx * 52, -4, fd_w])
        rotate([180, 0, 0])
            wheel_gear();

    // Ред 3 (долу, Y = -30): 2x Полуоски-кучешки кости (30.3 x 5.8 mm, Z = 0..4.9 mm, легнали на плоската страна)
    dogbone_mid_x = (dogbone_len - dogbone_ball / 2) / 2;
    for (sx = [-1, 1])
        translate([sx * 22 - dogbone_mid_x, -30, dogbone_z])
            single_dogbone_shaft_printable();
}


// ============================================================================
// ПЛОЧА 2: ВСИЧКИ СТОЙКИ И СКОБИ (11 бр., 100% БЕЗ ПОДПОРИ)
// Габарит на подредбата: ~155 x 128 mm (Z = 0..24 mm) — изцяло в 240x240 mm
// ============================================================================

module plate_2_stands_and_brackets() {
    // Ред 1 (горе, Y = +38): 3-делна основна стойка (централна плоча Z=0..4.0 + 2 крила Z=0..12.5, ~150 x 52 mm)
    if (include_main_chassis)
        translate([0, 38, 0])
            front_stand_3pc_print();

    // Ред 2 (среда, Y = -12): Всички 6 лагерни стойки и полукапаци, легнали на плоската си страна (Z = 0)
    // 2x Полукапак / скоба за 2x MR128 (X локално [-9.0, -0.1] -> център -4.55, 8.9 x 28.4 mm)
    for (sx = [-1, 1])
        translate([sx * 9 - (-4.55), -12, 0])
            diff_bearing_cap_print();

    // 2x Голяма долна лагерна стойка за 2x MR128 (X локално [0, 23.06] -> център +11.53, 23.1 x 28.4 mm)
    for (sx = [-1, 1])
        translate([sx * 34 - 11.53, -12, 0])
            diff_bearing_block_print();

    // 2x Малка лагерна стойка за MR128 на колелата Z=14 (X локално [-8.0, 14.9] -> център +3.45, 22.9 x 25.6 mm)
    for (sx = [-1, 1])
        translate([sx * 66 - 3.45, -12, 0])
            wheel_bearing_block_print();

    // Ред 3 (долу, Y център = -50): 2x Скоби на горната панта L и R (30.0 x 28.3 mm, Z = 0..24 mm)
    // L: X локално [-5, +25] -> център +10; Y локално [0, 28.3] -> център +14.15
    translate([-22 - 10, -50 - 14.15, 0])
        kingpin_bracket_print();

    // R (огледална): X локално [-25, +5] -> център -10; Y локално [0, 28.3] -> център +14.15
    translate([22 - (-10), -50 - 14.15, 0])
        mirror([1, 0, 0])
            kingpin_bracket_print();
}


// ============================================================================
// ПЛОЧА 3: САМО САТЕЛИТНИТЕ ОСИ (6 бр. — за печат със специални здрави настройки)
// Габарит на подредбата: ~106 x 6.1 mm (Z = 0..40 mm) — стъпка 20 mm за Brim
// ============================================================================

module plate_3_planet_pins() {
    // 6x Сателитни оси (OD 6.1 mm, Z = 0..40 mm, стъпка 20 mm за Brim)
    color("OrangeRed")
    for (i = [0 : 5])
        translate([(i - 2.5) * 20, 0, 0])
            cantilever_planet_pin();
}


// ============================================================================
// ПЛОЧА 4: ПРЕДЕН МОСТ — 2x Z=14 + 2x ПОЛУОСКИ + 2x БАРАБАНИ + 2x ЧАШКИ + 2x СТОЙКИ MR128 (10 бр.)
// Габарит на подредбата: ~119 x 113 mm (Z = 0..36 mm) — 100% без подпори, в 240x240 mm
// ============================================================================

module plate_4_front_wheels_and_knuckles() {
    // Ред 1 (горе, Y = +42): 2x Барабани / джанти (OD 30.0 mm, Z = 0..20.0 mm, дъното на Z = 0)
    color("DimGray")
    for (sx = [-1, 1])
        translate([sx * 22, 42, 0])
            wheel_drum_symmetrical();

    // Ред 2 (Y = +6): 2x Главини с чашки (OD 22.0 mm, Z = 0..36.0 mm) + 2x Колела Z=14 (OD 19.2 mm, Z = 0..11.4 mm)
    for (sx = [-1, 1])
        translate([sx * 19, 6, 0])
            exact_wheel_hub_conical();

    color("Orchid")
    for (sx = [-1, 1])
        translate([sx * 50, 6, fd_w])
        rotate([180, 0, 0])
            wheel_gear();

    // Ред 3 (Y = -28): 2x Малки лагерни стойки за MR128 преди полуоските (22.9 x 25.6 mm, Z = 0..6.5 mm)
    // Локално X = [-8.0, +14.9] (център +3.45 mm), легнали на плоската външна страна
    for (sx = [-1, 1])
        translate([sx * 22 - 3.45, -28, 0])
            wheel_bearing_block_print();

    // Ред 4 (долу, Y = -53): 2x Полуоски-кучешки кости (30.3 x 5.8 mm, Z = 0..4.9 mm, легнали на плоската страна)
    dogbone_mid_x = (dogbone_len - dogbone_ball / 2) / 2;
    for (sx = [-1, 1])
        translate([sx * 22 - dogbone_mid_x, -53, dogbone_z])
            single_dogbone_shaft_printable();
}


// ============================================================================
// ПЛОЧА 5: ЗАДЕН МОСТ (21 бр., 100% БЕЗ ПОДПОРИ)
// Габарит на подредбата: ~203.4 x 165.7 mm (Z = 0..36.0 mm) — изцяло в 240x240 mm
// ============================================================================

module plate_5_rear_axle() {
    // Ред 1 (горе, Y = +62): 3-делна задна стойка (централна плоча Z=0..4.0 + 2 задни крила Z=0..12.5, ~149 x 52 mm)
    if (include_main_chassis)
        translate([0, 62, 0])
            rear_stand_3pc_print();

    // Ред 2 (Y = +12): Всички 8 задни лагерни стойки и полукапаци, легнали на плоската си страна (Z = 0)
    // 2x Полукапак / скоба за 2x MR128 (X локално [-9.0, -0.1] -> център -4.55, 8.9 x 28.4 mm)
    for (sx = [-1, 1])
        translate([sx * 7.5 - (-4.55), 12, 0])
            diff_bearing_cap_print();

    // 2x Задна голяма лагерна стойка 2x MR128 (X локално [0, 23.055] -> център +11.53, 23.1 x 28.4 mm)
    for (sx = [-1, 1])
        translate([sx * 29.5 - 11.53, 12, 0])
            rear_diff_bearing_block_print();

    // 2x Задна външна лагерна стойка 2x 6700 (X локално [-14.9, 10.5] -> център -2.20, 25.4 x 27.0 mm)
    for (sx = [-1, 1])
        translate([sx * 62.0 - (-2.20), 12, 0])
            rear_outer_bearing_block_print();

    // Ред 3 (Y = -27): 2x Барабани + 2x Задни главини + 2x Колела Z=14
    color("DimGray")
    for (sx = [-1, 1])
        translate([sx * 20, -27, 0])
            wheel_drum_symmetrical();

    for (sx = [-1, 1])
        translate([sx * 53, -27, 0])
            rear_wheel_hub();

    color("Orchid")
    for (sx = [-1, 1])
        translate([sx * 81, -27, fd_w])
        rotate([180, 0, 0])
            wheel_gear();

    // Ред 4 (долу, Y = -65): 2x Комбинирани задни държача MR128 + пружина + 2x Прави полуоски
    if (include_rear_spring_brackets)
        color("DarkCyan")
        for (sx = [-1, 1])
            translate([sx * 22.0 - 2.05, -65, 0])
                rear_spring_bearing_holder_print();

    for (sx = [-1, 1])
        translate([sx * 65 - rear_shaft_len / 2, -65, dogbone_z])
            rear_drive_shaft();
}


// ============================================================================
// ПЛОЧА 6: ГОРНА РАМА И ДЪРЖАЧИ ЗА ПРУЖИНИТЕ (14 бр., PRUSA MINI 180x180 mm, БЕЗ ПОДПОРИ)
// Габарит на подредбата: ~142.5 x 150.7 mm (Z = 0..25.0 mm) — изцяло по ос X в 180x180 mm
// ============================================================================

module plate_6_chassis_rails_and_spring_holders() {
    // Редове 1..4 (горе, Y = +72, +56, +40, +24): 4x Полугреди на горната рама по ос X (131.85 x 8.0 x 5.0 mm)
    for (cy = [72, 56, 40, 24])
        translate([0, cy, 0])
            chassis_side_rail_half_print();

    // Ред 5 (среда, Y = -4): 4x П-образни горни държачи за пружините (с главата надолу на Z = 0)
    for (cx = [-51, -17, 17, 51])
        translate([cx, -4, 0])
            upper_spring_tower_print();

    // Ред 6 (Y = -34): 2x Съединителни втулки по ос X (36.0 x 10.8 x 12.3 mm, за 2x M3x12)
    for (cx = [-26, 26])
        translate([cx, -34, 0])
            rail_joiner_sleeve_print();

    // Ред 7 (долу, Y = -62): 2x предни конзоли вляво + 2x комбинирани задни държача MR128/пружина вдясно
    if (include_lower_spring_brackets) {
        color("MediumSeaGreen")
        for (cx = [-58, -20])
            translate([cx - spring_brk_len / 2, -62, 0])
                spring_holding_bracket(is_rear = false);

        color("DarkCyan")
        for (cx = [20, 60])
            translate([cx - 2.05, -62, 0])
                rear_spring_bearing_holder_print();
    }
}


// ============================================================================
// ПОМОЩЕН МОДУЛ: КОНТУР НА ПРИНТ ПЛОЧАТА (САМО ЗА ПРЕГЛЕД, НЕ СЕ ЕКСПОРТИРА)
// ============================================================================

module print_bed_outline(size_x = 240, size_y = 240) {
    %color("DimGray", 0.35)
    translate([0, 0, -0.5])
        difference() {
            cube([size_x, size_y, 1.0], center = true);
            cube([size_x - 4, size_y - 4, 2.0], center = true);
        }

    %color("LightGray", 0.12)
    translate([0, 0, -0.6])
        cube([size_x, size_y, 0.2], center = true);
}
