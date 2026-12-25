$fn = 64;
eps = 0.01;

// === Основни параметри (mm) ===
wall_t       = 3;    // Минимална дебелина на външните стени (горе, долу, отдясно)
left_w       = 7;    // Дължина на лявата секция (X = 0..7)
pocket_w     = 11;   // Точна ширина на вътрешния отвор (по X)
pocket_h     = 13;   // Точна височина на вътрешния отвор (по Z)
total_d      = 7;    // Ширина на скобата (по Y)
slot_h       = 3;    // Височина на прореза под горното рамо (при open_full_left = false)
edge_chamfer = 0.5;  // Размер на 45° фаска по всички ръбове (0 = без фаски)

// false = запазва се долният ляв блок (Z = 0..13) с прореза 3 mm отгоре;
// true  = чиста C-скоба, отворена отляво по цялата височина 13 mm.
open_full_left = false;

// === Вертикални отвори в лявата секция 7 x 7 mm ===
top_hole_d       = 3.2;  // Диаметър на горния проходен отвор (Z = 16..19)
top_csink_d      = 5.5;  // Външен диаметър на фаската в горната равнина (Z = 19)
top_csink_angle  = 90;   // Пълен ъгъл на конусната фаска (градуси)
bottom_hole_d    = 2.6;  // Диаметър на долния глух отвор
bottom_hole_wall = 2;    // Плътна стена под долния отвор (Z = 0..2)

// === Производни габарити ===
right_w = pocket_w + wall_t;          // 14 mm
total_w = left_w + right_w;           // 21 mm обща дължина по X
total_h = wall_t + pocket_h + wall_t; // 19 mm обща височина по Z
slot_z  = total_h - wall_t - slot_h;  // 13 mm

// Безопасна граница, за да не се припокриват фаските на 3 mm стени
assert(
    edge_chamfer >= 0 && 2 * edge_chamfer * sqrt(2) < min(wall_t, slot_h, total_d),
    "edge_chamfer е твърде голяма за текущата дебелина на стените/прореза!"
);

// === Помощни функции за точни 2D фаски и отместване навътре ===
function unit2(v) = v / norm(v);
function perp_in(t) = [-t[1], t[0]]; // Вътрешна нормала за CCW полигон в равнината (X, Z)

// Заменя всеки ъгъл на полигона с 45° фаска с катет d (външни и вътрешни ъгли)
function chamfer_2d(pts, d) =
    let(n = len(pts))
    [for (i = [0 : n - 1])
        let(
            p = pts[i],
            u_in  = unit2(p - pts[(i - 1 + n) % n]),
            u_out = unit2(pts[(i + 1) % n] - p)
        )
        for (q = [p - d * u_in, p + d * u_out]) q
    ];

// Отмества целия полигон перпендикулярно навътре с разстояние d (за фаските по Y = 0 и Y = total_d)
function inset_2d(pts, d) =
    let(m = len(pts))
    [for (i = [0 : m - 1])
        let(
            p     = pts[i],
            t1    = unit2(p - pts[(i - 1 + m) % m]),
            t2    = unit2(pts[(i + 1) % m] - p),
            n1    = perp_in(t1),
            n2    = perp_in(t2),
            denom = t1 * n2,
            s     = abs(denom) < 1e-9 ? 0 : d * (1 - n1 * n2) / denom
        )
        p + d * n1 + s * t1
    ];

function to_3d(pts2d, y) = [for (p = pts2d) [p[0], y, p[1]]];

module bracket_body(ch) {
    // CCW контур в равнината (X, Z)
    base_pts = open_full_left
        ? [
            [0, 0], [total_w, 0], [total_w, total_h], [0, total_h],
            [0, wall_t + pocket_h], [left_w + pocket_w, wall_t + pocket_h],
            [left_w + pocket_w, wall_t], [0, wall_t]
          ]
        : [
            [0, 0], [total_w, 0], [total_w, total_h], [0, total_h],
            [0, wall_t + pocket_h], [left_w + pocket_w, wall_t + pocket_h],
            [left_w + pocket_w, wall_t], [left_w, wall_t],
            [left_w, slot_z], [0, slot_z]
          ];

