// ============================================================================
// PRINT-IN-PLACE 4-LINK ЩАНГИ СЪС СФЕРИ Ф7.0 mm (МАЛКА И ГОЛЯМА ЩАНГА)
//
// Самостоятелен файл (без външни зависимости) — единичен източник на истината
// за размерите и геометрията на print-in-place ябълковидните щанги на колата:
//   - Малка (долна) щанга: 37.84 mm междуцентрово (48.84 mm общо с гнездата ф11.0)
//   - Голяма (горна) щанга: 51.60 mm междуцентрово (62.60 mm общо с гнездата ф11.0)
//   - Външен профил: 100% огледално симетричен (±2.35 mm -> 4.70 mm височина,
//     външни фаски 0.50 mm x 45°, гнезда ф11.00 mm със симетрични 45° вътрешни фаски
//     0.30 mm по двата ръба: гърло ф6.35 mm -> устие ф6.95 mm от двете страни)
//   - Вградени сфери ф7.00 mm (0.28 mm радиална хлабина, 0.324 mm/страна задържащ праг):
//     * задната страна е срязана плоско до ф5.19 mm (глава на болт M3 ф5.4 mm влиза в устие ф6.95 mm)
//     * директен преход към цилиндър ф5.00 mm (до 6.95 mm, без шийка, фаска 0.35 mm на върха)
//     * проходен отвор ф2.80 mm през сферата и цилиндъра (1.10 mm равномерна стена)
//
// Печат: легнали плоско на Z = 0, цилиндрите ф5.00 mm сочат нагоре, БЕЗ подпори.
// ============================================================================

$fn = 120;

/* [Избор на изглед за печат] */
// 0 = 1x малка + 1x голяма щанга една до друга (27.0 x 62.6 x 9.30 mm, БЕЗ подпори)
// 1 = Само малката (долна) щанга (11.0 x 48.8 x 9.30 mm, БЕЗ подпори)
// 2 = Само голямата (горна) щанга (11.0 x 62.6 x 9.30 mm, БЕЗ подпори)
// 3 = Пълен комплект за колата: 4x малки + 4x големи (113.0 x 62.6 x 9.30 mm, Prusa Mini)
link_view = 0;

/* [Единични параметри на print-in-place щангите] */
pip_ball_d       = 7.00;  // Вградена print-in-place сфера ф7.00 mm
pip_ball_clr     = 0.28;  // Радиална хлабина в сферичното гнездо (PETG/PLA без слепване)
pip_sock_od      = 11.00; // Външен диаметър на гнездото (1.72 mm стена по екватора)
pip_sock_bot     = 2.35;  // Симетрична полувисочина (-2.35 mm -> плоска основа ф5.19 mm за глава M3 ф5.4 mm, гърло ф6.35 -> устие ф6.95 mm)
pip_sock_top     = 2.35;  // Симетрична полувисочина (+2.35 mm -> идентично устие ф6.95 mm с 45° фаска от двете страни!)
pip_sock_h       = pip_sock_bot + pip_sock_top; // 4.70 mm (100% огледална симетрия!)
pip_bar_w        = 5.50;  // Ширина на свързващата греда между гнездата
pip_edge_c       = 0.50;  // Еднаква 45° външна фаска по всички горни и долни ръбове (1.52 mm плоска челна стена)
pip_rim_c        = 0.30;  // Симетрична 45° вътрешна фаска по двата ръба на гнездото (гърло ±2.05 mm ф6.35 -> устие ±2.35 mm ф6.95 mm)
pip_tip_c        = 0.35;  // 45° водеща фаска на върха на цилиндъра ф5.00 mm
pip_stem_d       = 5.00;  // Директен преход сфера ф7.00 -> цилиндър ф5.00 mm (без шийка; 1.10 mm стена около ф2.80, ±16.2° наклон)
pip_bore_d       = 2.80;  // Проходен отвор ф2.80 mm през цилиндъра и сферата (1.10 mm стена в цилиндъра)
pip_cbore_d      = 5.25;  // Външно разширение ф5.25 mm x 2.00 mm (за вече разпечатаната платформа!)
pip_cbore_depth  = 2.00;  // Дълбочина 2.00 mm в 4.00 mm ухо (остават 2.00 mm стена с отвор ф3.20 mm)
pip_stem_len     = 6.95;  // Обща дължина център сфера -> чело на цилиндъра ф5.00 mm
pip_ball_to_tab  = pip_stem_len - pip_cbore_depth; // 4.95 mm център сфера -> чело на ухото (2.60 mm пред гнездото)

/* [Дължини по центрове на сферите (от геометрията на 4-link окачването)] */
short_link_len   = norm([4.50, 37.00, 6.50]); // 37.835 mm (малка / долна щанга)
long_link_len    = norm([2.00, 51.50, 2.50]); // 51.599 mm (голяма / горна щанга)

