// ============================================================================
// ПРОТОТИП: КОРМИЛНО УПРАВЛЕНИЕ НА РАМАТА (CMS — CHASSIS-MOUNTED SERVO, MG90S)
// (БЕЗ ЗЪБНА РЕЙКА И ПИНЬОН — СЕРВО НАД ПРУЖИНИТЕ + ДЪЛГА ЩАНГА + СЪЕДИНИТЕЛНА ЩАНГА)
//
// Характеристики:
//   - Отделен файл за сравнение и тест (не променя останалите файлове).
//   - Сервото TowerPro MG90S е монтирано точно в ЦЕНТЪРА на предната напречна греда
//     (тялото на мотора е на X = -11.40..+11.40 mm, оста е на X = -5.40 mm, Z_flange = 51.0 mm ->
//     рамото сочи НАПРЕД (-Y) на Z = 35.30 mm, на цели +20.50 mm пред диференциала!).
//   - Захващане към надлъжните греди на рамата (X = ±51.65, Z = 51..59 mm, междуосие 103.30 mm)
//     с П-образни скоби и хоризонтални M3 болтове по средата на гредата (Z = 55.0 mm).
//   - Без рейка и пиньон: щанга (drag link, ~59.6 mm) от рамото
//     на сервото до десния шенкел + права съединителна щанга (tie rod, ~105.7 mm)
//     между двата шенкела. Двуконусни ("пясъчен часовник") отвори на дългата щанга
//     позволяват ±12° наклон при ход и усукване на пружините (< 0.36° bump-steer).
//   - Носачите на шенкелите влизат с плътен ф4.00 mm щифт (БЕЗ болтове и гайки).
//   - Предната стойка има плавна автомобилна дъга отпред (суперелипса до Y_ax = -44.0 mm)
//     с отворена радиаторна решетка в центъра и триъгълна фермена решетка в крилата.
//   - Всички 5 детайла се печатат 100% БЕЗ подпори (~114 x 83 mm за Prusa Mini 180x180).
//
// Локална координатна система: координати на ПРЕДНИЯ мост (Y_ax = Y_car + 105.0):
//   X = 0    : надлъжна ос на симетрия
//   Y_ax = 0 : ос на предния мост (-Y напред към бронята)
//   Z = 0    : земя (ос на колелата Z = 21.50, рама Z = 51..59 mm при статичен клиренс)
// ============================================================================

$fn = 120;

/* [Избор на изглед] */
// 0 = Пълна сглобка с анимация (завиване + ход на окачването + полупрозрачна рама/диф/шенкели)
// 1 = Плоча за 3D печат на всички 5 детайла (100% без подпори, за Prusa Mini 180x180)
// 2 = Само предната напречна греда-държач за MG90S (cms_servo_crossmember_print)
// 3 = Само правата съединителна щанга между шенкелите (cms_tie_rod_print)
// 4 = Само дългата щанга с двуконусни отвори (cms_drag_link_print)
// 5 = Само носачите с ф4.00 mm щифт за шенкелите (cms_knuckle_adapter_print — L и R)
cms_view           = 0;
steer_servo_deg    = 0;     // [-55 : 1 : 55] Ъгъл на сервото MG90S [deg]
bump_mm            = 0;     // [-2.0 : 0.25 : 3.5] Свиване на предните пружини (рамата слиза надолу)
show_servo_mockup  = true;  // Показва TowerPro MG90S в cms_view = 0
show_context_ghost = true;  // Показва полупрозрачни рама, венец Z=27 и шенкели за проверка на хлабини

/* [Синхронизация с модела на автомобила] */
cms_kp_x           = 57.915; // Ос на шенкелите от центъра
cms_arm_l          = 18.0;   // Дължина на рамото на шенкела (-Y)
cms_wheel_z        = 21.50;  // Височина на оста на колелото / отвора на рамото
cms_spring_span    = 84.50;  // Реално измерено разстояние между центровете на двете предни пружини
cms_tower_offset_x = 9.40;   // Отстояние ос пружина -> ос греда на обърнатите горни носачи
cms_rail_x         = cms_spring_span / 2 + cms_tower_offset_x; // 51.65 mm (греди X = ±49.15..±54.15 mm, междуосие 103.30 mm)
cms_rail_t         = 5.0;    // Дебелина на гредите
cms_rail_z0        = 51.0;   // Долен ръб на гредите при статичен клиренс
cms_rail_h         = 8.0;    // Височина на гредите (Z = 51.0..59.0 mm)
cms_rail_y_end     = -27.0;  // Преден край на надлъжните греди (Y_car = -132.0)

/* [Размери на TowerPro MG90S и позиция на рамата] */
mg_body_l          = 22.8;
mg_body_w          = 12.2;
mg_body_h          = 28.5;
mg_cut_clr_x       = 0.15;                               // Отвор по X = 23.10 mm (>= 22.8 mm, пази чист мост до овалите 26..28 mm)
mg_cut_clr         = 0.20;                               // Отвор по Y = 12.60 mm
mg_shaft_end_x     = 6.0;
mg_tab_l           = 32.3;
mg_tab_pitch_min   = 26.0;                               // Мин. междуосие на овалните отвори M2
mg_tab_pitch_max   = 28.0;                               // Макс. междуосие на овалните отвори M2
mg_tab_z_up        = 10.1;