    if (ch <= 0) {
        translate([0, total_d, 0])
            rotate([90, 0, 0])
                linear_extrude(height = total_d, convexity = 10)
                    polygon(base_pts);
    } else {
        full_pts  = chamfer_2d(base_pts, ch);
        inset_pts = inset_2d(full_pts, ch);
        m         = len(full_pts);

        // Разделяне на челната и задната стена на изпъкнали части за чист F5/F6 рендер
        cap_polys = open_full_left
            ? [
                [4, 5, 6, 7, 8, 9, 10, 11],       // Горно рамо
                [3, 4, 11, 12],                    // Дясна стена
                [0, 1, 2, 3, 12, 13, 14, 15]       // Долно рамо
              ]
            : [
                [4, 5, 6, 7, 8, 9, 10, 11],       // Горно рамо
                [3, 4, 11, 12],                    // Дясна стена
                [0, 1, 2, 3, 12, 13, 14, 15],      // Долна стена
                [0, 15, 16, 17, 18, 19]            // Долен ляв блок
              ];

        points = concat(
            to_3d(inset_pts, 0),
            to_3d(full_pts, ch),
            to_3d(full_pts, total_d - ch),
            to_3d(inset_pts, total_d)
        );

        // Външните нормали сочат навън (CW гледано отвън по правилото на OpenSCAD)
        front_faces = [for (poly = cap_polys)
            [for (k = [len(poly) - 1 : -1 : 0]) poly[k]]
        ];
        back_faces = [for (poly = cap_polys)
            [for (idx = poly) 3 * m + idx]
        ];
        side_faces = [
            for (s = [0 : 2])
                for (i = [0 : m - 1])
                    let(j = (i + 1) % m)
                    [s * m + i, s * m + j, (s + 1) * m + j, (s + 1) * m + i]
        ];

        polyhedron(
            points    = points,
            faces     = concat(front_faces, back_faces, side_faces),
            convexity = 10
        );
    }
}

module bracket() {
    hole_x      = left_w / 2;               // 3.5 mm
    hole_y      = total_d / 2;              // 3.5 mm
    lower_top_z = open_full_left ? wall_t : slot_z;
    ch          = edge_chamfer;

    // Височина на конусната фаска: при Ø5.5, Ø3.2 и 90° -> 1.15 mm
    csink_slope = tan(top_csink_angle / 2);
    csink_h     = (top_csink_d - top_hole_d) / (2 * csink_slope);

    difference() {
        // 1. Основно тяло с 45° фаски по всички външни и вътрешни ръбове
        bracket_body(ch);

        // 2. Горен вертикален отвор Ø3.2 mm (през горното рамо 3 mm)
        translate([hole_x, hole_y, total_h - wall_t - eps])
            cylinder(h = wall_t + 2 * eps, d = top_hole_d);

        // 3. Конусна фаска 90° в горния отвор (от Ø3.2 до Ø5.5 при Z = 19)
        if (top_csink_d > top_hole_d) {
            translate([hole_x, hole_y, total_h - csink_h])
                cylinder(
                    h  = csink_h + eps,
                    d1 = top_hole_d,
                    d2 = top_csink_d + 2 * eps * csink_slope
                );
        }

        // 4. Долна фаска на горния отвор (при Z = 16, към прореза)
        if (ch > 0) {
            translate([hole_x, hole_y, total_h - wall_t - eps])
                cylinder(
                    h  = ch + eps,
                    d1 = top_hole_d + 2 * (ch + eps),
                    d2 = top_hole_d
                );
        }

        // 5. Долен глух отвор Ø2.6 mm (оставя 2 mm плътна стена отдолу)
        if (lower_top_z > bottom_hole_wall) {
            translate([hole_x, hole_y, bottom_hole_wall])
                cylinder(h = lower_top_z - bottom_hole_wall + eps, d = bottom_hole_d);

            // 6. Горна фаска на долния отвор (при входа откъм прореза)
            if (ch > 0) {
                hole_ch = min(ch, lower_top_z - bottom_hole_wall);
                translate([hole_x, hole_y, lower_top_z - hole_ch])
                    cylinder(
                        h  = hole_ch + eps,
                        d1 = bottom_hole_d,
                        d2 = bottom_hole_d + 2 * (hole_ch + eps)
                    );
            }
        }
    }
}

bracket();
