// ============================================================================
// КУПЕ ЗА 3D ПЕЧАТ: VOLVO XC90 — НИСКО, ШИРОКО И ПРИБРАНО ЗА ГУМИ LEGO 56x26
// (МАЩАБ ~1:14.2, МОДУЛНО ПО РЕАЛНИ ФУГИ ЗА PRUSA MINI 180x180x180 mm)
//
// Характеристики:
//   - Ниска, пропорционална стойка на лек SUV (123.5 mm височина от земята):
//       праг Z = 24.0 mm (крие рамата Z=51..59), капак Z = 74..80 mm (+3.25 mm над MG90S),
//       поясна линия Z = 80.0 mm, таван Z = 112..117.0 mm.
//   - Закръглени калници ТОЧНО 5.0 mm над статичната гума LEGO 56x26:
//       връх на веждата Z = 54.50 mm (R_z = 33.0 mm около ос Z = 21.50; гума Z_max = 49.50),
//       широки кухи подкалници (X_вътрешно = ±97.5 mm, X_външно = ±100.0 mm, Z_таван = 66.0 mm):
//       при +4 mm ход и ±6° накланяне гумата влиза ВЪТРЕ в калника без никакво опиране!
//   - Удължена пропорционална предница (Y = -166.0 mm) и задница (Y = +170.0 mm, общо 336 mm):
//       плътни ъгли на броните около колесните арки, калници сляти плътно с капака и праговете.
//   - Модулно деление по реални фуги (линиите на капака/багажника X = ±66.0 mm) +
//     сваляем едноделен таван + 4 отделни врати на 4-сегментни панти (1.75 mm филамент)
//     с пружинна щракваща система за затваряне + 10 плоски стъкла.
// ============================================================================

use <Suspension and Chassis.scad>

$fn = 72;

/* [Избор на изглед / плоча за Prusa Mini 180x180] */
// 0 = Цяло сглобено купе Volvo XC90 (ниско + широко + анимация на вратите и полупрозрачно шаси)
// 1 = Разглобен изглед (Exploded View) на всички модули, калници, врати, таван и стъкла
// 2 = Плоча A: Преден модул (център с решетка/фарове + L/R широки калници, 152 x 133 x 102 mm)
// 3 = Плоча B: Средни страници (L и R страници с прагове + A/B/C колонки + панти, 102 x 129 x 91 mm)
// 4 = Плоча C: Заден модул (заден капак/броня + L/R широки калници и стопове, 152 x 156 x 105 mm)
// 5 = Плоча D: Сваляем таван + 2 релси + перка-антена (174 x 174 x 7.3 mm)
// 6 = Плоча E: 4 врати с панти и щракващи ключалки (149 x 91 x 86 mm)
// 7 = Плоча F: 10 плоски стъкла 1.0 mm (174 x 175 x 1 mm)
// 8 = Плоча G: Бърз тест за пантичка и ключалка (54 x 34 x 42 mm)
body_view = 0;

/* [Отваряне на вратите и визуални настройки] */
door_fl_deg        = 0;     // [0 : 1 : 75] Предна лява врата [deg]
door_fr_deg        = 0;     // [0 : 1 : 75] Предна дясна врата [deg]
door_rl_deg        = 0;     // [0 : 1 : 75] Задна лява врата [deg]
door_rr_deg        = 0;     // [0 : 1 : 75] Задна дясна врата [deg]
show_windows       = true;  // Показва 10-те стъкла (вкл. 2-секционния панорамен люк)
show_roof          = true;  // Показва тавана, релсите и перката-антена
show_chassis_ghost = true;  // Показва полупрозрачно шаси, гуми LEGO 56x26 и серво в body_view = 0

/* [Основни размери на купето XC90 (вътрешни световни координати, ос Z=21.50)] */
xc90_wb            = 210.0; // Междуосие: преден мост Y = -105, заден мост Y = +105
xc90_wheel_z       = 21.50; // Базова ос на колелата (гума LEGO 56x26: R=28 -> дол. -6.5, горен 49.5)
xc90_y_front       = -166.0; // Преден край на бронята (плътен ъгъл пред предната арка, покрива MG90S/греда)
xc90_y_rear        =  170.0; // Заден край на бронята (плътен ъгъл зад задната арка)
xc90_seam_f        = -64.0;  // Снадка преден/среден модул (основа на A-колонка)
xc90_seam_r        =  65.0;  // Снадка среден/заден модул (след C-колонка)
xc90_split_x       =  66.0;  // Надлъжна реална фуга (линия капак/калник и калник/заден капак)

xc90_sill_z        =  24.0;  // Долен ръб на праговете (ниско прибрано купе, крие рамата напълно!)
xc90_bumper_z      =  28.0;  // Долен ръб на предната и задната броня
xc90_mid_z         =  38.0;  // Височина на пълна ширина на калниците и вратите
xc90_belt_z        =  80.0;  // Поясна линия (долна граница на стъклата)
xc90_pillar_top_z  = 112.0;  // Горен сряз на A/B/C/D колонките (под сваляемия таван)
xc90_roof_z0       = 114.5;  // Таван отдолу / рамка на прозорците
xc90_roof_z1       = 117.0;  // Външен връх на тавана (123.5 mm от земята при гуми 56x26)

xc90_hw_sill       =  92.0;  // Полуширина на долния праг (Z = 24)
xc90_hw_mid        =  97.0;  // Полуширина на вратите/страните (Z = 38..78)
xc90_hw_belt       =  96.5;  // Полуширина на поясната линия (Z = 80)
xc90_hw_roof       =  80.0;  // Полуширина на тавана при Z = 114.5 (наклон ~25.6° -> 0 подпори!)
xc90_hw_fender     = 100.0;  // Широко купе около калниците (200.0 mm ширина)
xc90_well_x_in     =  97.5;  // Вътрешна кухина на подкалника -> гумите (maxX=95.07) влизат ВЪТРЕ!
xc90_well_z_top    =  66.0;  // Вътрешен таван на подкалника (+4.3 mm над гума при +4 mm ход и ±6° крен)
xc90_wall          =   2.4;  // Номинална дебелина на черупката

/* [Закръглени калници (5.0 mm над статичната гума 56x26)] */
xc90_arch_rz       =  33.0;  // Z_връх = 21.5 + 33.0 = 54.50 mm (точно +5.0 mm над гума 49.50 mm!)
xc90_arch_ry_f     =  40.0;  // Преден закръглен отвор (±40.0 x 33.0 mm -> чисто при ±25° завиване, 1.0 mm пред Y=-64!)
xc90_arch_ry_r     =  35.0;  // Заден закръглен отвор (±35.0 x 33.0 mm)

/* [Врати, панти и пружинна щракваща ключалка] */
xc90_fd_y0         = -62.0;  // Преден край на предната врата
xc90_fd_y1         =  -0.7;  // Заден край на предната врата (0.7 mm фуга до B-колонка Y=0.0)
xc90_rd_y0         =   8.0;  // Преден край на задната врата
xc90_rd_y1         =  59.3;  // Заден край на задната врата (0.7 mm фуга до C-колонка Y=60.0)
xc90_door_z0       =  26.5;  // Долен ръб на вратите (над прага Z = 24..26)
xc90_door_t        =   2.4;  // Дебелина на кората на вратата

xc90_hinge_x       =  95.8;  // Ос на пантите (зад предния ръб -> отваря 0..75° без задиране)
xc90_hinge_dy      =   2.0;
xc90_hinge_od      =   5.2;
xc90_hinge_bore_p  =  2.15;  // Отвор в колонката за ос от 1.75 mm филамент
xc90_hinge_bore_d  =  2.10;  // Отвор във вратата за ос от 1.75 mm филамент
xc90_hinge_zs_p    = [34.0, 62.0]; // Долни уши на колонката (h = 5.0 mm)
xc90_hinge_zs_d    = [39.3, 67.3]; // Уши на вратата (0.3 mm аксиална хлабина над колонката)
xc90_hinge_h       =   5.0;

xc90_rail_x        = chassis_param("rail_x");  // 51.65 mm
xc90_rail_z0       = chassis_param("rail_z0"); // 51.00 mm