cms_servo_x        = mg_shaft_end_x - mg_body_l / 2;     // -5.40 mm (тялото на мотора е точно в центъра X = 0!)
cms_servo_y        = -25.5;                              // Тяло Y_ax = -31.6..-19.4 (+1.90 пред дифа -17.5, +9.40 зад бронята -41.0)
cms_z_flange       = cms_rail_z0;                        // 51.00 mm (сервото се спуска отгоре върху плочата Z=48..51)
cms_z_horn         = cms_z_flange - mg_tab_z_up - 5.6;   // 35.30 mm (среда на фабричната кобиличка)
cms_horn_l         = 12.5;                               // Дължина на кобиличката, насочена НАПРЕД (-Y -> връх -5.4, -38.0, +20.5 mm от дифа!)

/* [Шенкелни носачи (ф4.00 mm щифт за набиване) и щанги] */
cms_pin_dx         = 5.05;                               // Вътрешно изместване -> ос X0 = ±52.865 mm (ръб -6.95, подравнен на -6.80)
cms_pin_y          = -26.00;                             // -8.00 mm пред отвора на шенкела (-18.0) -> чисто пред венеца Z=27!
cms_pin_d          = 3.80;                               // Диаметър на вертикалния щифт към щангите
cms_arm_pin_d      = 4.00;                               // Хоризонтален щифт 4.00 mm за плътно набиване в Shenkel.scad
cms_arm_pin_l      = 8.00;                               // Дължина (= 8.0 mm дебелина на рамото в Shenkel.scad)
cms_pin_z_bot      = 27.50;                              // Горна опора на щифта (+6.00 mm над оста на шенкела -> здрав плътен корпус + хоризонтална дълга щанга)

cms_tie_t          = 3.40;                               // Дебелина на съединителната щанга (Z = 27.70..31.10, център 29.40)
cms_tie_z          = 29.40;
cms_drag_collar_h  = 0.40;                               // Дистанционна шайба под дългата щанга на десния щифт
cms_drag_t         = 3.60;                               // Дебелина на дългата щанга (Z = 31.50..35.10, център 33.30)
cms_drag_z         = 33.30;
cms_pin_h_l        = 4.60;                               // Ляв щифт (Z = 27.50..32.10 mm) -> носи само tie rod
cms_pin_h_r        = 8.80;                               // Десен щифт (Z = 27.50..36.30 mm) -> носи tie rod + drag link

cms_tie_len        = 2 * (cms_kp_x - cms_pin_dx);        // 105.730 mm
cms_drag_len       = norm([
    (cms_kp_x - cms_pin_dx) - cms_servo_x,
    cms_pin_y - (cms_servo_y - cms_horn_l),
    cms_drag_z - cms_z_horn
]);                                                      // 59.522 mm


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if      (cms_view == 0) cms_steering_assembly(servo_deg = steer_servo_deg, dz_bump = bump_mm,
                                              show_servo = show_servo_mockup, show_ghost = show_context_ghost);
else if (cms_view == 1) cms_print_plate();
else if (cms_view == 2) cms_servo_crossmember_print();
else if (cms_view == 3) cms_tie_rod_print();
else if (cms_view == 4) cms_drag_link_print();
else if (cms_view == 5) {
    translate([-17, 0, 0]) cms_knuckle_adapter_print(side = -1);
    translate([ 17, 0, 0]) cms_knuckle_adapter_print(side =  1);
}


// ============================================================================
// ПОМОЩНА МАТЕМАТИКА: ТОЧНА 3D КИНЕМАТИКА (4-ЗВЕНЕН МЕХАНИЗЪМ + DRAG LINK)
// ============================================================================
function _cms_pin_xy(sx, th) = [
    sx * cms_kp_x - sx * cms_pin_dx * cos(th) + cms_pin_y * sin(th),
    sx * cms_pin_dx * sin(th) + cms_pin_y * cos(th)
];

function _cms_err_R(th, hx, hy, hz) =
    let (p = _cms_pin_xy(1, th))
    norm([p[0] - hx, p[1] - hy, cms_drag_z - hz]) - cms_drag_len;

function _cms_bisect_R(lo, hi, hx, hy, hz, n = 24) =
    n <= 0 ? (lo + hi) / 2 :
    let (mid = (lo + hi) / 2)
    (_cms_err_R(mid, hx, hy, hz) > 0)
        ? _cms_bisect_R(mid, hi, hx, hy, hz, n - 1)
        : _cms_bisect_R(lo, mid, hx, hy, hz, n - 1);

function _cms_solve_thR(phi_deg, dz = 0) =
    let (
        hx = cms_servo_x + cms_horn_l * sin(phi_deg),
        hy = cms_servo_y - cms_horn_l * cos(phi_deg),
        hz = cms_z_horn - dz
    )
    _cms_bisect_R(-45, 45, hx, hy, hz);

function _cms_err_L(thL, rx, ry) =
    let (p = _cms_pin_xy(-1, thL))
    norm([rx - p[0], ry - p[1]]) - cms_tie_len;

function _cms_bisect_L(lo, hi, rx, ry, n = 24) =
    n <= 0 ? (lo + hi) / 2 :
    let (mid = (lo + hi) / 2)
    (_cms_err_L(mid, rx, ry) < 0)
        ? _cms_bisect_L(mid, hi, rx, ry, n - 1)
        : _cms_bisect_L(lo, mid, rx, ry, n - 1);

function _cms_solve_thL(thR) =
    let (pR = _cms_pin_xy(1, thR))
    _cms_bisect_L(-45, 45, pR[0], pR[1]);

function _cms_err_phi(phi_deg, rx, ry, rz) =
    let (
        hx = cms_servo_x + cms_horn_l * sin(phi_deg),
        hy = cms_servo_y - cms_horn_l * cos(phi_deg)
    )
    norm([rx - hx, ry - hy, rz - cms_z_horn]) - cms_drag_len;

