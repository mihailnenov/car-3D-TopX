// ============================================================================
// МОНОЛИТНИ ПОЛУОСКИ (СЛЪНЦЕ 8.0 mm + ВТУЛКА ЗА ЛАГЕРИ + КВАДРАТЕН ВАЛ 5.65 mm)
// Върху обща централна стоманена ос ф3.0 x 60.0 mm в затворен глух отвор 30.0 mm
//
// Кинематиката (m, Z, x, ъгли) идва от "Flanges + Planet Gears.scad", а
// размерите за лагерите и квадратния накрайник - от "Square shaft small.scad".
// ============================================================================

use <Flanges + Planet Gears.scad>
use <Square shaft small.scad>

$fn = 90;

/* [Избор на изглед] */
// 0 = Съосно сглобени (LH + дистанционна тръбичка + RH + ос ф3x60)
// 1 = 1/2 надлъжен разрез (за инспекция на 45° прехода и разтоварения отвор)
// 2 = Комплект за 3D печат на Z = 0 (LH + RH + дистанционна тръбичка)
view_mode = 2;

/* [Кинематика на СЛЪНЦАТА (от "Flanges + Planet Gears.scad")] */
m              = carrier_param("m");      // 0.85
beta           = carrier_param("beta");

z_sun          = carrier_param("z_sun");  // 12
x_sun          = carrier_param("x_sun");  // +0.25 -> a_sp = 10.561 mm
sun_backlash   = 0.10;  // Отнемане навътре от профила на зъбите на слънцата (backlash + хлабина връх-дъно за FDM)
sun_total_w    = 8.00;  // Обща ширина на зъбната част 8.00 mm
r_p_sun        = (m * z_sun) / 2; // 5.10 mm
center_gap     = 10.00; // Разстояние между двете слънца
tube_gap       = 0.20;  // Аксиална хлабина на дистанционната тръбичка (по 0.10 mm от страна)
tube_len       = center_gap - tube_gap; // 9.80 mm
tube_od        = 7.20;

/* [Размери на лагерите и квадрата (от "Square shaft small.scad")] */
s1             = shaft_param("s1");          // 5.65 mm квадрат за колелото Z=10
h1             = shaft_param("h1");          // 10.00 mm
corner_clip    = shaft_param("corner_clip"); // 0.35 mm
d_mid          = shaft_param("d_mid");       // 10.10 mm (лагер 6700 10x15x4)
d_top          = shaft_param("d_top");       // 8.08 mm (2x лагери MR128 8x12x3.5)
l_flange       = shaft_param("l_flange");    // 2.00 mm
l_mid          = shaft_param("l_mid");       // 6.00 mm
l_top          = shaft_param("l_top");       // 7.00 mm
chamfer_mid    = shaft_param("chamfer_mid"); // 0.50 mm
chamfer_top    = shaft_param("chamfer_top"); // 0.25 mm

/* [Преход от зъбите към прага на лагера 6700 (H10xD15)] */
brg_collar_d   = 11.60; // Праг ф11.60 mm (опира САМО във вътрешната гривна на 6700, без триене в уплътнението)
sun_root_d     = 2 * (r_p_sun - m * (1.25 - x_sun) + 0.05 - sun_backlash); // 8.40 mm (основа на зъбите)
collar_cone_h  = (brg_collar_d - sun_root_d) / 2; // 1.60 mm -> 45° самоносещ конус (Z_print = 6.40..8.00)

/* [Централна стоманена ос ф3.0 x 60.0 mm и затворен глух отвор 30.0 mm] */
rod_d          = 3.00;  // Стандартен стоманен щифт/ос ф3.0 mm
rod_len        = 60.0;  // Обща дължина 60.0 mm (влиза по ~25 mm във всеки вал + 10 mm в средата)
rod_hole_depth = 30.0;  // Затворен глух отвор 30.0 mm навътре от челото на слънцето (3.0 mm праг в края на квадрата)
rod_vent_d     = 1.00;  // Проходен 1.0 mm отвор през дъното (за излизане на въздуха/смазката и избутване на оста)
rod_bore_d     = 3.15;  // Калибрирани водещи втулки (0..7 mm и 18..28.4 mm)
rod_relief_d   = 3.55;  // Разтоварена средна зона (7.2..17.8 mm) - по-малко триене и лесно калибриране със свредло ф3
spacer_bore_d  = 3.30;  // Свободен отвор в дистанционната тръбичка 9.80 mm

