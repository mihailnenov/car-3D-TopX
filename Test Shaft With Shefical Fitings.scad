// ============================================================
// Пробна ябълковидна щанга (Ø7 мм сфери, 48.35 мм обща дължина)
// ============================================================

$fn = 120; // Гладкост на сферите и цилиндрите

// --- Зададени размери (мм) ---
total_length  = 48.35; // Обща дължина от край до край
center_dist   = 37.75; // Междуцентрово разстояние между сферите
ball_d        = 7.0;   // Диаметър на сферата

cyl_d         = 5.0;   // Диаметър на цилиндъра
cyl_len       = 5.0;   // Свободна дължина на цилиндъра извън сферата
hole_d        = 2.5;   // Отвор за навиване на резба M3
hole_through  = true;  // true = проходен отвор (по-лесно навиване + винтът армира шийката)

// --- Режим на печат ---
// "snap_fit"       -> Щангата и двете сфери отделно за щракване (ПРЕПОРЪЧИТЕЛНО)
// "print_in_place" -> Вградени сфери, принтирани сглобено наведнъж
mode = "print_in_place";

// --- Хлабини и геометрия на щангата ---
clearance_snap = 0.20; // Диаметрална хлабина за snap-fit (0.15=стегнато, 0.25=свободно)
clearance_pip  = 0.55; // Диаметрална хлабина за print-in-place (~0.275 мм радиално)

rod_h          = 4.6;  // Дебелина (височина) на щангата
bar_w          = 6.0;  // Ширина на свързващото рамо
ball_z_offset  = 2.9;  // Център на сферата спрямо дъното на щангата

// --- Изчислени стойности ---
eye_outer_r = (total_length - center_dist) / 2; // 5.30 мм (Ø10.60 мм)
ball_r      = ball_d / 2;
cyl_r       = cyl_d / 2;
z_join      = sqrt(ball_r * ball_r - cyl_r * cyl_r); // ~2.45 мм от центъра на сферата

clearance   = (mode == "snap_fit") ? clearance_snap : clearance_pip;
socket_r    = ball_r + clearance / 2;

// ============================================================
// МОДУЛИ
// ============================================================

module rod() {
    difference() {
        union() {
            // Двете външни гнезда
            for (sx = [-1, 1]) {
                translate([sx * center_dist / 2, 0, 0])
                    cylinder(h = rod_h, r = eye_outer_r);
            }
            // Свързваща греда
            translate([-center_dist / 2, -bar_w / 2, 0])
                cube([center_dist, bar_w, rod_h]);
        }

        // Сферични легла + входна фаска отгоре
        for (sx = [-1, 1]) {
            translate([sx * center_dist / 2, 0, ball_z_offset]) {
                sphere(r = socket_r);

                // 45° фаска на горния ръб за по-лесно щракване и по-голям ъгъл на наклон
                top_dist = rod_h - ball_z_offset;
                top_r    = sqrt(max(0.01, socket_r * socket_r - top_dist * top_dist));
                translate([0, 0, top_dist - 0.5])
                    cylinder(h = 0.6, r1 = top_r, r2 = top_r + 0.6);
            }
        }
    }
}

module ball_stud(upside_down = false) {
    cyl_top_z = z_join + cyl_len;

    if (upside_down) {
        // Цилиндърът лежи на плочата (Z=0), сферата е отгоре — без нужда от подпори
        translate([0, 0, cyl_top_z])
            rotate([180, 0, 0])
                ball_stud_geo(cyl_top_z);
    } else {
        // Сферата е долу, цилиндърът стърчи нагоре (за print-in-place)
        ball_stud_geo(cyl_top_z);
    }
}

module ball_stud_geo(cyl_top_z) {
    difference() {
        union() {
            sphere(r = ball_r);
            cylinder(h = cyl_top_z, r = cyl_r);
        }

        // Централен отвор Ø2.5 мм за резба M3
        if (hole_through) {
            translate([0, 0, -ball_r - 1])
                cylinder(h = ball_r + cyl_top_z + 2, d = hole_d);
        } else {
            translate([0, 0, -ball_r + 1.5])
                cylinder(h = ball_r + cyl_top_z, d = hole_d);
        }

        // Лека фаска на входа за по-лесно захващане на винта / метчика
        translate([0, 0, cyl_top_z - 0.4])
            cylinder(h = 0.5, d1 = hole_d, d2 = hole_d + 0.8);
    }
}

// ============================================================
// РАЗПОЛОЖЕНИЕ ЗА ПЕЧАТ
// ============================================================

if (mode == "snap_fit") {
    rod();

    // Двете сфери с цилиндрите, подредени до щангата
    for (sx = [-1, 1]) {
        translate([sx * 8, 12, 0])
            ball_stud(upside_down = true);
    }
} else if (mode == "print_in_place") {
    rod();

    // Вградените сфери вътре в гнездата (с плоско дъно на Z=0 за стабилен печат)
    intersection() {
        union() {
            for (sx = [-1, 1]) {
                translate([sx * center_dist / 2, 0, ball_z_offset])
                    ball_stud(upside_down = false);
            }
        }
        translate([-total_length, -20, 0])
            cube([total_length * 2, 40, 30]);
    }
}