// Достъп до размерите от Car Assembled Model.scad
function xc90_param(key) =
    let (t = [
        ["y_front",      xc90_y_front],
        ["y_rear",       xc90_y_rear],
        ["half_w",       xc90_hw_fender],
        ["roof_z1",      xc90_roof_z1],
        ["sill_z",       xc90_sill_z],
        ["belt_z",       xc90_belt_z],
        ["pillar_top_z", xc90_pillar_top_z]
    ], i = search([key], t)[0])
    assert(is_num(i), str("xc90_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ И ПЛОЧИТЕ ЗА ПЕЧАТ
// ============================================================================
if (body_view == 0) {
    xc90_full_body(
        door_fl      = door_fl_deg,
        door_fr      = door_fr_deg,
        door_rl      = door_rl_deg,
        door_rr      = door_rr_deg,
        show_windows = show_windows,
        show_roof    = show_roof,
        exploded     = false
    );
    if (show_chassis_ghost)
        xc90_chassis_ghost();
}
else if (body_view == 1) {
    xc90_full_body(
        door_fl      = door_fl_deg,
        door_fr      = door_fr_deg,
        door_rl      = door_rl_deg,
        door_rr      = door_rr_deg,
        show_windows = show_windows,
        show_roof    = show_roof,
        exploded     = true
    );
}
else if (body_view == 2) xc90_front_print_plate();
else if (body_view == 3) xc90_center_print_plate();
else if (body_view == 4) xc90_rear_print_plate();
else if (body_view == 5) xc90_roof_print_plate();
else if (body_view == 6) xc90_doors_print_plate();
else if (body_view == 7) xc90_windows_print_plate();
else if (body_view == 8) xc90_hinge_latch_test_print();


// ============================================================================
// ОБЩИ ПОМОЩНИЦИ (ЗАКРЪГЛЕНИ КАЛНИЦИ, КУХИ ПОДКАЛНИЦИ, СНАДКИ, ПАНТИ, КЛЮЧАЛКИ)
// ============================================================================

// Плавен закръглен отвор на веждата: R_z = 33.0 mm (Z_връх = 54.50 = +5.0 mm над гумата!)
module _xc90_round_arch_cutter(y_ax, ry, rz = xc90_arch_rz, x0 = 60.0, xw = 48.0, steps = 48) {
    pts = concat(
        [[-10.0, -ry - 1.5]],
        [for (i = [0 : steps])
            let (a = 180 * (1 - i / steps))
            [-(xc90_wheel_z + rz * sin(a)), ry * cos(a)]
        ],
        [[-10.0, ry + 1.5]]
    );
    translate([x0, y_ax, 0])
    rotate([0, 90, 0])
        linear_extrude(height = xw)
            polygon(pts);
}

// Вътрешна кухина на подкалника (до X = 97.5 mm и Z = 66.0 mm -> гумата влиза ВЪТРЕ при крен/неравности!)
module _xc90_wheel_well_cavity(y_ax, ry, x_in = 64.5, x_out = xc90_well_x_in, z_top = xc90_well_z_top, steps = 40) {
    rz_well = z_top - xc90_wheel_z; // 44.5 mm
    pts = concat(
        [[-10.0, -ry - 1.5]],
        [for (i = [0 : steps])
            let (a = 180 * (1 - i / steps))
            [-(xc90_wheel_z + rz_well * sin(a)), ry * cos(a)]
        ],
        [[-10.0, ry + 1.5]]
    );
    translate([x_in, y_ax, 0])
    rotate([0, 90, 0])
        linear_extrude(height = x_out - x_in)
            polygon(pts);
}

// Нежна заоблена XC90 вежда около отвора (сече се с изместената навън форма на калника -> 0.00 mm луфт!)
module _xc90_arch_lip_raw(y_ax, ry, rz = xc90_arch_rz, steps = 48) {
    outer_pts = [for (i = [0 : steps]) let (a = 180 * (1 - i / steps)) [-(xc90_wheel_z + (rz + 3.2) * sin(a)), (ry + 3.2) * cos(a)]];
    inner_pts = [for (i = [steps : -1 : 0]) let (a = 180 * (1 - i / steps)) [-(xc90_wheel_z + rz * sin(a)), ry * cos(a)]];
    difference() {
        translate([90.0, y_ax, 0])
        rotate([0, 90, 0])
            linear_extrude(height = 15.0)
                polygon(concat(outer_pts, inner_pts));
        translate([88.0, y_ax - ry - 6.0, -5.0])
            cube([20.0, 2 * (ry + 6.0), xc90_sill_z + 5.0]);
    }
}

module _xc90_hinge_barrel(hx, hy, z0, h, od, bore_d, anchor_x, anchor_y) {
    difference() {
        hull() {
            translate([hx, hy, z0])
                cylinder(d = od, h = h, $fn = 32);
            translate([anchor_x, anchor_y, z0])
                cylinder(d = 2.6, h = h, $fn = 16);
        }
        translate([hx, hy, z0 - 0.3])
            cylinder(d = bore_d, h = h + 0.6, $fn = 24);
        translate([hx, hy, z0 - 0.05])
            cylinder(d1 = bore_d + 0.6, d2 = bore_d, h = 0.45, $fn = 24);
        translate([hx, hy, z0 + h - 0.40])
            cylinder(d1 = bore_d, d2 = bore_d + 0.6, h = 0.45, $fn = 24);
    }
}

// Захващащ зъб на колонката (B или C) + положителен вътрешен ограничител за затваряне на вратата
module _xc90_pillar_latch_strike(sx, y_jamb, z0 = 50.0, h = 10.0) {
    mirror([sx < 0 ? 1 : 0, 0, 0])
    union() {
        // 1. Положителен вътрешен ограничител (спира вътрешната повърхност на вратата X=94.6 точно при 0°)
        translate([92.5, y_jamb - 2.2, z0 - 4.0])
            cube([2.0, 2.5, h + 8.0]);

        // 2. V-образен захващащ зъб (X = 89.6..92.2, връх напред към вратата при y_jamb - 4.3)
        translate([0, 0, z0])
            linear_extrude(height = h)
                polygon([
                    [92.2, y_jamb + 0.2],
                    [89.6, y_jamb + 0.2],
                    [89.6, y_jamb - 2.3],
                    [90.9, y_jamb - 4.3],
                    [92.2, y_jamb - 2.3]
                ]);
    }
}

// Вградено хоризонтално езиче-ключалка на задния ръб на вратата (щраква зад V-зъба при затваряне)
module _xc90_door_latch_spring(y_door_back, z0 = 51.0, h = 8.0) {
    translate([0, 0, z0])
        linear_extrude(height = h)
            union() {
                translate([93.8, y_door_back - 7.5])
                    square([1.4, 3.6]);
                translate([86.2, y_door_back - 5.35])
                    square([8.2, 1.25]);
                polygon([
                    [86.2, y_door_back - 4.15],
                    [89.2, y_door_back - 4.15],
                    [87.7, y_door_back - 2.9]
                ]);
            }
}

// Фланец за завинтване към съществуващите отвори в гредите на рамата (Y = ±56, ±78, Z = 55.0 mm)
module _xc90_rail_mount_tab(y_pos, z_top = 64.0, x_outer = 66.0) {
    x_rib_in = xc90_rail_x + 2.6; // 54.25 mm (опира плътно отвън на гредата X = 54.15)
    z_rail_mid = xc90_rail_z0 + 4.0; // 55.00 mm
    difference() {
        union() {
            translate([x_rib_in, y_pos - 6.0, z_top - 2.5])
                cube([x_outer - x_rib_in, 12.0, 2.5]);
            translate([x_rib_in, y_pos - 5.5, 50.5])
                cube([3.2, 11.0, z_top - 50.5]);
        }
        translate([x_rib_in - 0.5, y_pos, z_rail_mid])
        rotate([0, 90, 0])
            cylinder(d = 3.2, h = 5.0, $fn = 24);
    }
}

function _xc90_sym_poly(r_pts) =
    concat([for (p = r_pts) [-p[0], p[1]]], [for (i = [len(r_pts) - 1 : -1 : 0]) r_pts[i]]);

// Снадка по X = ±66.0 между централната предна/задна част и калника (bevel_dir = ±1 добавя 45° клин за 0 подпори!)
module _xc90_xsplit_flange(y_list, is_outer_fender = false, z0 = 67.0, h = 8.0, bevel_dir = 0) {
    hole_d = is_outer_fender ? 3.4 : 2.65;
    x0 = is_outer_fender ? xc90_split_x : xc90_split_x - 3.2;
    for (yp = y_list)
        difference() {
            union() {
                translate([x0, yp - 5.5, z0])
                    cube([3.2, 11.0, h]);
                if (bevel_dir != 0)
                    hull() {
                        translate([x0, bevel_dir > 0 ? yp + 5.4 : yp - 5.6, z0])
                            cube([3.2, 0.2, h]);
                        translate([is_outer_fender ? xc90_split_x : xc90_split_x - 0.4, yp + bevel_dir * 8.7, z0])
                            cube([0.4, 0.2, h]);
                    }
            }
            translate([x0 - 0.5, yp, z0 + h / 2])
            rotate([0, 90, 0])
                cylinder(d = hole_d, h = 4.2, $fn = 20);
        }
}

// Отвори ф2.15 mm за щифтове от 1.75 mm филамент по фугата X = ±66.0
module _xc90_xsplit_pin_holes(pts, is_outer_fender = false, depth = 4.0) {
    x_start = is_outer_fender ? xc90_split_x - 0.3 : xc90_split_x - depth;
    for (pt = pts)
        translate([x_start, pt[0], pt[1]])
        rotate([0, 90, 0])
            cylinder(d = 2.15, h = depth + 0.3, $fn = 18);
}


// ============================================================================
// МОДУЛ 1: ПРЕДЕН МОДУЛ ПО РЕАЛНИ ФУГИ (ЦЕНТЪР + 2 ШИРОКИ КАЛНИКА, Y = -166..-64)
// Една единна външна черупка -> 0.00 mm стъпка по X = ±66 и по прага Y = -64!
// ============================================================================
module _xc90_front_full_solid(inset = 0) {
    y_seam = xc90_seam_f;
    yf     = xc90_y_front + inset;
    hull() {
        // Срез 0: праг при Y = -64 съвпада точно с xc90_center_side (Z = 24.0, X = 92.0)!
        translate([0, 0, xc90_sill_z + inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_sill - inset, y_seam],
                    [xc90_hw_sill - inset, y_seam - 2.0]
                ]));
        // Срез 1: долен ръб на предната броня (Z = 28.0) -> плавен подход към прага
        translate([0, 0, xc90_bumper_z + inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [94.2 - inset, y_seam],
                    [99.8 - inset, -66.5],
                    [99.8 - inset, -149.0],
                    [90.0 - inset, -157.5],
                    [74.0 - inset, -163.5],
                    [52.0 - inset, yf + 0.5]
                ]));
        // Срез 2: долна линия на пълна ширина на калниците (Z = 34.0)
        translate([0, 0, 34.0])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_mid - inset, y_seam],
                    [xc90_hw_fender - inset, -66.5],
                    [xc90_hw_fender - inset, -149.0],
                    [92.0 - inset, -158.0],
                    [76.0 - inset, -164.0],
                    [54.0 - inset, yf]
                ]));
        // Срез 3: горна линия на пълна ширина над подкалника (Z = 66.0 -> X = 100.0 по цялата арка!)
        translate([0, 0, xc90_well_z_top])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_mid - inset, y_seam],
                    [xc90_hw_fender - inset, -66.5],
                    [xc90_hw_fender - inset, -149.0],
                    [92.0 - inset, -158.0],
                    [76.0 - inset, -164.0],
                    [54.0 - inset, yf]
                ]));
        // Срез 4: линия на предния капак (Z = 75.0 -> +2.35 mm над серво MG90S!)
        translate([0, 0, 75.0 - inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_mid - inset, y_seam],
                    [99.5 - inset, -66.5],
                    [99.5 - inset, -148.0],
                    [90.0 - inset, -156.5],
                    [74.0 - inset, -162.5],
                    [52.0 - inset, yf + 1.5]
                ]));
        // Срез 5: основа на челното стъкло (Z = 80.0, X = 96.5 съвпада точно с A-колонката!)
        translate([0, 0, xc90_belt_z - inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_belt - inset, y_seam],
                    [xc90_hw_belt - inset, y_seam - 1.0]
                ]));
    }
}