function _cms_bisect_phi(lo, hi, rx, ry, rz, n = 24) =
    n <= 0 ? (lo + hi) / 2 :
    let (mid = (lo + hi) / 2)
    (_cms_err_phi(mid, rx, ry, rz) > 0)
        ? _cms_bisect_phi(mid, hi, rx, ry, rz, n - 1)
        : _cms_bisect_phi(lo, mid, rx, ry, rz, n - 1);

function _cms_solve_servo_for_steer(steer_deg, susp_f = 0) =
    let (pR = _cms_pin_xy(1, steer_deg))
    _cms_bisect_phi(-80, 80, pR[0], pR[1], cms_drag_z + susp_f);

module _cms_m3_cs_hole(hole_d = 3.4, h = 2.5, cs_top_d = 5.5, cs_d = 1.45) {
    translate([0, 0, -0.5]) cylinder(d = hole_d, h = h + 1.0);
    translate([0, 0, h - cs_d]) cylinder(d1 = hole_d, d2 = cs_top_d + 0.15, h = cs_d + 0.10);
}


// ============================================================================
// ДЕТАЙЛ 1: ПРЕДНА НАПРЕЧНА ГРЕДА-ДЪРЖАЧ ЗА MG90S ОТГОРЕ НА РАМАТА (1 брой)
// Ляга ОТГОРЕ върху надлъжните греди (Z = 51..61 mm, изравнена с носачите на пружините на Z = 61 mm)
// и се стяга с M3x12 болтове по средата на релсата (Z = 55.0 mm).
// Отпред има закръглена дъга тип предница на кола (Y_ax = -44.0 mm) с отворена решетка.
// Принтира се С ГЛАВАТА НАДОЛУ на плоската горна страна (Z_car = 61.0 -> Z_print = 0), БЕЗ подпори.
// ============================================================================
module _cms_nose_2d(a, b, y0 = -27.0, y_back = -19.0, p = 2.4, steps = 72) {
    arc_pts = [
        for (i = [0 : steps])
            let (
                ang = 180 * (1 - i / steps),
                c   = cos(ang),
                s   = sin(ang),
                x   = a * (c >= 0 ? 1 : -1) * pow(max(0.0, abs(c)), 2 / p),
                y   = y0 - b * pow(max(0.0, abs(s)), 2 / p)
            )
            [x, y]
    ];
    polygon(concat([[-a, y_back]], arc_pts, [[a, y_back]]));
}

module cms_servo_crossmember() {
    rail_clr   = 0.10;                                   // +0.20 mm хлабина за греди 5.0 mm (слот 5.20 mm)
    wall_t     = 2.50;
    clamp_y0   = cms_rail_y_end;                         // -27.0 mm (равен с предния край на гредите)
    clamp_y1   = clamp_y0 + 12.90;                       // -14.10 mm (опира плътно в предната кула -14.0)
    clamp_len  = clamp_y1 - clamp_y0;                    // 12.90 mm
    top_z      = cms_rail_z0 + cms_rail_h + 2.0;         // 61.00 mm (изравнена с горните носачи на пружините!)
    deck_t     = 3.0;                                    // Горна плоча Z = 58.00..61.00 mm
    clamp_bot  = cms_rail_z0;                            // 51.00 mm (равен с долния ръб на гредите 51..59 mm)
    boss_bot   = cms_z_flange + 2.50;                    // 53.50 mm (ушите на MG90S лягат отдолу на Z=51.0..53.50)
    pinch_z    = cms_rail_z0 + cms_rail_h / 2;           // 55.00 mm (точно по средата на гредата 51..59 mm)
    pinch_y    = -21.50;                                 // Y_car = -126.50 mm (съвпада с отвора в полугредата!)

    cx_servo   = cms_servo_x + (-mg_shaft_end_x + mg_body_l / 2); // 0.00 mm (симетрично тяло в центъра!)
    cut_w      = mg_body_l + 2 * mg_cut_clr_x;           // 23.10 mm (>= 22.80 mm)
    cut_d      = mg_body_w + 2 * mg_cut_clr;             // 12.60 mm
    x_clamp_in = (cms_rail_x - cms_rail_t / 2 - rail_clr) - wall_t; // 46.55 mm
    x_nose_out = (cms_rail_x + cms_rail_t / 2 + rail_clr) + wall_t; // 56.75 mm
    nose_y0    = clamp_y0;                               // -27.00 mm (точно равен с челото на скобите — плавен тангенциален преход!)
    nose_b     = 17.0;                                   // Дъга до Y_ax = -44.00 mm (пред сервото)
    nose_y_bk  = -19.0;                                  // Заден ръб на плочата (+1.50 mm пред дифа -17.5)
    rim_w_x    = wall_t;                                 // 2.50 mm отстрани -> изравнен точно с външната стена на скобата (54.25 mm)!
    rim_w_y    = 3.50;                                   // 3.50 mm дебелина на предния кант в средата