// Достъп до параметрите от други файлове (Suspension and Chassis.scad и др.)
function pip_link_param(key) =
    let (t = [
        ["ball_d", pip_ball_d],
        ["ball_clr", pip_ball_clr],
        ["sock_od", pip_sock_od],
        ["sock_bot", pip_sock_bot],
        ["sock_top", pip_sock_top],
        ["sock_h", pip_sock_h],
        ["bar_w", pip_bar_w],
        ["edge_c", pip_edge_c],
        ["rim_c", pip_rim_c],
        ["tip_c", pip_tip_c],
        ["stem_d", pip_stem_d],
        ["bore_d", pip_bore_d],
        ["cbore_d", pip_cbore_d],
        ["cbore_depth", pip_cbore_depth],
        ["stem_len", pip_stem_len],
        ["ball_to_tab", pip_ball_to_tab],
        ["short_len", short_link_len],
        ["long_len", long_link_len]
    ], i = search([key], t)[0])
    assert(is_num(i), str("pip_link_param: непознат ключ ", key))
    t[i][1];


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if (link_view == 0) {
    translate([-8, 0, 0]) short_suspension_link_print();
    translate([ 8, 0, 0]) long_suspension_link_print();
}
else if (link_view == 1) {
    short_suspension_link_print();
}
else if (link_view == 2) {
    long_suspension_link_print();
}
else if (link_view == 3) {
    suspension_links_print_plate();
}


// ============================================================================
// МОДУЛИ ЗА ПЕРЕИЗПОЛЗВАНЕ
// ============================================================================

// Цилиндър с 45° фаски на двата края (за заоблени, безопасни ръбове на 4-link щангите)
module _pip_chamf_cyl(d, h, c = pip_edge_c, fn = 36) {
    cylinder(d1 = d - 2 * c, d2 = d, h = c, $fn = fn);
    translate([0, 0, c])
        cylinder(d = d, h = h - 2 * c, $fn = fn);
    translate([0, 0, h - c])
        cylinder(d1 = d, d2 = d - 2 * c, h = c, $fn = fn);
}

// Print-in-place 4-link носач с 2 вградени ябълковидни стави (100% СИМЕТРИЧЕН профил от двете страни!):
//   - Външно тяло: плоска греда 5.5 x 4.70 mm + 2 гнезда ф11.00 x 4.70 mm (±2.35 mm, напълно огледално симетрични!)
//     с еднакви 45° външни фаски 0.50 mm и 45° вътрешни фаски 0.30 mm по двата ръба на леглото ->
//     сферична кухина ф7.56 mm (0.28 mm хлабина), гърло ф6.35 mm (0.324 mm/страна задържащ праг!),
//     устие ф6.95 mm и плоска стена 1.52 mm от двете страни.
//   - Вътрешни вградени сфери (2 бр., отпечатани на място): сфера ф7.00 mm (плоска задна основа ф5.19 mm за глава M3 ф5.4 mm),
//     директен преход към цилиндър ф5.00 mm (до 6.95 mm, фаска 0.35 mm на върха) с проходен отвор ф2.80 mm.
//   - stem_dir = +1: цилиндрите ф5.0 mm сочат към +X; stem_dir = -1: сочат към -X.
module suspension_link(p1, p2, stem_dir = 1) {
    v       = p2 - p1;
    len     = norm(v);
    cav_d   = pip_ball_d + 2 * pip_ball_clr;           // 7.56 mm
    edge_c  = pip_edge_c;                              // 0.50 mm 45° външна фаска (1.52 mm плоска стена)
    tip_c   = pip_tip_c;                               // 0.35 mm водеща фаска на върха на цилиндъра ф5.00 mm
    z_thr   = pip_sock_bot - pip_rim_c;                // 2.05 mm (симетрично гърло)
    d_thr   = 2 * sqrt(pow(cav_d / 2, 2) - pow(z_thr, 2)); // 6.35 mm (0.324 mm/страна задържащ праг)
    d_mouth = d_thr + 2 * pip_rim_c;                   // 6.95 mm (45° фаска до челото ±2.35 mm)
    rot_y   = (stem_dir > 0) ? 90 : -90;

