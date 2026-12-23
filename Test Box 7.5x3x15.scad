// ============================================================================
// Тестов паралелепипед: 7.5 mm x 15.0 mm x 3.0 mm с 0.5 mm x 45° фаски на всеки ръб
// Поставен плоско на Z = 0 (височина 3.0 mm) за лесен 3D печат без подпори
// ============================================================================

width_x  = 7.5;   // mm
length_y = 15.0;  // mm
height_z = 3.0;   // mm
chamfer  = 0.5;   // mm (45° фаска на всички 12 ръба)

c = chamfer;
hull() {
    translate([c, c, 0]) cube([width_x - 2 * c, length_y - 2 * c, height_z]);
    translate([c, 0, c]) cube([width_x - 2 * c, length_y, height_z - 2 * c]);
    translate([0, c, c]) cube([width_x, length_y - 2 * c, height_z - 2 * c]);
}