    color("SteelBlue")
    difference() {
        union() {
            // А) Лява и дясна П-скоба около надлъжните греди на рамата (X = ±46.55..±56.75, Z = 51..61 mm)
            for (sx = [-1, 1]) {
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([x_clamp_in, clamp_y0, clamp_bot])
                        cube([x_nose_out - x_clamp_in, clamp_len, top_z - clamp_bot]);
            }

            // Б) Основна дъговидна горна плоча с отворена радиаторна + фермена решетка (Z = 58.00..61.00 mm)
            translate([0, 0, top_z - deck_t])
                linear_extrude(height = deck_t)
                    difference() {
                        _cms_nose_2d(a = x_nose_out, b = nose_b, y0 = nose_y0, y_back = nose_y_bk);

                        // 1. 4 предни радиаторни прореза пред сервото (X = ±4.2, ±12.6 mm)
                        for (cx = [-12.6, -4.2, 4.2, 12.6])
                            offset(r = 1.0)
                            offset(r = -1.0)
                                translate([cx - 2.90, -39.20])
                                    square([5.80, 5.40]);

                        // 2. Лява и дясна отворена решетка тип триъгълна ферма (Warren truss) в крилата
                        for (sx = [-1, 1])
                            mirror([sx < 0 ? 1 : 0, 0, 0])
                                offset(r = 1.2)
                                offset(r = -1.2)
                                    difference() {
                                        intersection() {
                                            _cms_nose_2d(a = x_nose_out - 3.80, b = nose_b - 3.80,
                                                         y0 = nose_y0, y_back = -22.20);
                                            translate([20.80, -45.0])
                                                square([44.20 - 20.80, 45.0 - 22.20]);
                                        }
                                        // Две диагонални оребряващи греди (ширина 2.60 mm) за коравина
                                        hull() {
                                            translate([19.0, -32.5]) circle(d = 2.60);
                                            translate([33.0, -21.5]) circle(d = 2.60);
                                        }
                                        hull() {
                                            translate([33.0, -21.5]) circle(d = 2.60);
                                            translate([45.5, -35.0]) circle(d = 2.60);
                                        }
                                    }
                    }

            // В) Повдигнат 3.0 mm скулптурен преден кант надолу (общо 6.0 mm преден борд, Z = 55.00..58.05 mm)
            translate([0, 0, top_z - deck_t - 3.0])
                linear_extrude(height = 3.05)
                    difference() {
                        _cms_nose_2d(a = x_nose_out, b = nose_b, y0 = nose_y0, y_back = nose_y0);
                        _cms_nose_2d(a = x_nose_out - rim_w_x, b = nose_b - rim_w_y, y0 = nose_y0, y_back = nose_y0 + 1.0);
                    }

            // Г) Задни усилващи ребра в лявото и дясното крило (X = ±18.5..±46.55, Z = 55.00..58.05 mm)
            for (sx = [-1, 1])
                mirror([sx < 0 ? 1 : 0, 0, 0])
                    translate([18.50, nose_y_bk - 2.50, top_z - deck_t - 3.0])
                        cube([x_clamp_in - 18.50 + 0.1, 2.50, 3.05]);

            // Д) Централна дистанционна основа под плочата за ушите на MG90S (Z = 53.50..58.05 mm)
            translate([-18.00, -32.80, boss_bot])
                cube([36.00, 13.80, (top_z - deck_t + 0.05) - boss_bot]);
        }

        // 1. Отворени отдолу П-канали за надлъжните греди (ширина 5.20 mm, Y = -27.00..-13.60 mm, БЕЗ изрязване на предната дъга!)
        for (sx = [-1, 1]) {
            x_slot_in  = cms_rail_x - cms_rail_t / 2 - rail_clr;
            x_slot_out = cms_rail_x + cms_rail_t / 2 + rail_clr;
            mirror([sx < 0 ? 1 : 0, 0, 0])
                translate([x_slot_in, clamp_y0, clamp_bot - 1.0])
                    cube([x_slot_out - x_slot_in, clamp_len + 0.5, cms_rail_h + 1.0]);
        }

        // 2. Стягащи хоризонтални отвори M3x12 през средата на гредите (Y = -21.5, Z = 55.0 mm)
        for (sx = [-1, 1]) {
            x_slot_in  = cms_rail_x - cms_rail_t / 2 - rail_clr;
            x_slot_out = cms_rail_x + cms_rail_t / 2 + rail_clr;
            mirror([sx < 0 ? 1 : 0, 0, 0]) {
                // Външна стена: проходен ф3.4 + скрита фаска отвън
                translate([x_slot_out - 0.1, pinch_y, pinch_z])
                rotate([0, 90, 0])
                    _cms_m3_cs_hole(hole_d = 3.4, h = wall_t + 0.1);
                // Вътрешна стена: отвор ф2.65 за нарязване на резба M3
                translate([x_slot_in - wall_t - 0.5, pinch_y, pinch_z])
                rotate([0, 90, 0])
                    cylinder(d = 2.65, h = wall_t + 1.0);
            }
        }

        // 3. Правоъгълен отвор за тялото на TowerPro MG90S (23.10 x 12.60 mm -> >= 22.8 mm)
        translate([cx_servo - cut_w / 2, cms_servo_y - cut_d / 2, boss_bot - 0.5])
            cube([cut_w, cut_d, (top_z - boss_bot) + 1.0]);

        // 4. 2x овални монтажни отвора ф2.1 mm за винтовете M2 (междуосие 26.0..28.0 mm)
        for (sx = [-1, 1])
            translate([0, 0, boss_bot - 0.5])
                linear_extrude(height = (top_z - boss_bot) + 1.0)
                    hull() {
                        translate([cx_servo + sx * (mg_tab_pitch_min / 2), cms_servo_y]) circle(d = 2.1);
                        translate([cx_servo + sx * (mg_tab_pitch_max / 2), cms_servo_y]) circle(d = 2.1);
                    }
    }
}