module xc90_front_center() {
    union() {
        difference() {
            union() {
                color("SteelBlue")
                intersection() {
                    _xc90_front_full_solid(inset = 0);
                    translate([-xc90_split_x, xc90_y_front - 5.0, xc90_sill_z - 1.0])
                        cube([2 * xc90_split_x, xc90_seam_f - xc90_y_front + 6.0, xc90_belt_z - xc90_sill_z + 5.0]);
                }

                // Релефни гънки по предния капак (power dome)
                color("SteelBlue")
                    for (sx = [-1, 1])
                        hull() {
                            translate([sx * 26.0, xc90_y_front + 5.0, 75.3]) sphere(r = 1.4, $fn = 16);
                            translate([sx * 32.0, xc90_seam_f - 4.0, 80.3]) sphere(r = 1.4, $fn = 16);
                        }
            }

            // Вътрешна кухина (запазва >=2.4 mm челна стена и плътни 2.4 mm страници по X = ±66!)
            difference() {
                intersection() {
                    translate([0, 2.4, -3.5])
                        _xc90_front_full_solid(inset = xc90_wall);
                    translate([-(xc90_split_x - xc90_wall), xc90_y_front + 3.0, xc90_sill_z - 5.0])
                        cube([2 * (xc90_split_x - xc90_wall), xc90_seam_f - xc90_y_front, xc90_belt_z]);
                }
                translate([-70.0, xc90_y_front - 2.0, 22.0])
                    cube([140.0, 6.2, 60.0]);
            }

            // Отвор отзад при Y = -64
            translate([-(xc90_split_x - 3.2), xc90_seam_f - 4.0, xc90_sill_z - 1.0])
                cube([2 * (xc90_split_x - 3.2), 10.0, 52.0]);

            // Страничен отвор към подкалника (САМО в зоната на гумата Y=-145.5..-67, Z<66!)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([xc90_split_x - 3.5, -145.5, 20.0])
                        cube([4.5, 78.5, xc90_well_z_top - 20.0]);

            // Отвори ф2.15 за водещи щифтове по фугата X = ±66.0 (над калника и на предния ъгъл)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    _xc90_xsplit_pin_holes([[-110.0, 71.5], [-155.0, 58.0]], is_outer_fender = false);

            // Вдлъбната радиаторна решетка XC90 (X = ±27.5, Z = 46..67)
            translate([-27.5, xc90_y_front - 1.0, 46.0])
                cube([55.0, 3.8, 21.0]);

            // Вдлъбнати фарове (X = ±31.5..±57.5, Z = 58..67.5)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([31.5, xc90_y_front - 1.0, 58.0])
                        cube([26.0, 5.2, 9.5]);

            // Долен въздухозаборник в бронята (Z = 31..40)
            translate([-26.0, xc90_y_front - 1.0, 31.0])
                cube([52.0, 3.8, 9.0]);
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([31.0, xc90_y_front - 1.0, 32.0])
                        cube([18.0, 4.8, 10.0]);
        }

        // 13 хромирани ребра + диагонална емблема Volvo Iron Mark
        color("Silver")
        union() {
            for (z_bar = [46.0, 65.8])
                translate([-27.5, xc90_y_front + 1.2, z_bar])
                    cube([55.0, 1.3, 1.2]);
            for (i = [-6 : 6])
                translate([i * 4.2 - 0.55, xc90_y_front + 1.3, 46.6])
                    cube([1.1, 1.2, 19.8]);
            translate([0, xc90_y_front + 1.8, 56.5])
            rotate([0, 32, 0])
                cube([32.0, 1.1, 2.0], center = true);
            translate([0, xc90_y_front + 1.5, 56.5])
            rotate([90, 0, 0])
                cylinder(d = 8.4, h = 1.3, center = true, $fn = 24);
        }

        // Фарове "Чукът на Тор" (Thor's Hammer)
        color("WhiteSmoke")
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0])
            union() {
                translate([37.0, xc90_y_front + 1.8, 61.8])
                    cube([19.5, 1.4, 2.0]);
                translate([32.5, xc90_y_front + 1.8, 58.8])
                    cube([2.2, 1.4, 8.0]);
                translate([34.5, xc90_y_front + 1.8, 64.8])
                    cube([4.0, 1.4, 1.8]);
                translate([34.5, xc90_y_front + 1.8, 58.8])
                    cube([4.0, 1.4, 1.8]);
            }

        // Долна предна защитна лайсна (skid lip)
        color("Silver")
        translate([-25.0, xc90_y_front + 0.4, xc90_bumper_z + 0.2])
            cube([50.0, 2.4, 1.6]);

        // Снадки към левия и десния калник: 2x горе при капака + 1x долу на предния ъгъл (0 подпори!)
        color("SteelBlue")
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0]) {
                _xc90_xsplit_flange([-142.0, -76.0], is_outer_fender = false, z0 = 67.0, h = 7.0);
                _xc90_xsplit_flange([-154.0], is_outer_fender = false, z0 = 36.0, h = 11.0, bevel_dir = 1);
            }
    }
}

module xc90_front_fender(side = 1) {
    mirror([side < 0 ? 1 : 0, 0, 0])
    union() {
        difference() {
            union() {
                color("SteelBlue")
                intersection() {
                    _xc90_front_full_solid(inset = 0);
                    translate([xc90_split_x, xc90_y_front - 5.0, xc90_sill_z - 1.0])
                        cube([45.0, xc90_seam_f - xc90_y_front + 6.0, xc90_belt_z - xc90_sill_z + 5.0]);
                }

                // Вежда прилепена 100% плътно по формата на калника (+1.2 mm релеф)
                color("SlateGray")
                intersection() {
                    _xc90_arch_lip_raw(-105.0, ry = xc90_arch_ry_f);
                    translate([1.2, 0, 0])
                        _xc90_front_full_solid(inset = 0);
                }
            }

            // Вътрешна кухина (запазва 2.4 mm задна челна стена при Y=-64 и 2.4 mm стена по X=66 напред!)
            intersection() {
                translate([0, 2.4, -3.5])
                    _xc90_front_full_solid(inset = xc90_wall);
                translate([xc90_split_x + xc90_wall, xc90_y_front + 3.0, xc90_sill_z - 5.0])
                    cube([45.0, (xc90_seam_f - 2.4) - (xc90_y_front + 3.0), xc90_belt_z]);
            }

            // Голям кух подкалник (X_in = 97.5, Z_top = 66.0 -> гумата влиза ВЪТРЕ!)
            _xc90_wheel_well_cavity(-105.0, ry = xc90_arch_ry_f, x_in = xc90_split_x - 2.0);

            // Външен закръглен отвор (5.0 mm над гумата: Z_top = 54.50)
            _xc90_round_arch_cutter(-105.0, ry = xc90_arch_ry_f);

            // Отвор по X = 66 само в зоната на подкалника (Y = -145.5..-67, Z < 66)
            translate([xc90_split_x - 1.0, -145.5, 20.0])
                cube([4.5, 78.5, xc90_well_z_top - 20.0]);

            // Отвори ф2.15 mm за водещи щифтове към предния център (X=66) и средната страница (Y=-64)
            _xc90_xsplit_pin_holes([[-110.0, 71.5], [-155.0, 58.0]], is_outer_fender = true);
            for (pt = [[93.5, 75.5], [87.5, 28.0]])
                translate([pt[0], xc90_seam_f - 4.0, pt[1]])
                rotate([-90, 0, 0])
                    cylinder(d = 2.15, h = 4.3, $fn = 18);
        }

