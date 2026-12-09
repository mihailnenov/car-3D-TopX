// ============================================================================
// СПИРАЛЕН ДИФЕРЕНЦИАЛ (TORSEN СТИЛ) + ЗАДВИЖВАЩ ПИНЬОН + КОЛЕЛА Z=10
//
// Този файл съдържа САМО самия диференциал (без стойки, мостове, шенкели,
// колела и шаси). Детайлите се внасят директно чрез use <...> от:
//
//   - Flanges + Planet Gears.scad           -> фланци Z=27, оси, сателити Z=12, лагери 6700
//   - Sun Gears -Square + Triangel Holes.scad -> монолитни полуоски LH/RH + дистанционер 9.80 mm + ос ф3x60
//   - Square shaft small.scad                -> квадрат 5.65 mm и шийки за лагерите
//   - ../wheel-and-transmission/Single Dogbone Shaft.scad -> параметри за крайната предавка m=1.2
//
// Тук са дефинирани единствено: сборката на диференциала (differential_unit_local /
// differential_assembly), задвижващият пиньон Z=12, колелото Z=10 за крайната
// предавка и функцията diff_param(key) за преизползване в преден/заден мост.
// ============================================================================

use <Flanges + Planet Gears.scad>
use <Sun Gears -Square + Triangel Holes.scad>
use <Square shaft small.scad>
use <../wheel-and-transmission/Single Dogbone Shaft.scad>

$fn = 90;

/* [Избор на изглед / Експорт] */
// 0  = Пълна сглобка на диференциала
// 1  = 1/2 надлъжен разрез на диференциала
// 2  = Разглобен изглед (Exploded View)
// 3  = Шевронен фланец Z=27 - за печат (2 броя)
// 4  = Отделна сателитна ос 39.0 mm - за печат (6 броя)
// 5  = Сателит Z=12 LH - за печат (3 броя)
// 6  = Сателит Z=12 RH - за печат (3 броя)
// 7  = ЛЯВ монолитен вал със слънце (LH) - за печат (1 брой)
// 8  = Централна дистанционна тръбичка 9.80 mm - за печат (1 брой)
// 9  = ДЕСЕН монолитен вал със слънце (RH) - за печат (1 брой)
// 10 = Задвижващ ШЕВРОНЕН ПИНЬОН Z=12 - за печат (1 брой)
// 11 = Комплект монолитни валове (LH + RH + дистанционер) - за печат
// 13 = Шевронно колело Z=10 за полуоската (крайна предавка) - за печат (2 броя)
view_mode = 0;

show_pinion      = true; // true = показва задвижващия пиньон Z=12 в сглобката
show_final_drive = true; // true = показва зъбните колела Z=10 на квадратите 5.65 mm


// ============================================================================
// РАЗМЕРИ ЗА РАЗПОЛОЖЕНИЕ (четат се от детайлните файлове чрез *_param())
// ============================================================================

// От "Flanges + Planet Gears.scad"
flange_thick   = carrier_param("flange_thick"); // 6.0  Дебелина на фланеца
carrier_gap    = carrier_param("carrier_gap");  // 28.0 Вътрешно разстояние между фланците
explode_dist   = carrier_param("explode_dist"); // 28.0
ring_m         = carrier_param("ring_m");       // 1.2  Модул на външния шевронен венец
ring_z         = carrier_param("ring_z");       // 27   Зъби на фланеца (OD = 34.80 mm)
ring_x         = carrier_param("ring_x");
ring_beta      = carrier_param("ring_beta");

// От "Sun Gears -Square + Triangel Holes.scad"
z_sun          = carrier_param("z_sun");        // 12
sun_total_w    = sun_param("sun_total_w");      // 8.0  Ширина на слънцето
center_gap     = sun_param("center_gap");       // 10.0 Разстояние между двете слънца
tube_gap       = sun_param("tube_gap");         // 0.20 Аксиална хлабина на дистанционната тръбичка
total_axle_h   = sun_param("total_axle_h");     // 33.0 Обща дължина на монолитния вал

// От "Square shaft small.scad"
h1             = shaft_param("h1");             // 10.0 Квадрат 5.65 mm
s1             = shaft_param("s1");             // 5.65 Размер на квадрата

// Изчислено разположение (локални координати: Z = 0 е вътрешното лице на левия фланец)
side_gap   = (carrier_gap - (2 * sun_total_w + center_gap)) / 2; // 1.0 mm между фланеца и слънцето
shaft_z0   = side_gap + sun_total_w - total_axle_h;              // -24.0 mm (външен край на вала)

// Фазиране на слънцата: лявото (LH) зацепва десните сателити, дясното (RH) - левите
tooth_pitch    = carrier_param("tooth_pitch");
helix_rate     = carrier_param("helix_rate");
pin_step_h     = carrier_param("pin_step_h");
sun_f_phase    = wrap_angle(tooth_pitch / 2 + 60 + carrier_param("planet_phase_R")
                            - helix_rate * (carrier_gap - pin_step_h - (side_gap + sun_total_w)), tooth_pitch);