module cms_servo_crossmember_print() {
    z_top = cms_rail_z0 + cms_rail_h + 2.0; // 61.00 mm
    y_mid = (-44.00 + -14.10) / 2;          // -29.05 mm (дълбочина 29.90 mm)
    translate([0, y_mid, z_top])
    rotate([180, 0, 0])
        cms_servo_crossmember();
}


// ============================================================================
// ДЕТАЙЛ 2: ПРАВА СЪЕДИНИТЕЛНА ЩАНГА МЕЖДУ ДВАТА ШЕНКЕЛА (TIE ROD, 1 брой)
// Дължина по центрове 105.730 mm, отвори ф4.15 mm за щифтовете ф3.80 mm.
// Принтира се плоска на Z = 0, БЕЗ подпори.
// ============================================================================
module cms_tie_rod(len = cms_tie_len) {
    color("Orange")
    difference() {
        linear_extrude(height = cms_tie_t)
            hull() {
                circle(d = 7.6);
                translate([len, 0]) circle(d = 7.6);
            }
        for (px = [0, len])
            translate([px, 0, -0.5])
                cylinder(d = cms_pin_d + 0.35, h = cms_tie_t + 1.0);
    }
}

module cms_tie_rod_print() {
    translate([-cms_tie_len / 2, 0, 0])
        cms_tie_rod();
}


// ============================================================================
// ДЕТАЙЛ 3: ДЪЛГА ЩАНГА ОТ СЕРВОТО ДО ДЕСНИЯ ШЕНКЕЛ (DRAG LINK, 1 брой)
// Дължина по центрове 59.522 mm. Двата отвора са с двуконусно разширение ("пясъчен
// часовник" 45° отгоре и отдолу), за да поемат ±12° наклон при ход на пружините
// БЕЗ сферични ябълковидни болтове и БЕЗ заклинване!
// Към шенкела: отвор ф4.15 + долна дистанционна шайба 0.40 mm над tie rod.
// Към сервото: отвор ф2.20 за винт M2x6 в кобиличката на MG90S.
// Принтира се обърната наопъки (дистанционната шайба 0.40 mm отгоре), БЕЗ подпори.
// ============================================================================
module _cms_hourglass_bore(waist_d = 4.15, h = 3.60, waist_band = 0.80, cone_flare = 1.40) {
    flare_h = (h - waist_band) / 2;
    translate([0, 0, -0.1])
        cylinder(d1 = waist_d + cone_flare, d2 = waist_d, h = flare_h + 0.1);
    translate([0, 0, flare_h - 0.05])
        cylinder(d = waist_d, h = waist_band + 0.10);
    translate([0, 0, h - flare_h])
        cylinder(d1 = waist_d, d2 = waist_d + cone_flare, h = flare_h + 0.1);
}

module cms_drag_link(len = cms_drag_len) {
    color("Gold")
    difference() {
        union() {
            linear_extrude(height = cms_drag_t)
                hull() {
                    circle(d = 6.4);
                    translate([len, 0]) circle(d = 7.6);
                }
            // Вградена дистанционна шайба 0.40 mm под окото към десния шенкел
            translate([len, 0, -cms_drag_collar_h])
                cylinder(d = 6.2, h = cms_drag_collar_h + 0.05);
        }

        // Отвор към рамото на MG90S (ф2.20 mm за винт M2 + двуконусен просвет)
        _cms_hourglass_bore(waist_d = 2.20, h = cms_drag_t, waist_band = 0.80, cone_flare = 1.40);

        // Отвор към десния шенкел (ф4.15 mm + двуконусен просвет)
        translate([len, 0, 0])
            _cms_hourglass_bore(waist_d = cms_pin_d + 0.35, h = cms_drag_t, waist_band = 0.80, cone_flare = 1.40);
        translate([len, 0, -cms_drag_collar_h - 0.1])
            cylinder(d = cms_pin_d + 0.35 + 1.40, h = cms_drag_collar_h + 0.15);
    }
}

module cms_drag_link_print() {
    translate([-cms_drag_len / 2, 0, cms_drag_t])
    rotate([180, 0, 0])
        cms_drag_link();
}


// ============================================================================
// ДЕТАЙЛ 4 & 5: МОНОЛИТНИ НОСАЧИ ЗА ШЕНКЕЛА С ПЪЛЕН П-ОБХВАТ И ф4.00 mm ЩИФТ (L и R)
// Обхващат целия профил на рамото в Shenkel.scad (8.0 mm ширина, стена 2.40 mm) и се
// сливат в едно цяло с масивния преден блок под вертикалния щифт ф3.80 mm (с 45° корен).
// Принтират се легнали на вътрешната си плоска стена (X_local = -6.80 -> Z_print = 0), БЕЗ подпори.
// Локални координати (side = 1 -> ДЕСЕН): (0, 0, 0) е отворът ф4.0 на Shenkel.scad (Z_car = 21.50).
// ============================================================================
// Точен 2D профил на рамото на Shenkel.scad в равнината на rotate([0, 90, 0]) (x_2d = -Z_local, y_2d = Y_local)
module _cms_knuckle_arm_2d(r_off = 0) {
    offset(r = r_off)
    hull() {
        circle(d = 8.0);
        translate([0, cms_arm_l]) circle(d = 22.0);
    }
}

// Външен контур на плътния П-обхват около шенкела (равномерна стена 2.40 mm, изрязан отгоре за просвет на tie rod при ±35°)
module _cms_adapter_sleeve_2d(sleeve_clr, sleeve_wall, y_back, deck_z) {
    y_ramp0 = -1.60;
    intersection() {
        _cms_knuckle_arm_2d(r_off = sleeve_clr + sleeve_wall);
        polygon([
            [-deck_z, -15.0],
            [ 12.0,   -15.0],
            [ 12.0,   y_back],
            [ -9.50,  y_back],
            [ -9.50,  y_ramp0 + (9.50 - deck_z) / 1.2],
            [-deck_z, y_ramp0]
        ]);
    }
}