        // Фланци към предния център (X=66), снадка със средната страница (Y=-64) и ухо за рамата Y=-78
        color("SteelBlue") {
            _xc90_xsplit_flange([-142.0, -76.0], is_outer_fender = true, z0 = 67.0, h = 7.0);
            _xc90_xsplit_flange([-154.0], is_outer_fender = true, z0 = 36.0, h = 11.0, bevel_dir = 1);
            _xc90_rail_mount_tab(-78.0, z_top = 64.0, x_outer = xc90_split_x + 2.0);
            // Задна снадка при Y = -67.2..-64.0 (2x M3 винта на Z=38 и Z=60 -> легнала на масата на Плоча A!)
            difference() {
                translate([55.0, xc90_seam_f - 3.2, 32.0])
                    cube([xc90_split_x - 53.0, 3.2, 34.0]);
                for (zh = [38.0, 60.0])
                    translate([60.5, xc90_seam_f - 3.7, zh])
                    rotate([-90, 0, 0])
                        cylinder(d = 2.65, h = 4.2, $fn = 20);
            }
        }
    }
}

module xc90_front_section() {
    xc90_front_center();
    for (sx = [-1, 1])
        xc90_front_fender(side = sx);
}

// Плоча A: Преден център (легнал на Y=-64) + 2 широки калника на ЕДНА плоча Prusa Mini (152 x 133 x 102 mm)
module xc90_front_print_plate() {
    translate([0, -14.0, xc90_seam_f])
    rotate([-90, 0, 0])
        xc90_front_center();

    for (sx = [-1, 1])
        translate([sx * -25.0, -90.0, xc90_seam_f])
        rotate([-90, 0, 0])
            xc90_front_fender(side = sx);
}


// ============================================================================
// МОДУЛ 2: СРЕДНИ СТРАНИЦИ VOLVO XC90 (Y = -64 .. +65 mm, L и R отделно)
// Ниски прагове (Z=24), A/B/C колонки (Z=24..112), уши на пантите и щракващи зъби.
// Всяка страница е ~46 x 129 x 88 mm -> печати се изправена на Z=24 БЕЗ подпори!
// ============================================================================
module xc90_center_side(side = 1) {
    mirror([side < 0 ? 1 : 0, 0, 0])
    color("SteelBlue")
    difference() {
        union() {
            // А) Нисък външен праг по цялата дължина (Z = 24.0..26.5, X = 80..94)
            hull() {
                translate([80.0, xc90_seam_f, xc90_sill_z])
                    cube([xc90_hw_sill - 80.0, xc90_seam_r - xc90_seam_f, 1.0]);
                translate([80.0, xc90_seam_f, xc90_door_z0 - 0.3])
                    cube([94.2 - 80.0, xc90_seam_r - xc90_seam_f, 0.8]);
            }

            // Б) Предна и задна структурна стойка (Y=-64..-59 и Y=+60..+65, X=54.25..92, Z=24..64 -> легнали на масата!)
            for (yp = [xc90_seam_f, xc90_seam_r - 5.0])
                translate([54.25, yp, xc90_sill_z])
                    cube([92.0 - 54.25, 5.0, 40.0]);

            // Директен крепеж към отворите M3 на гредите при Y = ±56, Z = 55.0 (45° скосено отдолу -> 0 подпори!)
            for (y_t = [-56.0, 56.0]) {
                _xc90_rail_mount_tab(y_t, z_top = 64.0, x_outer = 62.0);
                // Клинче от Z=44..50.5 до стойката при Y=±60
                hull() {
                    translate([54.25, y_t > 0 ? 60.0 : -60.0, 44.0]) cube([6.0, 1.0, 20.0]);
                    translate([54.25, y_t - 5.5, 50.5]) cube([6.0, 11.0, 13.5]);
                }
            }

            // В) Основи на A, B и C колонките до поясната линия (Z = 24..80)
            // A-колонка (Y = -64..-62)
            hull() {
                translate([88.0, xc90_seam_f, xc90_sill_z]) cube([4.0, 2.2, 1.0]);
                translate([92.0, xc90_seam_f, xc90_mid_z])  cube([5.0, 2.2, 42.0]);
            }
            // B-колонка (Y = 0.0..8.0)
            hull() {
                translate([88.0, 0.0, xc90_sill_z]) cube([4.0, 8.0, 1.0]);
                translate([92.0, 0.0, xc90_mid_z])  cube([5.0, 8.0, 42.0]);
            }
            // C-колонка (Y = 60.0..65.0)
            hull() {
                translate([88.0, 60.0, xc90_sill_z]) cube([4.0, 5.0, 1.0]);
                translate([92.0, 60.0, xc90_mid_z])  cube([5.0, 5.0, 42.0]);
            }

            // Г) A-колонка над поясната линия (Z = 80..112, наклон ~25.6° навътре и назад -> 0 подпори!)
            hull() {
                translate([xc90_hw_belt - 5.0, xc90_seam_f, xc90_belt_z])
                    cube([5.0, 6.5, 1.0]);
                translate([xc90_hw_roof - 5.0, -30.0, xc90_pillar_top_z - 1.0])
                    cube([5.0, 6.5, 1.0]);
            }

            // Д) B-колонка над поясната линия (Y = +1.5..+7.8, прибрана за чист ход на вратите)
            hull() {
                translate([xc90_hw_belt - 5.0, 1.5, xc90_belt_z])
                    cube([4.0, 6.3, 1.0]);
                translate([xc90_hw_roof - 5.0, 1.5, xc90_pillar_top_z - 1.0])
                    cube([4.0, 6.3, 1.0]);
            }

            // Е) C-колонка над поясната линия (Y = 60.2..65.0 -> 61.8..65.0)
            hull() {
                translate([xc90_hw_belt - 5.0, 60.2, xc90_belt_z])
                    cube([4.2, 4.8, 1.0]);
                translate([xc90_hw_roof - 5.0, 61.8, xc90_pillar_top_z - 1.0])
                    cube([4.2, 3.2, 1.0]);
            }

            // Ж) Горни водещи щифтове ф3.0 x 3.2 mm за тавана
            translate([xc90_hw_roof - 2.5, -26.8, xc90_pillar_top_z - 0.2]) cylinder(d = 3.0, h = 3.2, $fn = 20);
            translate([xc90_hw_roof - 3.0,   4.5, xc90_pillar_top_z - 0.2]) cylinder(d = 3.0, h = 3.2, $fn = 20);
            translate([xc90_hw_roof - 2.8,  62.8, xc90_pillar_top_z - 0.2]) cylinder(d = 3.0, h = 3.2, $fn = 20);

            // З) Пантички на A-колонка и B-колонка (вертикални отвори ф2.15 mm)
            for (z_h = xc90_hinge_zs_p) {
                _xc90_hinge_barrel(
                    hx = xc90_hinge_x, hy = xc90_fd_y0 + xc90_hinge_dy,
                    z0 = z_h, h = xc90_hinge_h,
                    od = xc90_hinge_od, bore_d = xc90_hinge_bore_p,
                    anchor_x = 93.0, anchor_y = xc90_seam_f + 1.0
                );
                _xc90_hinge_barrel(
                    hx = xc90_hinge_x, hy = xc90_rd_y0 + xc90_hinge_dy,
                    z0 = z_h, h = xc90_hinge_h,
                    od = xc90_hinge_od, bore_d = xc90_hinge_bore_p,
                    anchor_x = 93.0, anchor_y = 6.0
                );
            }

            // И) Упори и V-зъби за щракващите врати на B- и C-колонка
            _xc90_pillar_latch_strike(1, y_jamb =  0.0);
            _xc90_pillar_latch_strike(1, y_jamb = 60.0);
        }

        // Кант 1.2 mm от вътрешната страна на A-колонката за челното стъкло
        hull() {
            translate([xc90_hw_belt - 5.2, xc90_seam_f + 3.0, xc90_belt_z - 0.5])
                cube([3.2, 4.0, 1.0]);
            translate([xc90_hw_roof - 5.2, -27.0, xc90_pillar_top_z + 0.5])
                cube([3.2, 4.0, 1.0]);
        }

        // Отвори M3 (ф3.4) през предната и задната стойка за болтове към калниците (Y = -64 и Y = +65)
        for (yp = [xc90_seam_f - 0.5, xc90_seam_r - 5.5], zh = [38.0, 60.0])
            translate([60.5, yp, zh])
            rotate([-90, 0, 0])
                cylinder(d = 3.4, h = 6.0, $fn = 20);

        // Отвори ф2.15 за водещи щифтове (1.75 mm филамент) при предната и задната снадка
        // Долен щифт на дебелата стойка (4.5 mm) + горен щифт над пантата (1.8 mm в A-колонка / 4.5 mm в C-колонка)
        translate([87.5, xc90_seam_f - 0.3, 28.0]) rotate([-90, 0, 0]) cylinder(d = 2.15, h = 4.8, $fn = 18);
        translate([93.5, xc90_seam_f - 0.3, 75.5]) rotate([-90, 0, 0]) cylinder(d = 2.15, h = 2.1, $fn = 18);
        translate([87.5, xc90_seam_r - 4.5, 28.0]) rotate([-90, 0, 0]) cylinder(d = 2.15, h = 4.8, $fn = 18);
        translate([93.5, xc90_seam_r - 4.5, 75.5]) rotate([-90, 0, 0]) cylinder(d = 2.15, h = 4.8, $fn = 18);
    }
}