sun_m_phase    = wrap_angle(tooth_pitch / 2 - carrier_param("planet_phase_L")
                            - helix_rate * (carrier_gap - pin_step_h - (side_gap + sun_total_w)), tooth_pitch);

/* [Задвижващ ШЕВРОНЕН ПИНЬОН (зацепен за левия фланец)] */
pinion_z        = 16;
pinion_x        = 0.00;
pinion_w        = 6.0;
pinion_hub_d    = 11.0;
pinion_hub_h    = 5.0;
pinion_bore_d   = 5.05;
pinion_flat_t   = 4.05;
pinion_angle    = 90;    // Позиция около диференциала: 0° = отгоре, +90° = към +Y

// Междуосово разстояние пиньон - фланец Z=27 (25.85 mm за Z=16)
a_drive = ring_m * ((ring_z + pinion_z) / 2 + (ring_x + pinion_x) * 0.85) + 0.05;

/* [Параметри за крайната предавка Z=10 на квадрата на полуоската] */
fd_m          = dogbone_param("fd_m");       // 1.2
fd_z_drive    = 10;                          // Шевронно колело Z=10 на квадрата 5.65 mm
fd_x_drive    = 0.25;                        // +0.25 корекция срещу подрязване при Z=10
fd_z_wheel    = dogbone_param("fd_z_wheel"); // 14
fd_x_wheel    = dogbone_param("fd_x_wheel"); // 0.00
fd_beta       = dogbone_param("fd_beta");    // 20
fd_w          = dogbone_param("fd_w");       // 7.0
sq_clearance  = 0.00;                        // 0.00 mm номинално -> плътно набиване върху квадрат 5.65 mm
a_final       = fd_m * ((fd_z_drive + fd_z_wheel) / 2 + (fd_x_drive + fd_x_wheel) * 0.85); // 14.655 mm
fd_z0         = shaft_z0 + 0.5;              // Външно чело на колелото Z=10 (локално Z = -23.5)

function diff_param(key) =
    key == "carrier_gap"  ? carrier_gap  :
    key == "flange_thick" ? flange_thick :
    key == "ring_m"       ? ring_m       :
    key == "ring_z"       ? ring_z       :
    key == "pinion_z"     ? pinion_z     :
    key == "pinion_angle" ? pinion_angle :
    key == "a_drive"      ? a_drive      :
    key == "a_final"      ? a_final      :
    key == "fd_z_drive"   ? fd_z_drive   :
    key == "fd_z_wheel"   ? fd_z_wheel   :
    key == "fd_w"         ? fd_w         :
    key == "fd_z0"        ? fd_z0        :
    key == "shaft_z0"     ? shaft_z0     :
    key == "side_gap"     ? side_gap     :
    key == "sun_f_phase"  ? sun_f_phase  :
    key == "sun_m_phase"  ? sun_m_phase  :
    key == "explode_dist" ? explode_dist :
    key == "s1"           ? s1           :
    key == "sq_clearance" ? sq_clearance :
    undef;


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================

if      (view_mode == 0)  differential_assembly(cutaway = false, exploded = false);
else if (view_mode == 1)  differential_assembly(cutaway = true,  exploded = false);
else if (view_mode == 2)  differential_assembly(cutaway = false, exploded = true);
else if (view_mode == 3)  translate([0, 0, flange_thick]) carrier_flange();
else if (view_mode == 4)  cantilever_planet_pin();
else if (view_mode == 5)  planet_gear_short(hand = -1);
else if (view_mode == 6)  planet_gear_short(hand = 1);
else if (view_mode == 7)  unified_sun_axle(hand = -1);
else if (view_mode == 8)  center_spacer_tube();
else if (view_mode == 9)  unified_sun_axle(hand = 1);
else if (view_mode == 10) drive_pinion();
else if (view_mode == 11) {
    translate([-10, 0, 0]) unified_sun_axle(hand = -1);
    translate([ 10, 0, 0]) unified_sun_axle(hand = 1);
    translate([ 26, 0, 0]) center_spacer_tube();
}
else if (view_mode == 13) final_drive_gear();


// ============================================================================
// МОДУЛ: СГЛОБКА НА САМИЯ ДИФЕРЕНЦИАЛ
// ============================================================================

// Центрирана сглобка в световни координати (ос на диференциала = X, център = [0, 0, 0],
// пиньон = +Y).
module differential_assembly(cutaway = false, exploded = false) {
    translate([-carrier_gap / 2, 0, 0])
    rotate([0, 90, 0])
        differential_unit_local(
            cutaway              = cutaway,
            exploded             = exploded,
            show_pinion          = show_pinion,
            show_final_drive_z10 = show_final_drive
        );
}