// Монолитен обединен профил: П-обхват + масивен скосен преден нос под вертикалния щифт (плосък горен дек до Y=-10.80)
module _cms_adapter_body_2d(sleeve_clr, sleeve_wall, y_back, deck_z, nose_y_front) {
    union() {
        _cms_adapter_sleeve_2d(sleeve_clr, sleeve_wall, y_back, deck_z);
        hull() {
            // Задна котва в цялата височина на П-обхвата
            intersection() {
                _cms_adapter_sleeve_2d(sleeve_clr, sleeve_wall, y_back, deck_z);
                translate([-deck_z, -15.0]) square([20.0, 15.0 - 1.60]);
            }
            // Горен преден ръб: плосък дек на Z_local = deck_z (+5.70) чак до Y = -10.80 (+0.90 mm пред щифта!)
            translate([-(deck_z - 0.60), nose_y_front + 0.60])
                circle(r = 0.60);
            // Долен преден ръб на носа (4.0 mm висок при върха, прелива диагонално до долната стена на шенкела)
            translate([-(deck_z - 4.00) - 1.50, nose_y_front + 1.50])
                circle(r = 1.50);
        }
    }
}

module cms_knuckle_adapter(side = 1) {
    arm_in_x     = -4.0;
    arm_out_x    =  4.0;
    bed_x        = -6.80;
    nose_x_max   = -1.30;                                // 5.50 mm широк преден блок (+1.85 mm отвъд +X ръба на щифта -3.15)
    nose_y_front = -11.40;                               // +1.50 mm пред -Y ръба на щифта (-9.90)
    y_back       =  2.50;                                // Обхваща шенкела до Y=+2.50 (механичен клин по наклона 22.9°)
    sleeve_clr   =  0.18;                                // Стегната хлабина около Shenkel.scad без луфт
    sleeve_wall  =  2.40;                                // Плътни 2.40 mm стени на П-обхвата
    pin_base_z   = cms_pin_z_bot - cms_wheel_z;          // +6.00 mm (Z_car = 27.50)
    deck_z       = pin_base_z - 0.30;                    // +5.70 mm (плосък дек + 0.50 mm 45° конусна фаска в корена на щифта)
    pin_local_x  = -cms_pin_dx;                          // -5.05 mm (X0 = ±52.865 mm)
    pin_local_y  = cms_pin_y - (-cms_arm_l);             // -8.00 mm пред отвора на шенкела
    pin_h        = side > 0 ? cms_pin_h_r : cms_pin_h_l;
    arm_chamf    = 0.50;
    pin_chamf    = 0.45;
    fillet_h     = 0.50;                                 // 45° конусен преход ф4.80 -> ф3.80 в корена (Z_local = 5.70..6.20)

    mirror([side < 0 ? 1 : 0, 0, 0])
    color("DarkCyan")
    difference() {
        union() {
            // Основно монолитно тяло + П-обхват + вертикален щифт, с изрязано легло за рамото на шенкела
            difference() {
                intersection() {
                    translate([bed_x, -20, -15])
                        cube([30, 35, 45]);

                    union() {
                        // А) Монолитна вътрешна стена + масивен скосен преден блок под щифта (X = -6.80..-1.30, 5.50 mm)
                        translate([bed_x, 0, 0])
                        rotate([0, 90, 0])
                            linear_extrude(height = nose_x_max - bed_x)
                                _cms_adapter_body_2d(sleeve_clr, sleeve_wall, y_back, deck_z, nose_y_front);

                        // Б) Пълноширочинен П-обхват около рамото на шенкела (X = -6.80..+4.00, покрива целите 8.0 mm!)
                        translate([bed_x, 0, 0])
                        rotate([0, 90, 0])
                            linear_extrude(height = arm_out_x - bed_x)
                                _cms_adapter_sleeve_2d(sleeve_clr, sleeve_wall, y_back, deck_z);

                        // В) Плавно 3D диагонално ребро, сливащо предния блок (X=-1.30) с челото на П-обхвата (X=+4.00)
                        //    (стеснява се нагоре по Z_print -> 0° надвес, 100% без подпори!)
                        hull() {
                            translate([nose_x_max - 0.1, 0, 0])
                            rotate([0, 90, 0])
                                linear_extrude(height = 0.1)
                                    intersection() {
                                        _cms_adapter_body_2d(sleeve_clr, sleeve_wall, y_back, deck_z, nose_y_front);
                                        translate([-deck_z, -9.80]) square([20.0, 9.80 - 1.60]);
                                    }
                            translate([arm_out_x - 0.1, 0, 0])
                            rotate([0, 90, 0])
                                linear_extrude(height = 0.1)
                                    intersection() {
                                        _cms_adapter_sleeve_2d(sleeve_clr, sleeve_wall, y_back, deck_z);
                                        translate([-deck_z, -7.00]) square([20.0, 7.00 - 1.60]);
                                    }
                        }

                        // Г) Вертикален щифт ф3.80 mm с вкоренена основа + 45° конусен преход ф4.80->ф3.80 в корена
                        translate([pin_local_x, pin_local_y, deck_z - 0.50]) {
                            cylinder(d = cms_pin_d + 2 * fillet_h, h = 0.50);
                            translate([0, 0, 0.50])
                                cylinder(d1 = cms_pin_d + 2 * fillet_h, d2 = cms_pin_d, h = fillet_h);
                            translate([0, 0, 0.50])
                                cylinder(d = cms_pin_d, h = (pin_base_z - deck_z) + pin_h - pin_chamf);
                            translate([0, 0, 0.50 + (pin_base_z - deck_z) + pin_h - pin_chamf])
                                cylinder(d1 = cms_pin_d, d2 = cms_pin_d - 2 * pin_chamf, h = pin_chamf);
                        }
                    }
                }

                // Точен джоб за рамото на Shenkel.scad (само за X >= -4.00 -> оставя 2.80 mm плътна вътрешна стена)
                translate([arm_in_x, 0, 0])
                rotate([0, 90, 0])
                    linear_extrude(height = arm_out_x - arm_in_x + 1.0)
                        _cms_knuckle_arm_2d(r_off = sleeve_clr);
            }

            // Д) Плътен щифт ф4.00 x 8.00 mm (добавен СЛЕД джоба, вкоренен 1.0 mm във вътрешната стена)
            translate([arm_in_x - 1.0, 0, 0])
            rotate([0, 90, 0]) {
                cylinder(d = cms_arm_pin_d, h = cms_arm_pin_l - arm_chamf + 1.0);
                translate([0, 0, cms_arm_pin_l - arm_chamf + 1.0])
                    cylinder(d1 = cms_arm_pin_d, d2 = cms_arm_pin_d - 2 * arm_chamf, h = arm_chamf);
            }
        }

        // Отвор ф1.30 mm на 1.2 mm под върха на щифта за осигурителен тел/филамент (вертикален при печат!)
        translate([bed_x - 1.0, pin_local_y, pin_base_z + pin_h - 1.20])
        rotate([0, 90, 0])
            cylinder(d = 1.30, h = 10.0);
    }
}