module xc90_center_section() {
    for (sx = [-1, 1])
        xc90_center_side(side = sx);
}

// Плоча B: Двете средни страници една до друга (108 x 129 x 91 mm -> идеално на Prusa Mini!)
module xc90_center_print_plate() {
    translate([-28.0, 0, -xc90_sill_z])
    translate([-77.0, 0, 0])
        xc90_center_side(side = 1);
    translate([ 28.0, 0, -xc90_sill_z])
    translate([ 77.0, 0, 0])
        xc90_center_side(side = -1);
}


// ============================================================================
// МОДУЛ 3: ЗАДЕН МОДУЛ ПО РЕАЛНИ ФУГИ (ЗАДЕН КАПАК + 2 ШИРОКИ КАЛНИКА, Y = +65..+170)
// Една единна външна черупка -> 0.00 mm стъпка по X = ±66 и по прага Y = +65!
// ============================================================================
module _xc90_rear_full_solid(inset = 0) {
    y0 = xc90_seam_r;
    y1 = xc90_y_rear - inset;
    hull() {
        // Срез 0: праг при Y = +65 съвпада точно с xc90_center_side (Z = 24.0, X = 92.0)!
        translate([0, 0, xc90_sill_z + inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_sill - inset, y0],
                    [xc90_hw_sill - inset, y0 + 2.0]
                ]));
        // Срез 1: долен ръб на задната броня (Z = 28.0) -> плавен подход към прага
        translate([0, 0, xc90_bumper_z + inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [94.2 - inset, y0],
                    [99.8 - inset, 68.5],
                    [99.8 - inset, 146.0],
                    [91.0 - inset, 159.0],
                    [76.0 - inset, 167.0],
                    [54.0 - inset, y1]
                ]));
        // Срез 2: долна линия на пълна ширина на калниците (Z = 34.0)
        translate([0, 0, 34.0])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_mid - inset, y0],
                    [xc90_hw_fender - inset, 68.5],
                    [xc90_hw_fender - inset, 146.0],
                    [93.0 - inset, 159.0],
                    [78.0 - inset, 167.0],
                    [56.0 - inset, y1]
                ]));
        // Срез 3: горна линия на пълна ширина над подкалника (Z = 66.0 -> X = 100.0 по цялата арка!)
        translate([0, 0, xc90_well_z_top])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_mid - inset, y0],
                    [xc90_hw_fender - inset, 68.5],
                    [xc90_hw_fender - inset, 146.0],
                    [93.0 - inset, 159.0],
                    [78.0 - inset, 167.0],
                    [56.0 - inset, y1]
                ]));
        // Срез 4: поясна линия и праг на задния капак (Z = 80.0, X = 96.5 съвпада с C-колонката!)
        translate([0, 0, xc90_belt_z - inset])
            linear_extrude(height = 1.0)
                polygon(_xc90_sym_poly([
                    [xc90_hw_belt - inset, y0],
                    [98.5 - inset, 68.5],
                    [98.5 - inset, 145.0],
                    [90.0 - inset, 155.0],
                    [75.0 - inset, 161.0],
                    [54.0 - inset, 163.0 - inset]
                ]));
    }
}

module xc90_rear_center() {
    union() {
        difference() {
            color("SteelBlue")
            intersection() {
                _xc90_rear_full_solid(inset = 0);
                translate([-xc90_split_x, xc90_seam_r - 1.0, xc90_sill_z - 1.0])
                    cube([2 * xc90_split_x, xc90_y_rear - xc90_seam_r + 5.0, xc90_belt_z - xc90_sill_z + 5.0]);
            }

            // Вътрешна кухина (запазва >=2.4 mm задна стена и плътни 2.4 mm страници по X = ±66!)
            difference() {
                intersection() {
                    translate([0, -2.4, -3.5])
                        _xc90_rear_full_solid(inset = xc90_wall);
                    translate([-(xc90_split_x - xc90_wall), xc90_seam_r - 3.0, xc90_sill_z - 5.0])
                        cube([2 * (xc90_split_x - xc90_wall), xc90_y_rear - xc90_seam_r, xc90_belt_z]);
                }
                translate([-70.0, xc90_y_rear - 10.5, 22.0])
                    cube([140.0, 14.0, 60.0]);
            }

            // Отвор напред при Y = 65 и страничен прозорец към подкалника (Y=69..141, Z<66!)
            translate([-(xc90_split_x - 3.2), xc90_seam_r - 5.0, xc90_sill_z - 1.0])
                cube([2 * (xc90_split_x - 3.2), 10.0, 52.0]);
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([xc90_split_x - 3.5, 69.0, 20.0])
                        cube([4.5, 72.0, xc90_well_z_top - 20.0]);

            // Отвори ф2.15 за водещи щифтове по фугата X = ±66.0
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    _xc90_xsplit_pin_holes([[112.0, 71.5], [156.0, 58.0]], is_outer_fender = false);

            // Ниша за номер (Z = 52..66)
            translate([-23.0, xc90_y_rear - 3.6, 52.0])
                cube([46.0, 6.0, 14.0]);

            // Отвори за два ауспуха (Z = 31.5)
            for (sx = [-1, 1])
                translate([sx * 40.0, xc90_y_rear - 2.5, 31.5])
                    cube([14.0, 7.0, 5.0], center = true);
        }

        // Дифузьор + хромирани ауспуси
        color("Silver") {
            translate([-28.0, xc90_y_rear - 3.0, xc90_bumper_z + 0.2])
                cube([56.0, 3.2, 1.6]);
            for (sx = [-1, 1])
                translate([sx * 40.0, xc90_y_rear - 1.8, 31.5])
                    cube([13.0, 3.2, 4.2], center = true);
        }

        // Фланци към задните калници: 2x горе + 1x долу на задния ъгъл (0 подпори!)
        color("SteelBlue")
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0]) {
                _xc90_xsplit_flange([76.0, 148.0], is_outer_fender = false, z0 = 67.0, h = 7.5);
                _xc90_xsplit_flange([155.0], is_outer_fender = false, z0 = 36.0, h = 11.0, bevel_dir = -1);
            }
    }
}

module xc90_rear_fender(side = 1) {
    mirror([side < 0 ? 1 : 0, 0, 0])
    union() {
        difference() {
            union() {
                color("SteelBlue")
                intersection() {
                    _xc90_rear_full_solid(inset = 0);
                    translate([xc90_split_x, xc90_seam_r - 1.0, xc90_sill_z - 1.0])
                        cube([45.0, xc90_y_rear - xc90_seam_r + 5.0, xc90_belt_z - xc90_sill_z + 5.0]);
                }

                // Вежда прилепена 100% плътно по формата на задния калник (+1.2 mm релеф)
                color("SlateGray")
                intersection() {
                    _xc90_arch_lip_raw(105.0, ry = xc90_arch_ry_r);
                    translate([1.2, 0, 0])
                        _xc90_rear_full_solid(inset = 0);
                }

                // D-колонка + горна надлъжна греда + повдигнат XC90 перваз (0 подпори на Плоча C!)
                color("SteelBlue")
                union() {
                    // C-колонка задна част (Y = 65.0..70.5)
                    hull() {
                        translate([xc90_hw_belt - 4.5, xc90_seam_r, xc90_belt_z]) cube([4.5, 5.5, 1.0]);
                        translate([xc90_hw_roof - 4.5, xc90_seam_r, xc90_pillar_top_z - 1.0]) cube([4.5, 5.5, 1.0]);
                    }
                    // Горна надлъжна греда над малкото стъкло (свързва C- и D-колонка от Z_print=0!)
                    translate([xc90_hw_roof - 4.5, xc90_seam_r, xc90_pillar_top_z - 3.5])
                        cube([4.5, 144.0 - xc90_seam_r, 3.5]);
                    // Характерният повдигнат XC90 перваз на задното странично стъкло (Y = 110..140)
                    hull() {
                        translate([xc90_hw_belt - 5.0, 110.0, xc90_belt_z]) cube([5.0, 30.0, 1.0]);
                        translate([87.0, 136.0, 93.0]) cube([4.5, 22.0, 1.0]);
                    }
                    // Монолитна D-колонка (наклон <= 43° -> расте директно от пояса и горната греда без подпори!)
                    hull() {
                        translate([xc90_split_x, 140.0, xc90_belt_z]) cube([29.0, 21.0, 1.0]);
                        translate([xc90_split_x, 140.0, 93.0]) cube([25.5, 21.0, 1.0]);
                        translate([xc90_split_x, 120.0, xc90_pillar_top_z - 1.0]) cube([xc90_hw_roof - xc90_split_x, 24.0, 1.0]);
                    }
                }

                // Водещи щифтове ф3.0 mm за тавана (Y = 67.8 и Y = 134.0)
                color("SteelBlue") {
                    translate([xc90_hw_roof - 2.3, xc90_seam_r + 2.8, xc90_pillar_top_z - 0.2])
                        cylinder(d = 3.0, h = 3.2, $fn = 20);
                    translate([71.5, 134.0, xc90_pillar_top_z - 0.2])
                        cylinder(d = 3.0, h = 3.2, $fn = 20);
                }
            }

            // Вътрешна кухина (запазва 2.4 mm предна стена при Y=+65 и 2.4 mm стена по X=66 назад!)
            intersection() {
                translate([0, -2.4, -3.5])
                    _xc90_rear_full_solid(inset = xc90_wall);
                translate([xc90_split_x + xc90_wall, xc90_seam_r + 2.4, xc90_sill_z - 5.0])
                    cube([45.0, (xc90_y_rear - 3.0) - (xc90_seam_r + 2.4), xc90_belt_z]);
            }

            _xc90_wheel_well_cavity(105.0, ry = xc90_arch_ry_r, x_in = xc90_split_x - 2.0);
            _xc90_round_arch_cutter(105.0, ry = xc90_arch_ry_r);

            // Отвор по X = 66 само в зоната на подкалника (Y = 69..141, Z < 66)
            translate([xc90_split_x - 1.0, 69.0, 20.0])
                cube([4.5, 72.0, xc90_well_z_top - 20.0]);

            // Отвори ф2.15 mm за водещи щифтове към задния център (X=66) и средната страница (Y=+65)
            _xc90_xsplit_pin_holes([[112.0, 71.5], [156.0, 58.0]], is_outer_fender = true);
            for (pt = [[93.5, 75.5], [87.5, 28.0]])
                translate([pt[0], xc90_seam_r - 0.3, pt[1]])
                rotate([-90, 0, 0])
                    cylinder(d = 2.15, h = 4.3, $fn = 18);

            // Вътрешен 1.2 mm праг за задното странично стъкло (Y = 70.5..123)
            hull() {
                translate([xc90_hw_belt - 5.2, xc90_seam_r + 4.5, xc90_belt_z - 0.5])
                    cube([3.2, 54.0, 1.0]);
                translate([xc90_hw_roof - 5.2, xc90_seam_r + 4.5, xc90_pillar_top_z + 0.5])
                    cube([3.2, 48.0, 1.0]);
            }
        }