    if (len > 0.1) {
        // 1) ВЪНШНА ЩАНГА + 2 ГНЕЗДА (100% симетрични ±2.35 mm, външни фаски 0.50 mm и вътрешни 0.30 mm x 45°)
        difference() {
            union() {
                // Симетрична свързваща щанга 5.5 x 4.70 mm с 45° фаски от двете страни
                hull() {
                    translate(p1) rotate([0, rot_y, 0]) translate([0, 0, -pip_sock_bot])
                        _pip_chamf_cyl(d = pip_bar_w, h = pip_sock_h, c = edge_c, fn = 24);
                    translate(p2) rotate([0, rot_y, 0]) translate([0, 0, -pip_sock_bot])
                        _pip_chamf_cyl(d = pip_bar_w, h = pip_sock_h, c = edge_c, fn = 24);
                }
                // Две симетрични цилиндрични гнезда ф11.00 x 4.70 mm с 45° фаски от двете страни
                for (p = [p1, p2])
                    translate(p) rotate([0, rot_y, 0]) translate([0, 0, -pip_sock_bot])
                        _pip_chamf_cyl(d = pip_sock_od, h = pip_sock_h, c = edge_c, fn = 36);
            }
            // Чиста центрирана сферична кухина ф7.56 mm + симетрични 45° вътрешни фаски по двата ръба!
            for (p = [p1, p2])
                translate(p) {
                    sphere(d = cav_d, $fn = 36);
                    rotate([0, rot_y, 0]) {
                        // Симетрични 45° вътрешни фаски по двата ръба на гнездото (±2.05..±2.35 mm, +0.10 mm извън челото без Z-fighting)
                        for (sz = [-1, 1])
                            mirror([0, 0, sz < 0 ? 1 : 0])
                                translate([0, 0, z_thr])
                                    cylinder(d1 = d_thr, d2 = d_mouth + 0.20, h = pip_rim_c + 0.10, $fn = 36);
                        // Външна свободна зона само ИЗВЪН челото на гнездото (+2.40 mm), без да променя отвора!
                        translate([0, 0, pip_sock_top + 0.05])
                            cylinder(d = pip_stem_d + 1.2, h = pip_stem_len - pip_sock_top + 1.0, $fn = 36);
                    }
                }
        }

        // 2) ДВЕ ВГРАДЕНИ PRINT-IN-PLACE СФЕРИ ф7.0 mm + ЦИЛИНДЪР ф5.0 mm (6.95 mm) С ПРОХОДЕН ОТВОР ф2.80 mm
        for (p = [p1, p2])
            translate(p)
            difference() {
                union() {
                    // Сфера ф7.00 mm, срязана плоско наравно с дъното на гнездото (-pip_sock_bot -> ф5.19 mm основа за M3 глава ф5.4 mm)
                    intersection() {
                        sphere(d = pip_ball_d, $fn = 36);
                        rotate([0, rot_y, 0])
                            translate([0, 0, -pip_sock_bot])
                                cylinder(d = pip_ball_d + 2.0, h = pip_ball_d + 2.0, $fn = 36);
                    }
                    // Директен преход сфера ф7.00 mm -> цилиндър ф5.00 mm (до 6.95 mm, водеща фаска 0.35 mm на върха)
                    rotate([0, rot_y, 0]) {
                        cylinder(d = pip_stem_d, h = pip_stem_len - tip_c, $fn = 32);
                        translate([0, 0, pip_stem_len - tip_c])
                            cylinder(d1 = pip_stem_d, d2 = pip_stem_d - 2 * tip_c, h = tip_c, $fn = 32);
                    }
                }
                // Проходен отвор ф2.80 mm през цялата сфера и цилиндър + водеща фаска 0.35 mm x 45° на челото
                rotate([0, rot_y, 0]) {
                    translate([0, 0, -pip_sock_bot - 0.5])
                        cylinder(d = pip_bore_d, h = pip_sock_bot + pip_stem_len + 1.0, $fn = 24);
                    translate([0, 0, pip_stem_len - 0.35])
                        cylinder(d1 = pip_bore_d, d2 = pip_bore_d + 0.80, h = 0.40, $fn = 24);
                }
            }
    }
}

// Произволна щанга, легнала плоско на Z = 0 с цилиндрите ф5.00 mm нагоре (БЕЗ подпори)
module suspension_link_print(len, center = true) {
    translate([0, center ? -len / 2 : 0, pip_sock_bot])
    rotate([0, 90, 0])
        suspension_link([0, 0, 0], [0, len, 0], stem_dir = -1);
}

// Малка (долна) print-in-place щанга (37.84 mm по центрове)
module short_suspension_link_print(center = true) {
    suspension_link_print(short_link_len, center = center);
}

// Голяма (горна) print-in-place щанга (51.60 mm по центрове)
module long_suspension_link_print(center = true) {
    suspension_link_print(long_link_len, center = center);
}

// Пълен комплект за колата: 4x малки + 4x големи щанги (113.0 x 62.6 x 9.30 mm, Prusa Mini)
module suspension_links_print_plate() {
    for (i = [0 : 3])
        translate([-51 + i * 14, 0, 0])
            short_suspension_link_print(center = true);
    for (i = [0 : 3])
        translate([9 + i * 14, 0, 0])
            long_suspension_link_print(center = true);
}