// Локална геометрия на диференциала: оста на диференциала е по +Z (0 .. carrier_gap),
// пиньонът е завъртян на -pinion_angle около Z. Преизползва се от предния и задния мост.
module differential_unit_local(cutaway = false, exploded = false,
                               show_pinion = true, show_final_drive_z10 = true) {
    e_shaft = exploded ? explode_dist * 1.60 : 0;

    difference() {
        union() {
            // 1. КАСЕТА: 2 фланеца + 6 оси + 6 сателита + 2 лагера 6700
            carrier_planets_assembly(cutaway = false, exploded = exploded);

            // 2. ЛЯВА ПОЛУОСКА (LH монолитен вал) – зацепва десните сателити (RH)
            rotate([0, 0, sun_f_phase])
                half_axle(is_right = false, exploded = exploded);

            // 3. ДЯСНА ПОЛУОСКА (RH монолитен вал) – зацепва левите сателити (LH)
            translate([0, 0, carrier_gap])
            rotate([180, 0, sun_m_phase])
                half_axle(is_right = true, exploded = exploded);

            // 3б. ЦЕНТРАЛНА ДИСТАНЦИОННА ТРЪБИЧКА (9.80 mm) И СТОМАНЕНА ОС ф3.0 x 60.0 mm
            color("LightSteelBlue")
            translate([0, 0, carrier_gap / 2 - (center_gap - tube_gap) / 2])
                center_spacer_tube();

            color("DimGray")
            translate([0, 0, carrier_gap / 2])
                central_steel_rod();

            // 4. ЗАДВИЖВАЩ ПИНЬОН Z=12 (зацепен за левия фланец)
            if (show_pinion)
                color("Crimson")
                rotate([0, 0, -pinion_angle])
                translate([-a_drive - (exploded ? explode_dist * 0.45 : 0), 0,
                           -flange_thick - (exploded ? explode_dist : 0)])
                rotate([0, 0, -pinion_angle * ring_z / pinion_z])
                    drive_pinion();

            // 5. ЗЪБНИ КОЛЕЛА Z=10 НА ДВАТА КВАДРАТА 5.65 mm (за крайна предавка)
            if (show_final_drive_z10) {
                color("MediumSeaGreen")
                translate([0, 0, fd_z0 - e_shaft])
                rotate([0, 0, sun_f_phase])
                    final_drive_gear();

                color("MediumSeaGreen")
                translate([0, 0, carrier_gap])
                rotate([180, 0, 0])
                translate([0, 0, fd_z0 - e_shaft])
                rotate([0, 0, -sun_m_phase])
                    final_drive_gear();
            }
        }

        if (cutaway)
            translate([-80, 0, -100]) cube([160, 80, 230]);
    }
}

// Монолитна полуоска в локални координати (Z = 0 е вътрешното лице на фланеца, +Z към центъра)
module half_axle(is_right = true, exploded = false) {
    e_shaft = exploded ? explode_dist * 1.60 : 0;

    // А. Монолитен вал: слънце (Z = 1..9) + праг 6700 + шийка 6700 + шийка 2x MR128 + квадрат 5.65 (до Z = -24)
    color(is_right ? "DarkOrange" : "DodgerBlue")
    translate([0, 0, side_gap + sun_total_w - e_shaft])
    rotate([180, 0, 0])
        unified_sun_axle(hand = is_right ? 1 : -1);

    // Б. Два лагера MR128 (8x12x3.5) върху шийката ф8.08 (Z = -14.0..-7.0)
    color("LightSlateGray", 0.65)
    for (dz = [0, 3.5])
        translate([0, 0, shaft_z0 + h1 + dz - e_shaft])
            bearing_ring(od = 12.0, id = 8.0, w = 3.45);
}


// ============================================================================
// ЗАДВИЖВАЩ ШЕВРОНЕН ПИНЬОН Z=12 И КОЛЕЛО Z=10 (КРАЙНА ПРЕДАВКА)
// ============================================================================

// Z=10 със скосен квадратен отвор 5.65 mm (плътно набиване, скосяване 0.25 mm)
module final_drive_gear() {
    difference() {
        herringbone_gear_3d(z = fd_z_drive, m_val = fd_m, w = fd_w,
                            beta_val = fd_beta, x_val = fd_x_drive, hand = 1);
        translate([0, 0, -0.5])
            chamfered_box(s1 + sq_clearance, fd_w + 1, 0.25);
    }
}

module drive_pinion() {
    total_h = pinion_w + pinion_hub_h;

    difference() {
        union() {
            herringbone_gear_3d(z = pinion_z, m_val = ring_m, w = pinion_w,
                                beta_val = ring_beta, x_val = pinion_x, hand = -1);

            if (pinion_hub_h > 0)
                translate([0, 0, pinion_w - 0.05])
                    cylinder(d = pinion_hub_d, h = pinion_hub_h + 0.05);
        }

        translate([0, 0, -0.5])
            linear_extrude(height = total_h + 1.0)
                d_shape_2d(d = pinion_bore_d, flat_t = pinion_flat_t);

        if (pinion_hub_h >= 3.5)
            translate([0, 0, pinion_w + pinion_hub_h / 2])
            rotate([-90, 0, 0])
                cylinder(d = 2.7, h = pinion_hub_d);
    }
}

module d_shape_2d(d, flat_t) {
    intersection() {
        circle(d = d);
        translate([-d / 2, -d / 2])
            square([d, flat_t]);
    }
}