        // Високи вертикални L-стопове Volvo XC90 (от Z=52 до Z=110.5 плътно по задния ръб!)
        color("Crimson")
        union() {
            hull() {
                translate([66.5, 165.5, 52.0]) cube([12.0, 3.0, 13.0]);
                translate([67.0, 163.5, 64.0]) cube([9.5, 3.0, 2.0]);
            }
            hull() {
                translate([67.0, 161.0, 64.0]) cube([9.0, 3.0, 2.0]);
                translate([67.0, 158.0, 80.0]) cube([8.0, 3.0, 2.0]);
                translate([68.0, 141.0, xc90_pillar_top_z - 1.5]) cube([7.0, 3.0, 1.5]);
            }
        }

        // Фланци към задния център (X=66), снадка със средната страница (Y=+65) и ухо за рамата Y=+78
        color("SteelBlue") {
            _xc90_xsplit_flange([76.0, 148.0], is_outer_fender = true, z0 = 67.0, h = 7.5);
            _xc90_xsplit_flange([155.0], is_outer_fender = true, z0 = 36.0, h = 11.0, bevel_dir = -1);
            _xc90_rail_mount_tab(78.0, z_top = 64.0, x_outer = xc90_split_x + 2.0);
            // Предна снадка при Y = 65.0..68.2 (2x M3 винта на Z=38 и Z=60 -> легнала на масата на Плоча C!)
            difference() {
                translate([55.0, xc90_seam_r, 32.0])
                    cube([xc90_split_x - 53.0, 3.2, 34.0]);
                for (zh = [38.0, 60.0])
                    translate([60.5, xc90_seam_r - 0.5, zh])
                    rotate([-90, 0, 0])
                        cylinder(d = 2.65, h = 4.2, $fn = 20);
            }
        }
    }
}

module xc90_rear_section() {
    xc90_rear_center();
    for (sx = [-1, 1])
        xc90_rear_fender(side = sx);
}

// Плоча C: Заден център + 2 широки задни калника на ЕДНА плоча Prusa Mini (152 x 156 x 105 mm)
module xc90_rear_print_plate() {
    translate([0, 104.0, -xc90_seam_r])
    rotate([90, 0, 0])
        xc90_rear_center();

    for (sx = [-1, 1])
        translate([sx * -25.0, 39.0, -xc90_seam_r])
        rotate([90, 0, 0])
            xc90_rear_fender(side = sx);
}


// ============================================================================
// МОДУЛ 4: СВАЛЯЕМ ЕДНОДЕЛЕН ТАВАН + РЕЛСИ + АНТЕНКА (160 x 174 mm, 0 ПОДПОРИ)
// ============================================================================
module xc90_roof() {
    y_r0 = -30.0;
    y_r1 = 144.0; // Дължина 174.0 mm, ширина 160.0 mm (едноделен на Prusa Mini!)
    difference() {
        union() {
            color("SteelBlue")
            hull() {
                translate([-(xc90_hw_roof - 2.0), y_r0 + 2.0, xc90_pillar_top_z])
                    cube([2 * (xc90_hw_roof - 2.0), y_r1 - y_r0 - 6.0, 2.5]);
                translate([-(xc90_hw_roof - 4.0), y_r0, xc90_roof_z0])
                    cube([2 * (xc90_hw_roof - 4.0), y_r1 - y_r0, 1.5]);
                translate([-(xc90_hw_roof - 6.5), y_r0 + 3.0, xc90_roof_z1 - 0.8])
                    cube([2 * (xc90_hw_roof - 6.5), y_r1 - y_r0 - 6.0, 0.8]);
            }
            color("SlateGray")
            hull() {
                translate([-64.0, 136.0, 114.5]) cube([128.0, 8.0, 2.5]);
                translate([-60.0, 141.0, 115.6]) cube([120.0, 3.0, 1.4]);
            }
        }

        // Двусекционен панорамен люк (2x панели 92 x 41 mm със средна греда Y=33..43)
        for (yp = [[-8.0, 33.0], [43.0, 84.0]]) {
            translate([-44.5, yp[0] + 1.0, xc90_pillar_top_z - 1.0])
                cube([89.0, (yp[1] - yp[0]) - 2.0, 10.0]);
            translate([-46.2, yp[0], xc90_pillar_top_z - 0.5])
                cube([92.4, yp[1] - yp[0], 2.0]);
        }

        for (yp = [[-22.0, -10.0], [86.0, 124.0]])
            translate([-(xc90_hw_roof - 10.0), yp[0], xc90_pillar_top_z - 0.5])
                cube([2 * (xc90_hw_roof - 10.0), yp[1] - yp[0], 2.6]);

        // 10 гнезда ф3.3 mm съвпадащи точно с 10-те щифта на колонките
        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0]) {
                translate([xc90_hw_roof - 2.5, -26.8, xc90_pillar_top_z - 0.2]) cylinder(d = 3.3, h = 3.8, $fn = 20);
                translate([xc90_hw_roof - 3.0,   4.5, xc90_pillar_top_z - 0.2]) cylinder(d = 3.3, h = 3.8, $fn = 20);
                translate([xc90_hw_roof - 2.8,  62.8, xc90_pillar_top_z - 0.2]) cylinder(d = 3.3, h = 3.8, $fn = 20);
                translate([xc90_hw_roof - 2.3,  67.8, xc90_pillar_top_z - 0.2]) cylinder(d = 3.3, h = 3.8, $fn = 20);
                translate([71.5,               134.0, xc90_pillar_top_z - 0.2]) cylinder(d = 3.3, h = 3.8, $fn = 20);
            }

        for (sx = [-1, 1], ry = [-8.0, 52.0, 112.0])
            translate([sx * 65.0, ry, xc90_roof_z1 - 2.2])
                cylinder(d = 2.2, h = 3.0, $fn = 16);
        for (ay = [120.0, 127.0])
            translate([0, ay, xc90_roof_z1 - 2.2])
                cylinder(d = 2.2, h = 3.0, $fn = 16);
    }
}

module xc90_shark_fin() {
    color("SlateGray")
    translate([0, 0, xc90_roof_z1])
    union() {
        hull() {
            translate([0, 117.0, 0.0]) cylinder(d = 5.6, h = 0.6, $fn = 20);
            translate([0, 128.0, 0.0]) cylinder(d = 6.8, h = 0.6, $fn = 20);
            translate([0, 128.5, 5.5]) sphere(r = 1.3, $fn = 16);
        }
        for (ay = [120.0, 127.0])
            translate([0, ay, -1.8])
                cylinder(d = 1.95, h = 2.0, $fn = 16);
    }
}

module xc90_roof_rail(sx = 1) {
    color("Silver")
    translate([sx * 65.0, 0, xc90_roof_z1 - 0.2])
    union() {
        hull() {
            translate([0, -14.0, 0.2]) sphere(r = 1.6, $fn = 16);
            translate([0, -10.0, 3.2]) sphere(r = 1.5, $fn = 16);
            translate([0, 114.0, 3.2]) sphere(r = 1.5, $fn = 16);
            translate([0, 118.0, 0.2]) sphere(r = 1.6, $fn = 16);
        }
        for (ry = [-8.0, 52.0, 112.0])
            translate([0, ry, -1.8])
                cylinder(d = 2.0, h = 2.2, $fn = 16);
    }
}