module cms_knuckle_adapter_print(side = 1) {
    translate([0, 4.45, 6.80])
    rotate([0, side < 0 ? 90 : -90, 0])
        cms_knuckle_adapter(side = side);
}


// ============================================================================
// ВИЗУАЛЕН МОДЕЛ НА TOWERPRO MG90S + КОНТЕКСТ (РАМА, ДИФ, ШЕНКЕЛИ)
// ============================================================================
module _cms_mg90s_mockup() {
    cx_servo = -mg_shaft_end_x + mg_body_l / 2;
    translate([cms_servo_x, cms_servo_y, cms_z_flange]) {
        color("DimGray", 0.80) {
            translate([cx_servo - mg_body_l / 2, -mg_body_w / 2, -mg_tab_z_up])
                cube([mg_body_l, mg_body_w, mg_body_h]);
            translate([cx_servo - mg_tab_l / 2, -mg_body_w / 2, 0])
                cube([mg_tab_l, mg_body_w, 2.5]);
        }
        color("Silver") {
            translate([0, 0, -mg_tab_z_up - 3.6]) cylinder(d = 11.8, h = 3.7);
            translate([0, 0, -mg_tab_z_up - 7.1]) cylinder(d = 4.9,  h = 3.6);
        }
    }
}

module _cms_mg90s_horn() {
    color("WhiteSmoke")
    translate([0, 0, -mg_tab_z_up - 5.6 - 1.0])
        linear_extrude(height = 2.0)
            hull() {
                circle(d = 7.0);
                translate([0, -cms_horn_l]) circle(d = 3.6);
            }
}

module _cms_context_ghosts(thL = 0, thR = 0, dz_bump = 0) {
    // 1. Полупрозрачна предна част от надлъжните греди на рамата (движат се с dz_bump!)
    color("LightSteelBlue", 0.30)
    translate([0, 0, -dz_bump])
    for (sx = [-1, 1])
        difference() {
            translate([sx * cms_rail_x - cms_rail_t / 2, cms_rail_y_end, cms_rail_z0])
                cube([cms_rail_t, 45.0, cms_rail_h]);
            translate([sx * cms_rail_x, (cms_rail_y_end + -16.0) / 2, cms_rail_z0 + cms_rail_h / 2])
            rotate([0, 90, 0])
                cylinder(d = 3.4, h = cms_rail_t + 2.0, center = true);
        }

    // 2. Обвивка на предния коронен венец Z=27 (на моста, неподвижен спрямо земята)
    color("Goldenrod", 0.22)
    translate([-17.5, 0, 36.155])
    rotate([0, 90, 0])
        cylinder(d = 35.0, h = 35.0);

    // 3. Опростени предни шенкели за визуална проверка на Акерман завиването
    for (pair = [[-1, thL], [1, thR]]) {
        sx = pair[0];
        th = pair[1];
        color("SlateGray", 0.30)
        translate([sx * cms_kp_x, 0, cms_wheel_z])
        rotate([0, 0, -th])
            union() {
                rotate([0, 90, 0]) cylinder(d = 22.0, h = 8.0, center = true);
                hull() {
                    rotate([0, 90, 0]) cylinder(d = 22.0, h = 8.0, center = true);
                    translate([0, -cms_arm_l, 0])
                        rotate([0, 90, 0]) cylinder(d = 8.0, h = 8.0, center = true);
                }
            }
    }
}


// ============================================================================
// ПЪЛНА 3D СГЛОБКА С ТОЧНА КИНЕМАТИКА (ЗАВИВАНЕ + ХОД НА ПРУЖИНИТЕ)
// ============================================================================
module cms_steering_assembly(servo_deg = 0, dz_bump = 0, show_servo = true, show_ghost = true) {
    thR = _cms_solve_thR(servo_deg, dz_bump);
    thL = _cms_solve_thL(thR);

