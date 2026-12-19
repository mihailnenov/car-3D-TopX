// ============================================================================
// КОМБИНИРАН ЗАДЕН ДЪРЖАЧ: ЛАГЕР MR128 (H8xD12x3.5) + ДОЛНО ЛЕГЛО ЗА ПРУЖИНА
// (Rear Spring And Bearing Holder — директен заместител на rear_wheel_bearing_block)
//
// Обединява в един монолитен детайл (2 еднакви броя за ляво и дясно):
//   - Задната лагерна стойка за MR128 (H8xD12x3.5) на |X| = 38.45..44.95 mm
//     (същият шип, крилца и 2x M3 резби отдолу като в "Rear Axle Stand.scad")
//   - Долното легло ф8.2 x 1.0 mm за пружината ф8x10 на точния център
//     |X| = 42.25 mm (spring_span_x = 84.50 mm) и Z_дъно = 33.00 mm (39.50 mm световно)
//   - Свободен отвор ф3.0 mm + странично гнездо (ниша) за затворена гайка M3 (DIN 934)
//     под пружинното легло (2.00 mm плътен покрив, 0 подпори при печат, без нужда от метчик!)
//   - Удебелена горна овална част (13.00 mm по Y, 9.80 mm обща дебелина по X)
//     с плавен 33° овал-към-колона преход и запазени овални форми около лагера
//   - Вътрешното лице x = 6.50 mm е напълно плоско за печат на Z = 0 БЕЗ подпори
//     и оставя +0.95 mm хлабина до зъбните колела Z=10 и Z=14 (|X| = 37.50 mm).
// ============================================================================

use <../diferential-small/Defential Stand Bottom.scad>
use <Spring Holding Bracket.scad>

$fn = 120;

/* [Избор на изглед] */
// 0 = Една бройка легнала на плоското вътрешно лице (Z = 0, БЕЗ подпори, 33.9 x 25.6 x 9.8 mm)
// 1 = Чифт (2 еднакви бройки за ляво и дясно, готови за печат на Z = 0, 33.9 x 57.6 x 9.8 mm)
// 2 = Монтажна ориентация с призрачни MR128, пружина ф8x8.5, гайка M3 и болт M3x16
holder_view = 0;

/* [Параметри от "Defential Stand Bottom.scad" (локална система на задната стойка)] */
stand_base_h     = stand_param("stand_base_h");    // 3.00 mm
wheel_axis_z     = stand_param("wheel_axis_z");    // 15.00 mm (ос на колелото над Z = 0 на стойката)
wb_x0            = stand_param("wb_x0");           // 38.45 mm (вътрешно чело към Z=14)
wb_total_w       = stand_param("wb_total_w");      // 6.50 mm  (външно чело при |X| = 44.95 mm)
wb_tab_w         = stand_param("wb_tab_w");        // 12.00 mm (ширина на шипа в канала на крилото)
wb_wing_hole_y   = stand_param("wb_wing_hole_y");  // 9.80 mm  (междуосие ±9.80 mm за 2x M3)
wb_tap_d         = stand_param("wb_tap_d");        // 2.65 mm  (отвор за резба M3 отдолу)

/* [Параметри на лагерната стойка MR128 (H8xD12x3.5) — съвпадат 1:1 с Rear Axle Stand] */
wb_brg_d          = 12.10;                         // Легло за MR128 (8x12x3.5 mm)
wb_brg_w          = 3.60;                          // Дълбочина на леглото
wb_lip_w          = wb_total_w - wb_brg_w;         // 2.90 mm външен аксиален борд
wb_lip_d          = 10.00;                         // Проходен отвор ф10.0 mm през борда
wb_od             = 16.00;                         // Външен диаметър около лагера
wb_tab_bottom_clr = 0.10;                          // 0.10 mm над Z = 0 (да не стърчи под стойката)
wb_wing_half_y    = 12.80;                         // Полуширина на крилцата по Y
rear_wb_wing_h    = 5.00;                          // Височина на крилцата (Z = 3.0..8.0 за болт M3x8)
rear_m3_tap_chamf = 0.40;                          // Водеща фаска 0.40 mm x 45° за метчик M3
brg_entry_chamf   = 0.25;                          // Фаска против "слонско краче" на входа на MR128
brg_stop_flat     = 0.35;                          // Плосък аксиален стопер за външната гривна на MR128
brg_stop_cone_h   = 0.70;                          // 45° преход ф11.40 -> ф10.00 за печат БЕЗ подпори

