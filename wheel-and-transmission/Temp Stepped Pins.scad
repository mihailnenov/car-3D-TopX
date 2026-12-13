// Временни стъпаловидни щифтчета за сглобяване / тестване
$fn = 64;

// --- ОСНОВНИ РАЗМЕРИ (в мм) ---
thick_d     = 3.80; // Диаметър на дебелото стъпало
thick_h     = 4.5;  // Височина на дебелото стъпало
thin_d      = 2.4;  // Диаметър на тънкото стъпало
thin_h      = 2.0;  // Височина на тънкото стъпало
tip_chamfer = 0.0;  // По желание: малка фаска на върха на тънкото стъпало (0 = чист цилиндър)

// --- МАЛКА ВТУЛКА ---
sleeve_len     = 8.0;  // Дължина на втулката (мм)
sleeve_od      = 3.6;  // Външен диаметър (мм)
sleeve_id      = 2.8;  // Вътрешен диаметър (мм, стена 0.40 мм)
sleeve_chamfer = 0.30; // Външни фаски под 45° (при 0.40 мм стена оставя 0.10 мм чело, без остър ръб)

// --- ПОДРЕДБА ЗА ПЕЧАТ ---
show_pins    = true; // true = показва стъпаловидните щифтчета
pin_count    = 4;    // Брой щифтчета (4 бр. за по-добро охлаждане на слоевете и пълен комплект; 1 за единичен брой)
pin_cols     = 2;    // Колони в решетката
pin_spacing  = 10.0; // Разстояние между центровете (мм)
sleeve_count = 1;    // Брой втулки (0 = скрита)

module stepped_pin() {
    eps = 0.01; // Малко припокриване за чисто обединение без гранични артефакти

    union() {
        // Дебело стъпало (ляга плоско на плочата при Z = 0)
        cylinder(h = thick_h, d = thick_d);

        // Тънко стъпало отгоре
        if (tip_chamfer > 0) {
            translate([0, 0, thick_h - eps])
                cylinder(h = thin_h - tip_chamfer + eps, d = thin_d);
            translate([0, 0, thick_h + thin_h - tip_chamfer])
                cylinder(h = tip_chamfer, d1 = thin_d, d2 = thin_d - 2 * tip_chamfer);
        } else {
            translate([0, 0, thick_h - eps])
                cylinder(h = thin_h + eps, d = thin_d);
        }
    }
}

module small_sleeve() {
    eps = 0.01;
    wall = (sleeve_od - sleeve_id) / 2;
    c = min(sleeve_chamfer, max(0, wall - 0.05));

    difference() {
        union() {
            if (c > 0) {
                cylinder(h = c + eps, d1 = sleeve_od - 2 * c, d2 = sleeve_od);
                translate([0, 0, c])
                    cylinder(h = sleeve_len - 2 * c, d = sleeve_od);
                translate([0, 0, sleeve_len - c - eps])
                    cylinder(h = c + eps, d1 = sleeve_od, d2 = sleeve_od - 2 * c);
            } else {
                cylinder(h = sleeve_len, d = sleeve_od);
            }
        }

        translate([0, 0, -1])
            cylinder(h = sleeve_len + 2, d = sleeve_id);
    }
}

if (show_pins) {
    for (i = [0 : pin_count - 1]) {
        col = i % pin_cols;
        row = floor(i / pin_cols);
        translate([col * pin_spacing, row * pin_spacing, 0])
            stepped_pin();
    }
}

if (sleeve_count > 0) {
    for (i = [0 : sleeve_count - 1]) {
        translate([24, i * pin_spacing, 0])
            small_sleeve();
    }
}