// Плоча D: Таванът обърнат на плоския си връх (160 x 174), релсите отстрани (X=±84.5), перката в люка!
module xc90_roof_print_plate() {
    y_mid = (-30.0 + 144.0) / 2; // 57.0 mm
    translate([0, y_mid, xc90_roof_z1])
    rotate([180, 0, 0])
        xc90_roof();

    for (sx = [-1, 1])
        translate([sx * 84.5, -52.0, 1.6])
        rotate([0, 90, 0])
        translate([-65.0, 0, -(xc90_roof_z1 - 0.2)])
            xc90_roof_rail(sx = 1);

    translate([0, -6.0, 0])
        translate([0, -122.5, -xc90_roof_z1 + 1.8])
            xc90_shark_fin();
}


// ============================================================================
// МОДУЛ 5: 4 ОТВАРЯЕМИ ВРАТИ С ПАНТИ И ПРУЖИННА ЩРАКВАЩА СИСТЕМА (0..75°)
// ============================================================================
module _xc90_door_panel_solid(y0, y1, y_top0, y_top1, has_mirror = false) {
    union() {
        // Долна кора на вратата (Z = 26.5..80.0, стена X = 97.0 mm)
        hull() {
            translate([94.2 - xc90_door_t, y0 + 1.0, xc90_door_z0])
                cube([xc90_door_t, y1 - y0 - 1.0, 1.0]);
            translate([xc90_hw_mid - xc90_door_t, y0 + 1.2, xc90_mid_z])
                cube([xc90_door_t, y1 - y0 - 1.2, 1.0]);
            translate([xc90_hw_mid - xc90_door_t, y0 + 0.8, xc90_mid_z + 1.0])
                cube([xc90_door_t, y1 - y0 - 0.8, 38.0]);
            translate([xc90_hw_belt - xc90_door_t, y0 + 0.8, xc90_belt_z - 1.0])
                cube([xc90_door_t, y1 - y0 - 0.8, 1.0]);
        }

        // Горна рамка на прозореца (наклон ~25.6° до Z = 112.0 -> 0 подпори!)
        difference() {
            hull() {
                translate([xc90_hw_belt - 3.6, y0 + 0.8, xc90_belt_z - 0.5])
                    cube([3.6, y1 - y0 - 0.8, 1.0]);
                translate([xc90_hw_roof - 3.6, y_top0, xc90_pillar_top_z - 1.0])
                    cube([3.6, y_top1 - y_top0, 1.0]);
            }
            hull() {
                translate([xc90_hw_belt - 6.0, y0 + 5.2, xc90_belt_z + 1.5])
                    cube([8.0, y1 - y0 - 9.4, 1.0]);
                translate([xc90_hw_roof - 6.0, y_top0 + 4.4, xc90_pillar_top_z - 4.0])
                    cube([8.0, y_top1 - y_top0 - 8.8, 1.0]);
            }
        }

        // Вътрешен 1.2 mm праг за прозореца
        difference() {
            hull() {
                translate([xc90_hw_belt - 3.6, y0 + 3.4, xc90_belt_z + 0.5])
                    cube([1.6, y1 - y0 - 6.8, 1.0]);
                translate([xc90_hw_roof - 3.6, y_top0 + 2.8, xc90_pillar_top_z - 2.4])
                    cube([1.6, y_top1 - y_top0 - 5.6, 1.0]);
            }
            hull() {
                translate([xc90_hw_belt - 5.0, y0 + 6.4, xc90_belt_z + 2.5])
                    cube([5.0, y1 - y0 - 12.8, 1.0]);
                translate([xc90_hw_roof - 5.0, y_top0 + 5.6, xc90_pillar_top_z - 5.0])
                    cube([5.0, y_top1 - y_top0 - 11.2, 1.0]);
            }
        }

        // Дръжка (45° скосена отдолу -> 0 подпори)
        hull() {
            translate([xc90_hw_mid - 0.5, y1 - 16.0, 69.0]) cube([0.6, 11.0, 1.0]);
            translate([xc90_hw_mid + 1.4, y1 - 15.0, 71.0]) cube([0.8,  9.0, 2.2]);
        }

        // Огледало на предната врата
        if (has_mirror) {
            hull() {
                translate([xc90_hw_belt - 1.5, y0 + 4.5, xc90_belt_z - 1.5])
                    cube([2.0, 5.0, 2.5]);
                translate([xc90_hw_belt + 6.5, y0 + 7.5, xc90_belt_z + 4.5])
                    cube([2.5, 4.5, 6.5]);
            }
        }
    }
}

module _xc90_door_right(y0, y1, y_top0, y_top1, has_mirror = false) {
    color("SteelBlue")
    difference() {
        union() {
            _xc90_door_panel_solid(y0, y1, y_top0, y_top1, has_mirror = has_mirror);

            // Две уши на пантичката (Z = 39.3 и 67.3 mm)
            for (z_h = xc90_hinge_zs_d)
                _xc90_hinge_barrel(
                    hx = xc90_hinge_x, hy = y0 + xc90_hinge_dy,
                    z0 = z_h, h = xc90_hinge_h,
                    od = xc90_hinge_od, bore_d = xc90_hinge_bore_d,
                    anchor_x = xc90_hw_mid - 1.2, anchor_y = y0 + 4.2
                );

            // Щракваща пружина (Z = 51..59 mm)
            _xc90_door_latch_spring(y_door_back = y1, z0 = 51.0, h = 8.0);
        }

        // Характерният за Volvo XC90 долен декоративен улей (Z = 34..38)
        translate([xc90_hw_mid - 1.8, y0 + 2.5, 34.0])
            cube([4.0, y1 - y0 - 5.0, 4.0]);
    }
}

module xc90_front_door(side = 1) {
    mirror([side < 0 ? 1 : 0, 0, 0])
        _xc90_door_right(
            y0 = xc90_fd_y0, y1 = xc90_fd_y1,
            y_top0 = -28.0, y_top1 = xc90_fd_y1 - 1.3,
            has_mirror = true
        );
}

module xc90_rear_door(side = 1) {
    mirror([side < 0 ? 1 : 0, 0, 0])
        _xc90_door_right(
            y0 = xc90_rd_y0, y1 = xc90_rd_y1,
            y_top0 = xc90_rd_y0, y_top1 = xc90_rd_y1 - 1.1,
            has_mirror = false
        );
}

module xc90_door_hinged(is_front = true, side = 1, open_deg = 0) {
    y_hinge = (is_front ? xc90_fd_y0 : xc90_rd_y0) + xc90_hinge_dy;
    translate([side * xc90_hinge_x, y_hinge, 0])
    rotate([0, 0, -side * open_deg])
    translate([-side * xc90_hinge_x, -y_hinge, 0])
        if (is_front) xc90_front_door(side = side);
        else          xc90_rear_door(side = side);
}

module xc90_doors_print_plate() {
    translate([-44.0,  31.0, -xc90_door_z0])
    rotate([0, 0, 90])
    translate([-89.0, -(xc90_fd_y0 + xc90_fd_y1) / 2, 0])
        xc90_front_door(side = 1);

    translate([ 44.0,  31.0, -xc90_door_z0])
    rotate([0, 0, -90])
    translate([ 89.0, -(xc90_fd_y0 + xc90_fd_y1) / 2, 0])
        xc90_front_door(side = -1);

    translate([-44.0, -31.0, -xc90_door_z0])
    rotate([0, 0, 90])
    translate([-89.0, -(xc90_rd_y0 + xc90_rd_y1) / 2, 0])
        xc90_rear_door(side = 1);

    translate([ 44.0, -31.0, -xc90_door_z0])
    rotate([0, 0, -90])
    translate([ 89.0, -(xc90_rd_y0 + xc90_rd_y1) / 2, 0])
        xc90_rear_door(side = -1);
}


// ============================================================================
// МОДУЛ 6: КОМПЛЕКТ ОТ 10 ПЛОСКИ СТЪКЛА (1.0 mm) НА ЕДНА ПЛОЧА 174 x 175 mm
// ============================================================================
module _xc90_pane_windshield() {
    // 156 x 44 mm
    hull() {
        translate([-78.0,  0.0, 0]) cube([156.0, 1.0, 1.0]);
        translate([-71.0, 43.0, 0]) cube([142.0, 1.0, 1.0]);
    }
}

module _xc90_pane_sunroof_panel() {
    // 92 x 41 mm
    cube([92.0, 41.0, 1.0]);
}

module _xc90_pane_rear_glass() {
    // 124 x 33.5 mm
    hull() {
        translate([-62.0,  0.0, 0]) cube([124.0, 1.0, 1.0]);
        translate([-56.0, 32.5, 0]) cube([112.0, 1.0, 1.0]);
    }
}

module _xc90_pane_front_door() {
    // 52 x 31 mm трапец
    linear_extrude(height = 1.0)
        polygon([[0, 0], [52.0, 0], [51.0, 31.0], [26.0, 31.0]]);
}

