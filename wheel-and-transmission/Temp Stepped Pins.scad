// Временни стъпаловидни щифтчета за сглобяване / тестване
$fn = 64;

// --- ОСНОВНИ РАЗМЕРИ (в мм) ---
thick_d     = 3.80; // Диаметър на дебелото стъпало
thick_h     = 4.5;  // Височина на дебелото стъпало
thin_d      = 2.4;  // Диаметър на тънкото стъпало
thin_h      = 2.0;  // Височина на тънкото стъпало
tip_chamfer = 0.0;  // По желание: малка фаска на върха на тънкото стъпало (0 = чист цилиндър)

// --- ПОДРЕДБА ЗА ПЕЧАТ ---
pin_count   = 4;    // Брой щифтчета (4 бр. за по-добро охлаждане на слоевете и пълен комплект; 1 за единичен брой)
pin_cols    = 2;    // Колони в решетката
pin_spacing = 10.0; // Разстояние между центровете (мм)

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

for (i = [0 : pin_count - 1]) {
    col = i % pin_cols;
    row = floor(i / pin_cols);
    translate([col * pin_spacing, row * pin_spacing, 0])
        stepped_pin();
}