/* [Параметри на долното легло за пружината + ниша за гайка M3 (DIN 934)] */
sb_bearing_cx   = spring_bracket_param("bearing_cx"); // 19.00 mm (от ос Z=15.0 до връх Z=34.0)
nest_depth      = spring_bracket_param("nest_depth"); // 1.00 mm  (дъно на леглото на Z=33.0 = 39.50 световно)
spring_x        = 42.25;                              // Половината от spring_span_x = 84.50 mm
nest_d          = 8.20;                               // Диаметър на гнездото за пружината ф8 mm
nest_hole_d     = 3.00;                               // Свободен отвор ф3.0 mm надолу през гайката
nest_hole_depth = 11.50;                              // Дълбочина от Z=34.0 до Z=22.50 (+1.45 mm над MR128!)
nest_hole_chamf = 0.35;                               // Входна фаска на отвора ф3.0 на дъното на леглото

// Ниша за гайка M3 (точно 6.80 mm ширина по ключовите страни, за да влиза и да не превърта)
nut_af_slot     = 6.80;                               // Точна ширина на нишата по ключовите страни
nut_r_ac        = (nut_af_slot / 2) / cos(30);        // 3.926 mm радиус по върховете на шестоъгълника
nut_h_slot      = 2.75;                               // Височина на нишата (+0.35 mm хлабина)
nut_roof_t      = 2.00;                               // Плътен покрив под дъното на леглото на пружината

// Удебелена горна овална част (пази овалните форми и дава здрави стени около нишата!)
spring_pad_rx   = 6.00;                               // Полуос по X (външен край |X|=48.25 mm, +4.19 mm от 2x6700)
spring_pad_ry   = 6.50;                               // Полуос по Y (13.00 mm ширина, 2.57 mm гръб зад гайката)
spring_pad_d    = 2 * spring_pad_ry;                  // 13.00 mm (за съвместимост на параметрите)
spring_pad_h    = 6.50;                               // Височина на пълната овална зона (Z = 27.50..34.00 mm)
gusset_base_z   = 22.50;                              // Долна граница на плавния овален преход (Z = 22.5..27.5, ~33°)

/* [Производни координати (локални: x = 0 външно |X|=44.95, x = wb_total_w вътрешно |X|=38.45)] */
spring_top_z = wheel_axis_z + sb_bearing_cx;               // 34.00 mm (световно 40.50 mm)
spring_z0    = spring_top_z - nest_depth;                  // 33.00 mm (световно 39.50 mm)
nut_z_top    = spring_z0 - nut_roof_t;                     // 31.00 mm
nut_z_bot    = nut_z_top - nut_h_slot;                     // 28.25 mm
x_spring     = wb_total_w - (spring_x - wb_x0);            // 2.70 mm от външното чело x = 0
x_pad_out    = x_spring - spring_pad_rx;                   // -3.30 mm (|X| = 48.25 mm -> +4.19 mm от 2x6700)
total_x_h    = wb_total_w - x_pad_out;                     // 9.80 mm обща височина при печат