    hx = cms_servo_x + cms_horn_l * sin(servo_deg);
    hy = cms_servo_y - cms_horn_l * cos(servo_deg);
    hz = cms_z_horn - dz_bump;

    pL = _cms_pin_xy(-1, thL);
    pR = _cms_pin_xy( 1, thR);

    if (show_ghost)
        _cms_context_ghosts(thL = thL, thR = thR, dz_bump = dz_bump);

    // 1. Всичко закрепено за рамата се мести вертикално с -dz_bump
    translate([0, 0, -dz_bump]) {
        cms_servo_crossmember();
        if (show_servo)
            _cms_mg90s_mockup();
        translate([cms_servo_x, cms_servo_y, cms_z_flange])
        rotate([0, 0, servo_deg])
            _cms_mg90s_horn();
    }

    // 2. Двата шенкелни носача на предния мост
    for (pair = [[-1, thL], [1, thR]]) {
        sx = pair[0];
        th = pair[1];
        kx = sx * cms_kp_x - cms_arm_l * sin(th);
        ky = -cms_arm_l * cos(th);
        translate([kx, ky, cms_wheel_z])
        rotate([0, 0, -th])
            cms_knuckle_adapter(side = sx);
    }

    // 3. Съединителна щанга (tie rod) между двата щифта
    tie_ang = atan2(pR[1] - pL[1], pR[0] - pL[0]);
    translate([pL[0], pL[1], cms_tie_z - cms_tie_t / 2])
    rotate([0, 0, tie_ang])
        cms_tie_rod(len = norm([pR[0] - pL[0], pR[1] - pL[1]]));

    // 4. Дълга наклонена щанга (drag link) в 3D от кобиличката до десния щифт
    dvec  = [pR[0] - hx, pR[1] - hy, cms_drag_z - hz];
    dyaw  = atan2(dvec[1], dvec[0]);
    dpitch = -atan2(dvec[2], norm([dvec[0], dvec[1]]));
    translate([hx, hy, hz])
    rotate([0, 0, dyaw])
    rotate([0, dpitch, 0])
    translate([0, 0, -cms_drag_t / 2])
        cms_drag_link(len = norm(dvec));
}


// ============================================================================
// ИНТЕГРАЦИЯ КЪМ "Suspension and Chassis.scad" И "Car Assembled Model.scad"
// ============================================================================
module cms_axle_steering_hardware(steer = 0) {
    pL = _cms_pin_xy(-1, steer);
    pR = _cms_pin_xy( 1, steer);

    for (sx = [-1, 1]) {
        kx = sx * cms_kp_x - cms_arm_l * sin(steer);
        ky = -cms_arm_l * cos(steer);
        translate([kx, ky, cms_wheel_z])
        rotate([0, 0, -steer])
            cms_knuckle_adapter(side = sx);
    }

    tie_ang = atan2(pR[1] - pL[1], pR[0] - pL[0]);
    translate([pL[0], pL[1], cms_tie_z - cms_tie_t / 2])
    rotate([0, 0, tie_ang])
        cms_tie_rod(len = norm([pR[0] - pL[0], pR[1] - pL[1]]));
}

module cms_chassis_steering_hardware(steer = 0, susp_f = 0, show_servo = true) {
    phi = _cms_solve_servo_for_steer(steer, susp_f);
    hx  = cms_servo_x + cms_horn_l * sin(phi);
    hy  = cms_servo_y - cms_horn_l * cos(phi);
    hz  = cms_z_horn;
    pR  = _cms_pin_xy(1, steer);

    cms_servo_crossmember();
    if (show_servo)
        _cms_mg90s_mockup();
    translate([cms_servo_x, cms_servo_y, cms_z_flange])
    rotate([0, 0, phi])
        _cms_mg90s_horn();

    dvec   = [pR[0] - hx, pR[1] - hy, (cms_drag_z + susp_f) - hz];
    dyaw   = atan2(dvec[1], dvec[0]);
    dpitch = -atan2(dvec[2], norm([dvec[0], dvec[1]]));
    translate([hx, hy, hz])
    rotate([0, 0, dyaw])
    rotate([0, dpitch, 0])
    translate([0, 0, -cms_drag_t / 2])
        cms_drag_link(len = norm(dvec));
}


// ============================================================================
// ПЛОЧА ЗА 3D ПЕЧАТ: ВСИЧКИ 5 ДЕТАЙЛА (~114 x 84 mm, БЕЗ ПОДПОРИ, ЗА PRUSA MINI)
// ============================================================================
module cms_print_plate() {
    // Ред 1 (Y = +30): Предна дъговидна стойка с решетка за MG90S (113.5 x 29.9 mm)
    translate([0, 30, 0]) cms_servo_crossmember_print();

    // Ред 2 (Y = +3): Съединителна щанга между шенкелите (113.3 x 7.6 mm)
    translate([0, 3, 0]) cms_tie_rod_print();

    // Ред 3 (Y = -13): Щанга от сервото до десния шенкел с двуконусни отвори (66.6 x 7.6 mm)
    translate([0, -13, 0]) cms_drag_link_print();

    // Ред 4 (Y = -32): Два монолитни носача с П-обхват и ф4 mm щифт (L = 18.8 x 13.9, R = 23.0 x 13.9 mm)
    translate([-20, -32, 0]) cms_knuckle_adapter_print(side = -1);
    translate([ 20, -32, 0]) cms_knuckle_adapter_print(side =  1);
}