module _xc90_pane_rear_door() {
    // 43 x 31 mm
    linear_extrude(height = 1.0)
        polygon([[0, 0], [43.0, 0], [42.5, 31.0], [0.5, 31.0]]);
}

module _xc90_pane_quarter() {
    // 52 x 29 mm (повдигнат XC90 профил)
    linear_extrude(height = 1.0)
        polygon([[0, 0], [42.0, 0], [52.0, 10.0], [46.0, 29.0], [0.5, 29.0]]);
}

module xc90_windows_assembled(door_fl = 0, door_fr = 0, door_rl = 0, door_rr = 0, show_roof = true) {
    color("LightCyan", 0.35)
    union() {
        translate([0, xc90_seam_f + 3.0, xc90_belt_z])
        rotate([42.0, 0, 0])
            _xc90_pane_windshield();

        if (show_roof) {
            translate([-46.0, -8.0, xc90_pillar_top_z + 0.4])
                _xc90_pane_sunroof_panel();
            translate([-46.0, 43.0, xc90_pillar_top_z + 0.4])
                _xc90_pane_sunroof_panel();
        }

        translate([0, 156.0, xc90_belt_z + 0.5])
        rotate([112.5, 0, 0])
            _xc90_pane_rear_glass();

        for (sx = [-1, 1])
            mirror([sx < 0 ? 1 : 0, 0, 0])
            translate([xc90_hw_belt - 3.6, xc90_seam_r + 6.0, xc90_belt_z + 1.0])
            rotate([0, -25.6, 0])
            rotate([90, 0, 90])
                _xc90_pane_quarter();

        for (spec = [
            [true,  -1, door_fl],
            [true,   1, door_fr],
            [false, -1, door_rl],
            [false,  1, door_rr]
        ]) {
            is_f = spec[0];
            sx   = spec[1];
            ang  = spec[2];
            y0   = is_f ? xc90_fd_y0 : xc90_rd_y0;
            yh   = y0 + xc90_hinge_dy;
            translate([sx * xc90_hinge_x, yh, 0])
            rotate([0, 0, -sx * ang])
            translate([-sx * xc90_hinge_x, -yh, 0])
            mirror([sx < 0 ? 1 : 0, 0, 0])
                translate([xc90_hw_belt - 3.0, y0 + 4.2, xc90_belt_z + 1.0])
                rotate([0, -25.6, 0])
                rotate([90, 0, 90])
                    if (is_f) _xc90_pane_front_door();
                    else      _xc90_pane_rear_door();
        }
    }
}

// Плоча F: Точно подредени всички 10 стъкла в рамките на 174.0 x 175.0 mm (междина >= 2.5 mm)
module xc90_windows_print_plate() {
    ox = -87.0;
    oy = -87.5;
    color("LightCyan", 0.75)
    translate([ox, oy, 0]) {
        // 1. Челно стъкло (rot 90 -> X[0..44], Y[0..156])
        translate([44.0, 78.0, 0]) rotate([0, 0, 90]) _xc90_pane_windshield();
        // 2. Задно стъкло (X[47..171], Y[0..33.5])
        translate([109.0, 0.0, 0]) _xc90_pane_rear_glass();
        // 3. Панорамен люк - предна секция (X[47..139], Y[36..77])
        translate([47.0, 36.0, 0]) _xc90_pane_sunroof_panel();
        // 4. Панорамен люк - задна секция (X[47..139], Y[79.5..120.5])
        translate([47.0, 79.5, 0]) _xc90_pane_sunroof_panel();
        // 5-6. Двете предни врати вложени насрещно (rot 90 -> X[142..173], Y[36..118])
        translate([173.0, 36.0, 0]) rotate([0, 0, 90]) _xc90_pane_front_door();
        translate([142.0, 118.0, 0]) rotate([0, 0, -90]) _xc90_pane_front_door();
        // 7. Задна врата L (rot 90 -> X[46.5..77.5], Y[123..166])
        translate([77.5, 123.0, 0]) rotate([0, 0, 90]) _xc90_pane_rear_door();
        // 8. Задна врата R (rot 90 -> X[80.0..111.0], Y[123..166])
        translate([111.0, 123.0, 0]) rotate([0, 0, 90]) _xc90_pane_rear_door();
        // 9. Четвърт стъкло R (rot 90 -> X[113.5..142.5], Y[123..175])
        translate([142.5, 123.0, 0]) rotate([0, 0, 90]) _xc90_pane_quarter();
        // 10. Четвърт стъкло L (rot 90 -> X[145.0..174.0], Y[121..173])
        translate([174.0, 121.0, 0]) rotate([0, 0, 90]) _xc90_pane_quarter();
    }
}


// ============================================================================
// МОДУЛ 7: ЦЯЛО СГЛОБЕНО КУПЕ VOLVO XC90 + ТЕСТ + ПРИЗРАЧНО ШАСИ
// ============================================================================
module xc90_full_body(
    door_fl      = 0,
    door_fr      = 0,
    door_rl      = 0,
    door_rr      = 0,
    show_windows = true,
    show_roof    = true,
    exploded     = false
) {
    e_f = exploded ? -35.0 : 0.0;
    e_r = exploded ?  35.0 : 0.0;
    e_x = exploded ?  18.0 : 0.0;
    e_z = exploded ?  32.0 : 0.0;
    e_d = exploded ?  24.0 : 0.0;

    translate([0, e_f, 0]) {
        xc90_front_center();
        for (sx = [-1, 1])
            translate([sx * e_x, 0, 0])
                xc90_front_fender(side = sx);
    }

    for (sx = [-1, 1])
        translate([sx * e_x, 0, 0])
            xc90_center_side(side = sx);

    translate([0, e_r, 0]) {
        xc90_rear_center();
        for (sx = [-1, 1])
            translate([sx * e_x, 0, 0])
                xc90_rear_fender(side = sx);
    }

    if (show_roof)
        translate([0, 0, e_z]) {
            xc90_roof();
            translate([0, 0, exploded ? 10.0 : 0.0])
                xc90_shark_fin();
            for (sx = [-1, 1])
                translate([0, 0, exploded ? 10.0 : 0.0])
                    xc90_roof_rail(sx = sx);
        }

    translate([-(e_x + e_d), 0, 0]) xc90_door_hinged(is_front = true,  side = -1, open_deg = door_fl);
    translate([ (e_x + e_d), 0, 0]) xc90_door_hinged(is_front = true,  side =  1, open_deg = door_fr);
    translate([-(e_x + e_d), 0, 0]) xc90_door_hinged(is_front = false, side = -1, open_deg = door_rl);
    translate([ (e_x + e_d), 0, 0]) xc90_door_hinged(is_front = false, side =  1, open_deg = door_rr);

    if (show_windows && !exploded)
        xc90_windows_assembled(
            door_fl   = door_fl,
            door_fr   = door_fr,
            door_rl   = door_rl,
            door_rr   = door_rr,
            show_roof = show_roof
        );
}

// Бърз тест-купон (~15 мин. печат) на истинска пантичка + Y-огъваща се щракваща ключалка (body_view = 8)
module xc90_hinge_latch_test_print() {
    color("SteelBlue")
    translate([-24, 0, 0])
    union() {
        translate([-2.0, -16.0, 0]) cube([6.0, 32.0, 42.0]);
        for (z_h = [7.0, 28.0])
            _xc90_hinge_barrel(
                hx = 4.5, hy = -12.0, z0 = z_h, h = xc90_hinge_h,
                od = xc90_hinge_od, bore_d = xc90_hinge_bore_p,
                anchor_x = 1.5, anchor_y = -13.0
            );
        translate([3.2, 13.8, 10.0]) cube([2.0, 2.5, 18.0]);
        translate([0, 0, 14.0])
            linear_extrude(height = 10.0)
                polygon([
                    [3.0, 16.2], [0.4, 16.2], [0.4, 13.7],
                    [1.7, 11.7], [3.0, 13.7]
                ]);
    }

    color("SteelBlue")
    translate([18, 0, 0])
    union() {
        translate([-1.2, -13.2, 0]) cube([xc90_door_t, 28.0, 42.0]);
        for (z_h = [12.3, 33.3])
            _xc90_hinge_barrel(
                hx = 0.0, hy = -12.0, z0 = z_h, h = xc90_hinge_h,
                od = xc90_hinge_od, bore_d = xc90_hinge_bore_d,
                anchor_x = -0.2, anchor_y = -9.5
            );
        translate([0, 0, 15.0])
            linear_extrude(height = 8.0)
                union() {
                    translate([-2.0, 7.8]) square([1.4, 3.6]);
                    translate([-9.6, 9.95]) square([8.2, 1.25]);
                    polygon([
                        [-9.6, 11.15], [-6.6, 11.15], [-8.1, 12.4]
                    ]);
                }
    }
}

// Полупрозрачно шаси + колела LEGO 56x26 за визуална проверка на хлабините в body_view = 0
module xc90_chassis_ghost() {
    %full_chassis_and_suspension(susp_f = 0, susp_r = 0, steer = 0);
    %for (sx = [-1, 1], sy = [-1, 1])
        translate([sx * 79.915, sy * (xc90_wb / 2), 21.5])
        rotate([0, 90, 0])
            cylinder(d = 56.0, h = 26.0, center = true, $fn = 48);
}
