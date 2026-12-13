// Помощни щифтове с долна основа Ø8 mm, квадратно гнездо (диагонал 5 mm) и конусен преход към Ø3.8 mm
$fn = 96;

// --- ОСНОВНИ РАЗМЕРИ (в мм) ---
base_d         = 8.0;  // Външен диаметър на долната част
base_h         = 5.0;  // Височина на долната част с квадратното гнездо
pin_d          = 3.8;  // Диаметър на горния плътен щифт
pin_h          = 5.0;  // Височина на горната плътна част (Ø3.8 mm)
shoulder_w     = 1.5;  // Плосък челен праг на страна около Ø3.8 mm (Ø6.8 mm чело)
shoulder_d     = min(base_d, pin_d + 2 * shoulder_w); // 6.8 mm външен диаметър на прага
cone_h         = max(2.0, (base_d - shoulder_d) / 2); // 2.0 mm: конус Ø8.0 -> Ø6.8 (без подпори)

sq_diag        = 5.0;  // Номинален диагонал на квадратния отвор (страна 5 / sqrt(2) ≈ 3.54 mm)
sq_fit_clr     = 0.15; // PETG хлабина на стена в отвора (+0.30 mm по ширина за стегнато влизане на ръка)
sq_diag_eff    = sq_diag + 2 * sqrt(2) * sq_fit_clr; // ~5.42 mm диагонал с хлабината за PETG
sq_roof_45     = true; // Пирамидален таван в зоната на конуса (без плосък мост за чист печат)
sq_entry_chamf = 0.35; // Входна фаска 45° на устието при Z = 0 (срещу разплескване на първия слой)
tip_chamfer    = 0.35; // Фаска 45° на върха на щифта (0 = чист цилиндър)

// --- КВАДРАТЕН ВАЛ ---
shaft_len        = 116.0; // Дължина на квадратния вал (мм)
shaft_diag       = 5.0;   // Номинален диагонал на квадрата (страна 5 / sqrt(2) ≈ 3.54 мм)
shaft_edge_chamf = 0.30;  // Надлъжни 45° фаски по 4-те ръба (не заклинва в заоблените ъгли от дюзата и без разплескване долу)
shaft_end_chamf  = 0.45;  // Малки 45° фаски от двете страни на краищата (0 = без фаски)

// --- ПОДРЕДБА ЗА ПЕЧАТ ---
show_pins      = true; // true = показва 2-та щифта
show_shaft     = true; // true = показва квадратния вал 116 mm
pin_count      = 2;    // Брой щифтове
pin_spacing    = 16.0; // Разстояние между центровете (мм)
shaft_y_offset = 14.0; // Отместване на вала по Y (мм)

module square_socket_pin() {
    eps = 0.01;
    roof_h = sq_roof_45 ? min(cone_h, sq_diag_eff / 2) : 0;

    difference() {
        union() {
            // 1. Долна цилиндрична част (Z = 0 .. base_h)
            cylinder(h = base_h, d = base_d);

            // 2. Конусен преход Ø8.0 -> Ø6.8 mm (оставя плосък праг 1.5 mm на страна около Ø3.8 mm)
            translate([0, 0, base_h - eps])
                cylinder(h = cone_h + eps, d1 = base_d, d2 = shoulder_d);

            // 3. Горна плътна част Ø3.8 mm (Z = base_h + cone_h .. base_h + cone_h + pin_h)
            translate([0, 0, base_h + cone_h - eps]) {
                if (tip_chamfer > 0) {
                    cylinder(h = pin_h - tip_chamfer + eps, d = pin_d);
                    translate([0, 0, pin_h - tip_chamfer])
                        cylinder(h = tip_chamfer + eps, d1 = pin_d, d2 = pin_d - 2 * tip_chamfer);
                } else {
                    cylinder(h = pin_h + eps, d = pin_d);
                }
            }
        }

        // А) Квадратен отвор с хлабина за PETG (Z = 0 .. base_h)
        translate([0, 0, -eps])
            rotate([0, 0, 45])
                cylinder(h = base_h + eps, d = sq_diag_eff, $fn = 4);

        // Б) Пирамидален таван в зоната на конуса (оставя горния Ø3.8 mm щифт 100% плътен)
        if (roof_h > 0) {
            translate([0, 0, base_h - eps])
                rotate([0, 0, 45])
                    cylinder(h = roof_h + eps, d1 = sq_diag_eff, d2 = 0.01, $fn = 4);
        }

        // В) Входна 45° фаска на квадратния отвор при Z = 0
        if (sq_entry_chamf > 0) {
            translate([0, 0, -eps])
                rotate([0, 0, 45])
                    cylinder(
                        h  = sq_entry_chamf + eps,
                        d1 = sq_diag_eff + 2 * sqrt(2) * (sq_entry_chamf + eps),
                        d2 = sq_diag_eff,
                        $fn = 4
                    );
        }
    }
}

module chamfered_square_2d(side, ch) {
    h = side / 2;
    c = min(ch, h * 0.45);
    if (c > 0) {
        polygon([
            [-h + c, -h], [ h - c, -h],
            [ h, -h + c], [ h,  h - c],
            [ h - c,  h], [-h + c,  h],
            [-h,  h - c], [-h, -h + c]
        ]);
    } else {
        square([side, side], center = true);
    }
}

module square_shaft() {
    eps = 0.01;
    shaft_side = shaft_diag / sqrt(2);
    c_edge = (shaft_edge_chamf > 0) ? min(shaft_edge_chamf, shaft_side * 0.22) : 0;
    c_end  = (shaft_end_chamf > 0) ? min(shaft_end_chamf, shaft_side * 0.45) : 0;
    end_side = shaft_side - 2 * c_end;
    end_edge = max(0, c_edge - c_end * 0.5);

    translate([-shaft_len / 2, 0, shaft_side / 2])
    rotate([0, 90, 0])
        if (c_end > 0) {
            union() {
                // Входна 45° фаска отляво
                hull() {
                    linear_extrude(height = eps)
                        chamfered_square_2d(end_side, end_edge);
                    translate([0, 0, c_end])
                        linear_extrude(height = eps)
                            chamfered_square_2d(shaft_side, c_edge);
                }

                // Средна права част (с надлъжни фаски по 4-те ръба)
                translate([0, 0, c_end])
                    linear_extrude(height = shaft_len - 2 * c_end)
                        chamfered_square_2d(shaft_side, c_edge);

                // Входна 45° фаска отдясно
                hull() {
                    translate([0, 0, shaft_len - c_end - eps])
                        linear_extrude(height = eps)
                            chamfered_square_2d(shaft_side, c_edge);
                    translate([0, 0, shaft_len - eps])
                        linear_extrude(height = eps)
                            chamfered_square_2d(end_side, end_edge);
                }
            }
        } else {
            linear_extrude(height = shaft_len)
                chamfered_square_2d(shaft_side, c_edge);
        }
}

if (show_pins) {
    for (i = [0 : pin_count - 1]) {
        x_pos = (i - (pin_count - 1) / 2) * pin_spacing;
        translate([x_pos, 0, 0])
            square_socket_pin();
    }
}

if (show_shaft) {
    translate([0, shaft_y_offset, 0])
        square_shaft();
}