total_axle_h   = sun_total_w + l_flange + l_mid + l_top + h1; // 33.00 mm

// Достъп до размерите от други файлове
function sun_param(key) =
    let (t = [
        ["sun_total_w", sun_total_w], ["center_gap", center_gap], ["tube_gap", tube_gap],
        ["total_axle_h", total_axle_h], ["rod_d", rod_d], ["rod_len", rod_len]
    ], i = search([key], t)[0])
    assert(is_num(i), str("sun_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if (view_mode == 0 || view_mode == 1) {
    difference() {
        union() {
            // Ляв монолитен вал (LH): слънцето е при Z = 1..9, квадратният край при Z = -24
            color("DodgerBlue")
            translate([0, 0, sun_total_w])
            rotate([180, 0, 0])
                unified_sun_axle(hand = -1);

            // Централна дистанционна тръбичка (Z = 8.10 .. 17.90 -> 0.10 mm хлабина от всяка страна)
            color("LightSteelBlue")
            translate([0, 0, sun_total_w + center_gap / 2 - tube_len / 2])
                center_spacer_tube();

            // Десен монолитен вал (RH): слънцето е при Z = 18..26, квадратният край при Z = 51
            color("DarkOrange")
            translate([0, 0, sun_total_w + center_gap])
                unified_sun_axle(hand = 1);

            // Обща централна стоманена ос ф3.0 x 75.0 mm
            color("DimGray")
            translate([0, 0, sun_total_w + center_gap / 2])
                central_steel_rod();
        }

        if (view_mode == 1)
            translate([-20, 0, -40])
                cube([40, 40, 120]);
    }
}
else if (view_mode == 2) {
    // Комплект за печат на Z = 0 (без подпори)
    color("DodgerBlue")
    translate([-10, 0, 0])
        unified_sun_axle(hand = -1);

    color("DarkOrange")
    translate([10, 0, 0])
        unified_sun_axle(hand = 1);

    color("LightSteelBlue")
    translate([26, 0, 0])
        center_spacer_tube();
}


// ============================================================================
// МОДУЛИ: МОНОЛИТЕН ВАЛ (СЛЪНЦЕ + ВТУЛКА + КВАДРАТ), ДИСТАНЦИОНЕР И ОС ф3x75
// ============================================================================

// Печата се право на Z = 0 върху челото на слънцето (обща височина 33.0 mm, 0 подпори)
module unified_sun_axle(hand = -1) {
    twist_deg = hand * (sun_total_w * tan(beta) / r_p_sun) * (180 / PI);
    z_collar  = sun_total_w;                        // 8.00 mm
    z_6700    = z_collar + l_flange;                // 10.00 mm
    z_mr128   = z_6700 + l_mid;                     // 16.00 mm
    z_sq      = z_mr128 + l_top;                    // 23.00 mm
    sq_chamf  = 0.35;                               // Водеща фаска 45° на квадратния край
    bore_c    = 0.30;                               // Фаска 45° на входа на отвора ф3.15
    roof_h    = (rod_bore_d - rod_vent_d) / 2;      // 1.075 mm за 45° самоносещ преход ф3.15 -> ф1.00
    bore_cyl_top = rod_hole_depth - roof_h;         // 28.925 mm (край на цилиндричния отвор)

    difference() {
        union() {
            // 1. Зъбен венец на слънцето (Z = 0.00 .. 8.00 mm)
            linear_extrude(height = sun_total_w, twist = twist_deg, slices = 50, convexity = 10)
                offset(delta = -sun_backlash)
                    gear_2d_profile(z_sun, x_sun, m);

            // 2. Самоносещ 45° конус от основата на зъбите (ф8.40) към прага на 6700 (ф11.60)
            //    (Z = 6.40 .. 8.00 mm -> лежи в зоната на шийките на насрещните сателити с 0.80 mm аксиален просвет до зъбите им)
            translate([0, 0, z_collar - collar_cone_h])
                cylinder(d1 = sun_root_d, d2 = brg_collar_d, h = collar_cone_h + 0.02);

            // 3. Праг за вътрешната гривна на 6700 (Z = 8.00 .. 10.00 mm, ф11.60 mm)
            translate([0, 0, z_collar - 0.01])
                cylinder(d = brg_collar_d, h = l_flange + 0.02);

            // 4. Шийка ф10.10 mm за лагер 6700 (Z = 10.00 .. 16.00 mm) с 45° фаска 0.50 mm
            translate([0, 0, z_6700 - 0.01])
                cylinder(d = d_mid, h = l_mid - chamfer_mid + 0.02);
            translate([0, 0, z_mr128 - chamfer_mid - 0.01])
                cylinder(d1 = d_mid, d2 = d_mid - 2 * chamfer_mid, h = chamfer_mid + 0.02);

            // 5. Шийка ф8.08 mm за 2x MR128 (Z = 16.00 .. 23.00 mm) с 45° фаска 0.25 mm
            translate([0, 0, z_mr128 - 0.01])
                cylinder(d = d_top, h = l_top - chamfer_top + 0.02);
            translate([0, 0, z_sq - chamfer_top - 0.01])
                cylinder(d1 = d_top, d2 = d_top - 2 * chamfer_top, h = chamfer_top + 0.02);

            // 6. Квадрат 5.65 mm за колелото Z=10 (Z = 23.00 .. 33.00 mm) с 45° водеща фаска
            translate([0, 0, z_sq - 0.01])
                chamfered_box(s1, h1 - sq_chamf + 0.02, corner_clip);
            hull() {
                translate([0, 0, total_axle_h - sq_chamf - 0.01])
                    chamfered_box(s1, 0.01, corner_clip);
                translate([0, 0, total_axle_h - 0.01])
                    chamfered_box(s1 - 2 * sq_chamf, 0.01, max(0.05, corner_clip - sq_chamf));
            }
        }

        // Затворен глух отвор (30.0 mm дълбочина от челото на слънцето, 3.0 mm плътен край в квадрата):
        // - Долна водеща втулка (0..7.0 mm): ф3.15 mm с входна фаска 0.30 mm
        translate([0, 0, -0.5])
            cylinder(d = rod_bore_d, h = 7.5);
        translate([0, 0, -0.02])
            cylinder(d1 = rod_bore_d + 2 * bore_c, d2 = rod_bore_d, h = bore_c + 0.02);

        // - Разтоварена средна зона (7.2..17.8 mm): ф3.55 mm с 45° самоносещи конуси на преходите
        translate([0, 0, 7.0])
            cylinder(d1 = rod_bore_d, d2 = rod_relief_d, h = 0.21);
        translate([0, 0, 7.2])
            cylinder(d = rod_relief_d, h = 10.61);
        translate([0, 0, 17.8])
            cylinder(d1 = rod_relief_d, d2 = rod_bore_d, h = 0.21);

        // - Горна водеща втулка (18.0..28.925 mm) + 45° конус към 1.0 mm проходен отвор до края
        translate([0, 0, 18.0])
            cylinder(d = rod_bore_d, h = bore_cyl_top - 18.0 + 0.01);
        translate([0, 0, bore_cyl_top])
            cylinder(d1 = rod_bore_d, d2 = rod_vent_d, h = roof_h);
        translate([0, 0, rod_hole_depth - 0.1])
            cylinder(d = rod_vent_d, h = total_axle_h - rod_hole_depth + 0.6);
    }
}

// Дистанционна тръбичка между двете слънца (ф7.20 x 9.80 mm, отвор ф3.30 mm)
module center_spacer_tube() {
    c = 0.30;
    difference() {
        cylinder(d = tube_od, h = tube_len);
        translate([0, 0, -0.5])
            cylinder(d = spacer_bore_d, h = tube_len + 1.0);
        translate([0, 0, -0.02])
            cylinder(d1 = spacer_bore_d + 2 * c, d2 = spacer_bore_d, h = c + 0.02);
        translate([0, 0, tube_len - c])
            cylinder(d1 = spacer_bore_d, d2 = spacer_bore_d + 2 * c, h = c + 0.02);
    }
}

// Централна стоманена ос ф3.0 x 60.0 mm (само за визуализация в сглобката)
module central_steel_rod() {
    c = 0.30;
    translate([0, 0, -rod_len / 2]) {
        cylinder(d1 = rod_d - 2 * c, d2 = rod_d, h = c);
        translate([0, 0, c - 0.01])
            cylinder(d = rod_d, h = rod_len - 2 * c + 0.02);
        translate([0, 0, rod_len - c])
            cylinder(d1 = rod_d, d2 = rod_d - 2 * c, h = c);
    }
}