// Достъп до размерите от други файлове
function rear_spring_holder_param(key) =
    let (t = [
        ["wb_total_w", wb_total_w],
        ["x_spring", x_spring],
        ["x_pad_out", x_pad_out],
        ["spring_top_z", spring_top_z],
        ["spring_z0", spring_z0],
        ["nut_z_bot", nut_z_bot],
        ["nut_z_top", nut_z_top],
        ["spring_pad_rx", spring_pad_rx],
        ["spring_pad_ry", spring_pad_ry],
        ["spring_pad_d", spring_pad_d],
        ["total_x_h", total_x_h]
    ], i = search([key], t)[0])
    assert(is_num(i), str("rear_spring_holder_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// РЕНДЕРИРАНЕ
// ============================================================================
if (holder_view == 0) {
    rear_spring_bearing_holder_print();
}
else if (holder_view == 1) {
    rear_spring_bearing_holder_pair_print();
}
else if (holder_view == 2) {
    rear_spring_bearing_holder_preview();
}


// ============================================================================
// ПОМОЩНИЦИ
// ============================================================================
module _rsbh_m3_bottom_tapped_hole(hole_d, h) {
    eps = 0.05;
    translate([0, 0, -1])
        cylinder(d = hole_d, h = h + 1.5);
    translate([0, 0, -eps])
        cylinder(d1 = hole_d + 2 * (rear_m3_tap_chamf + eps), d2 = hole_d, h = rear_m3_tap_chamf + eps);
}

// ============================================================================
// ОСНОВЕН МОДУЛ: КОМБИНИРАН ДЪРЖАЧ (локални координати на Rear Axle Stand)
// ============================================================================
module rear_spring_bearing_holder() {
    color("DarkCyan")
    difference() {
        union() {
            // 1. Базова лагерна стойка MR128 + шип + крилца + носеща колона (x = 0..6.50 mm)
            rotate([90, 0, 90])
                linear_extrude(height = wb_total_w)
                    union() {
                        // Външен корпус около MR128
                        translate([0, wheel_axis_z])
                            circle(d = wb_od);

                        // Шип, влизащ в правоъгълния канал на задното крило
                        translate([-wb_tab_w / 2, wb_tab_bottom_clr])
                            square([wb_tab_w, wheel_axis_z - wb_tab_bottom_clr]);

                        // Крилца за болтове M3x8 отдолу (Z = 3.0..8.0 mm)
                        translate([-wb_wing_half_y, stand_base_h])
                            square([2 * wb_wing_half_y, rear_wb_wing_h]);

                        // Монолитна овална колона от корпуса на лагера нагоре до удебелената овална глава
                        hull() {
                            translate([0, wheel_axis_z])
                                circle(d = wb_od);
                            translate([-spring_pad_ry, spring_top_z - 1.0])
                                square([2 * spring_pad_ry, 1.0]);
                        }
                    }

            // 2. Удебелена овална площадка (rx=6.00, ry=6.50) + плавен 33° овален преход (плоско при x = 6.50)
            intersection() {
                union() {
                    // Горна овална глава (Z = 27.50..34.00 mm — побира цялата ниша за гайка M3)
                    translate([x_spring, 0, spring_top_z - spring_pad_h])
                        scale([spring_pad_rx, spring_pad_ry, 1])
                            cylinder(r = 1.0, h = spring_pad_h);

                    // Плавен овален клин от дъното на главата (Z = 27.50) до колоната (Z = 22.50)
                    hull() {
                        translate([x_spring, 0, spring_top_z - spring_pad_h])
                            scale([spring_pad_rx, spring_pad_ry, 1])
                                cylinder(r = 1.0, h = 0.05);
                        translate([0, -spring_pad_ry, gusset_base_z])
                            cube([wb_total_w, 2 * spring_pad_ry, 0.05]);
                    }
                }

                // Плоско отрязване на вътрешното лице x = wb_total_w (6.50 mm -> |X| = 38.45 mm)
                translate([x_pad_out - 1.0, -spring_pad_ry - 1.0, 0])
                    cube([wb_total_w - x_pad_out + 1.0, 2 * (spring_pad_ry + 1.0), spring_top_z + 1.0]);
            }
        }

        // А) Легло за лагер MR128 (H8xD12x3.5) от плоското вътрешно лице x = wb_total_w
        translate([wb_lip_w, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_brg_d, h = wb_brg_w + 0.5);

        // Входна фаска 0.25 mm при x = wb_total_w (против "слонско краче" на първия слой)
        translate([wb_total_w - brg_entry_chamf, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d1 = wb_brg_d, d2 = wb_brg_d + 2 * (brg_entry_chamf + 0.05), h = brg_entry_chamf + 0.05);

        // Б) 0-подпорен аксиален стопер: 0.35 mm праг + 45° конус ф11.40 -> ф10.00 + проходен отвор ф10.0
        translate([wb_lip_w - brg_stop_cone_h, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d1 = wb_lip_d, d2 = wb_brg_d - 2 * brg_stop_flat, h = brg_stop_cone_h + 0.02);
        translate([x_pad_out - 1.0, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_lip_d, h = (wb_lip_w - brg_stop_cone_h) - (x_pad_out - 1.0) + 0.05);

        // В) 2x отвора ф2.65 mm в крилцата за резба M3 отдолу (болт M3x8 от Z = 0)
        for (sy = [-1, 1])
            translate([wb_total_w / 2, sy * wb_wing_hole_y, stand_base_h])
                _rsbh_m3_bottom_tapped_hole(wb_tap_d, rear_wb_wing_h);

        // Г) Кръгло гнездо ф8.2 x 1.0 mm за долния край на пружината (Z = 33.0..34.0)
        translate([x_spring, 0, spring_z0])
            cylinder(d = nest_d, h = nest_depth + 0.2);

        // Д) Свободен отвор ф3.0 mm надолу през нишата за гайката (дъно Z = 22.50, +1.45 mm над MR128)
        translate([x_spring, 0, spring_top_z - nest_hole_depth])
            cylinder(d = nest_hole_d, h = nest_hole_depth + 0.5);
        translate([x_spring, 0, spring_z0 - nest_hole_chamf])
            cylinder(d1 = nest_hole_d, d2 = nest_hole_d + 2 * (nest_hole_chamf + 0.05), h = nest_hole_chamf + 0.05);

        // Е) Странична ниша за затворена гайка M3 (точно 6.80 mm ширина) откъм +Y (Z = 28.25..31.00 mm)
        // Стени: 0.40 mm на леглото (x=6.50), 2.60 mm отвън, 2.57 mm гръб (-Y), 2.00 mm покрив отгоре!
        translate([x_spring, 0, nut_z_bot])
            rotate([0, 0, 30])
                cylinder(r = nut_r_ac, h = nut_h_slot, $fn = 6);
        translate([x_spring - nut_af_slot / 2, 0, nut_z_bot])
            cube([nut_af_slot, spring_pad_ry + 2.0, nut_h_slot]);
    }
}

// ============================================================================
// ОРИЕНТАЦИИ ЗА ПЕЧАТ (БЕЗ ПОДПОРИ) И МОНТАЖЕН ПРЕГЛЕД
// ============================================================================
// Под rotate([0, 90, 0]): (x, y, z) -> (z, y, -x), така че плоското вътрешно лице
// x = wb_total_w (6.50 mm) ляга точно на Z_print = 0.00, а овалната глава расте до Z_print = 9.80 mm.
module rear_spring_bearing_holder_print() {
    translate([-wheel_axis_z, 0, wb_total_w])
        rotate([0, 90, 0])
            rear_spring_bearing_holder();
}

// Чифт (2 еднакви бройки за ляво и дясно, 33.9 x 57.6 x 9.8 mm)
module rear_spring_bearing_holder_pair_print() {
    for (sy = [-1, 1])
        translate([0, sy * 16.0, 0])
            rear_spring_bearing_holder_print();
}

// Преглед в монтажна ориентация с призрачни MR128 (8x12x3.5), пружина ф8x8.5, гайка M3 и болт M3x16
module rear_spring_bearing_holder_preview() {
    rear_spring_bearing_holder();

    // Призрачен лагер MR128 (H8 x D12 x 3.5 mm)
    %color("Silver")
    translate([wb_lip_w, 0, wheel_axis_z])
        rotate([0, 90, 0])
            difference() {
                cylinder(d = 12.0, h = 3.5);
                translate([0, 0, -0.5]) cylinder(d = 8.0, h = 4.5);
            }

    // Призрачна пружина ф8 x 8.5 mm (работна височина от Z = 33.0 до 41.5 mm)
    %color("Gold")
    translate([x_spring, 0, spring_z0])
        difference() {
            cylinder(d = 8.0, h = 8.5);
            translate([0, 0, -0.5]) cylinder(d = 6.6, h = 9.5);
        }

    // Призрачна гайка M3 (6.50 mm по ключовите страни, h = 2.4 mm) вътре в 6.80 mm ниша
    %color("OrangeRed")
    translate([x_spring, 0, nut_z_bot + 0.15])
        difference() {
            rotate([0, 0, 30])
                cylinder(r = ((nut_af_slot - 0.30) / 2) / cos(30), h = 2.4, $fn = 6);
            translate([0, 0, -0.5])
                cylinder(d = 3.0, h = 3.4);
        }

    // Призрачен водещ болт M3x16 при статичен клиренс (връх Z = 27.70 mm в локалните координати)
    %color("DimGray")
    translate([x_spring, 0, 27.70])
        cylinder(d = 3.0, h = 16.0);
}
