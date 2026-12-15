// ============================================================================
// МОНОЛИТНА КОРМИЛНА РЕЙКА ЗА ПРЕДЕН МОСТ СЪС СЕРВО TOWERPRO MG90S
// (1-ЧАСТЕН ДЪРЖАЧ НА МОТОРА + ЛЕГЛО ТИП "ЛЯСТОВИЧА ОПАШКА", m = 1.25, Z = 14)
//
// Характеристики:
//   - ЕДНА ЦЯЛА МОНОЛИТНА КОНСТРУКЦИЯ (steering_housing_1pc) обединява:
//       * Монтажа към предните два M3 отвора на моста (X = ±25.40, Y = -21.00)
//       * Водещо легло тип 45° "лястовича опашка" за плъзгане на рейката
//       * Отворен отпред държач за серво TowerPro MG90S (22.8 x 12.2 x 28.5 mm)
//   - Монтира се САМО с 2 винта M3x10 отгоре (напълно свободен достъп с отвертка).
//   - Рейката (5.60 mm висока по цялата си дължина) е ЕДНА ЦЯЛА с два предни
//     U-образни прореза — вкарва се плъзгащо отстрани в леглото, след което
//     при монтаж ляга директно отгоре върху двата вертикални щифта (БЕЗ отделни
//     кормилни щанги!). Двата носача на шенкелите имат плътен 4.00 mm щифт за
//     плътно набиване БЕЗ болтове и гайки.
//   - Задвижва се от пиньон Z=14 с вкопано гнездо за фабричната кобиличка на
//     MG90S (ход ±13.0 mm -> ~24-26° Акерман, 0 bump-steer).
//   - Всички 5 детайла се печатат 100% БЕЗ подпори (събират се в ~115 x 78 mm
//     на Prusa Mini 180 x 180 mm).
// ============================================================================

$fn = 72;

/* [Избор на изглед] */
// 0 = Пълна сглобка на кормилната рейка + серво MG90S (анимация със steer_deg)
// 1 = Плоча за 3D печат на всички 5 детайла (100% без подпори, за Prusa Mini 180x180)
// 2 = Само монолитния държач + легло за рейката (steering_housing_1pc_print)
// 3 = Само едночастната плъзгаща се зъбна рейка (steering_rack_print)
// 4 = Само пиньон Z=14 с гнездо за кобиличка MG90S (steering_pinion_z14_print)
// 5 = Вътрешни носачи с 4 mm щифт за шенкелите (knuckle_inboard_pin_print — L и R огледални)
steer_view        = 0;
steer_deg         = 0;     // [-30 : 1 : 30] Ъгъл на завиване (за преглед на хода)
show_servo_mockup = true;  // Показва визуален модел на TowerPro MG90S в steer_view = 0

/* [Синхронизация с предния мост ("Defential Stand Bottom.scad" и "Shenkel.scad")] */
sr_kp_x       = 57.915; // Оста на пантата на шенкела от центъра
sr_arm_l      = 18.0;   // Дължина на рамото на шенкела (-Y)
sr_wheel_z    = 21.50;  // Височина на оста на колелото / рамото на шенкела
sr_ear_x      = 25.40;  // Предни M3 уши на централната плоча
sr_ear_y      = -21.00;
sr_ear_top_z  = 16.00;  // Горна повърхност на централната плоча (6.50 + 9.50)

/* [Зъбна предавка рейка–пиньон (PETG модул m = 1.25 mm)] */
sr_m          = 1.25;
sr_z          = 14;                         // Брой зъби на пиньона (Rp = 8.75 mm, OD = 20.0 mm)
sr_alpha      = 20;                         // Профилен ъгъл [deg]
sr_rp         = sr_m * sr_z / 2;            // 8.75 mm делителен радиус
sr_backlash   = 0.15;                       // PETG хлабина в зацепването [mm]
sr_tooth_h    = 5.60;                       // Еднаква височина на рейката по цялата дължина
sr_rack_teeth = 15;                         // 15 зъба

/* [Легло "лястовича опашка" и позиции Y / Z в координатите на предния мост] */
sr_y_back_face = -14.90;                         // Задна плоска стена (+1.98 mm до венец Z=27, +0.70 до MR128 стойки)
sr_back_wall_t = 2.20;                           // Дебелина на задната стена
sr_y_dt_back   = sr_y_back_face - sr_back_wall_t;// -17.10 mm (дъно на лястовичата опашка)
sr_dt_depth    = 1.20;                           // Дълбочина на канала (Z_print = 2.20..3.40 mm)
sr_dt_lip      = 1.20;                           // 45° заклинващи прагове отгоре и отдолу (без подпори!)
sr_dt_clr      = 0.20;                           // PETG плъзгаща хлабина в канала на опашката
sr_y_dt_front  = sr_y_dt_back - sr_dt_depth;     // -18.30 mm (предно устие на леглото)

sr_y_rack_back = sr_y_dt_back - sr_dt_clr;       // -17.30 mm (гръб на опашката на рейката)
sr_y_rack_neck = sr_y_dt_front - sr_dt_clr;      // -18.50 mm (преден ръб на шийката на рейката)
sr_spine_t     = 2.60;                           // Носещ гръб пред шийката до корена на зъбите
sr_y_rack_root = sr_y_rack_neck - sr_spine_t;    // -21.10 mm
sr_y_pitch     = sr_y_rack_root - 1.25 * sr_m;   // -22.6625 mm (делителна права на рейката)
sr_y_rack_tip  = sr_y_pitch - 1.0 * sr_m;        // -23.9125 mm
sr_y_shaft     = sr_y_pitch - sr_rp;             // -31.4125 mm (ос на сервото MG90S, X = 0)

sr_z_base_bot   = sr_ear_top_z;                  // 16.00 mm (ляга на предните уши)
sr_z_groove_bot = 18.50;                         // Долен ръб на канала (2.50 mm долна стена)
sr_z_groove_top = sr_z_groove_bot + 6.00;        // 24.50 mm (6.00 mm висок канал за 5.60 mm рейка)
sr_z_roof_top   = 27.50;                         // 3.00 mm горна стена над канала
sr_z_flange     = 35.50;                         // Горна опорна плоча за ушите на TowerPro MG90S
sr_z_rack_bot   = sr_z_groove_bot + sr_dt_clr;   // 18.70 mm (+0.20 mm долна хлабина)
sr_z_rack_top   = sr_z_rack_bot + sr_tooth_h;    // 24.30 mm (+0.20 mm горна хлабина)

/* [Едночастна прорязана рейка и носачи с 4 mm щифт (без болтове и без щанги)] */
sr_pin_dx      = 5.05;                           // Вътрешно изместване -> ос на прореза X0 = ±52.865 mm (ръб -6.95, подравнен плоско на -6.80!)
sr_pin_y       = -31.00;                         // Позиция на вертикалния щифт по Y (-13.00 mm пред отвора на шенкела -> чисто от рамо/стена/броня)
sr_pin_d       = 3.80;                           // Диаметър на вертикалния щифт към U-прореза на рейката
sr_pin_z_bot   = 18.50;                          // Горна повърхност на долната греда (0.20 mm под дъното на рейката 18.70)
sr_pin_h       = 7.20;                           // Височина на щифта (Z_car = 18.50..25.70 mm -> стърчи +1.40 mm над рейката 24.30)
sr_arm_pin_d   = 4.00;                           // Хоризонтален щифт 4.00 mm за плътно набиване в шенкела (БЕЗ болт и гайка)
sr_arm_pin_l   = 8.00;                           // Дължина на щифта (= 8.0 mm дебелина на рамото в Shenkel.scad)
sr_slot_x0     = sr_kp_x - sr_pin_dx;            // 52.865 mm (център на левия/десния U-прорез при прав ход)
sr_slot_w      = sr_pin_d + 0.35;                // 4.15 mm (PETG хлабина за плъзгане на ф3.80 щифта)
sr_prong_t     = 2.50;                           // Дебелина на стените на U-вилката
sr_fork_half_x = sr_slot_w / 2 + sr_prong_t;     // 4.575 mm
sr_fork_cy_f   = -32.00;                         // Център на предния полукръг на U-прореза (външен ръб -36.575 mm)
sr_fork_y_back = -24.10;                         // Отворен заден край на рогата (+1.60 mm зад щифта при макс. ход; чисто пред шийката -18.50)

/* [Размери на TowerPro MG90S (22.8 x 12.2 x 28.5 mm)] */
mg_body_l      = 22.8;
mg_body_w      = 12.2;
mg_body_h      = 28.5;
mg_cut_clr     = 0.20;                           // +0.40 mm обща хлабина в правоъгълния отвор
mg_shaft_end_x = 6.0;                            // Разстояние от късия край на тялото до оста на шлица
mg_tab_l       = 32.3;
mg_tab_pitch   = 27.4;                           // Междуосие на отворите за монтаж в ушите (±13.7 mm)
mg_tab_z_up    = 10.1;                           // От челото на редуктора до долната страна на ушите


// ============================================================================
// ГЛАВНО УПРАВЛЕНИЕ НА ИЗГЛЕДИТЕ
// ============================================================================
if      (steer_view == 0) front_steering_assembly(steer = steer_deg, show_servo = show_servo_mockup);
else if (steer_view == 1) front_steering_print_plate();
else if (steer_view == 2) steering_housing_1pc_print();
else if (steer_view == 3) steering_rack_print();
else if (steer_view == 4) steering_pinion_z14_print();
else if (steer_view == 5) {
    translate([-14, 0, 0]) knuckle_inboard_pin_print(side = -1);
    translate([ 14, 0, 0]) knuckle_inboard_pin_print(side =  1);
}


// ============================================================================
// ПОМОЩНА МАТЕМАТИКА: ТОЧЕН ЕВОЛВЕНТЕН ПИНЬОН Z=14 + ЗЪБНА РЕЙКА m=1.25
// ============================================================================
function _sr_inv(a) = tan(a) - a * PI / 180;

module _sr_involute_pinion_2d(z = sr_z, m = sr_m, alpha = sr_alpha, backlash = sr_backlash) {
    rp    = m * z / 2;
    rb    = rp * cos(alpha);
    ra    = rp + m;
    rf    = rp - 1.25 * m;
    r_inv = max(rb, rf);
    psi_p = (PI * m / 2 - backlash) / (2 * rp) + _sr_inv(alpha);
    steps = 10;

    union() {
        circle(r = rf + 0.05);
        for (i = [0 : z - 1]) {
            ang0 = 90 + i * 360 / z; // Зъб #0 сочи точно към +Y (в падината на рейката при X=0)
            pts_r = [
                for (k = [0 : steps])
                    let (
                        r   = r_inv + (ra - r_inv) * k / steps,
                        phi = acos(min(1, rb / r)),
                        th  = (psi_p - _sr_inv(phi)) * 180 / PI
                    )
                    [r * cos(ang0 - th), r * sin(ang0 - th)]
            ];
            pts_l = [
                for (k = [steps : -1 : 0])
                    let (
                        r   = r_inv + (ra - r_inv) * k / steps,
                        phi = acos(min(1, rb / r)),
                        th  = (psi_p - _sr_inv(phi)) * 180 / PI
                    )
                    [r * cos(ang0 + th), r * sin(ang0 + th)]
            ];
            root_th = (pts_r[0][0] != 0 || pts_r[0][1] != 0)
                ? let (phi0 = acos(min(1, rb / r_inv))) (psi_p - _sr_inv(phi0)) * 180 / PI : 0;
            polygon(concat(
                [[(rf - 0.1) * cos(ang0 - root_th), (rf - 0.1) * sin(ang0 - root_th)]],
                pts_r,
                pts_l,
                [[(rf - 0.1) * cos(ang0 + root_th), (rf - 0.1) * sin(ang0 + root_th)]]
            ));
        }
    }
}

module _sr_rack_2d(n_teeth = sr_rack_teeth, m = sr_m, alpha = sr_alpha, backlash = sr_backlash) {
    pitch   = PI * m;
    half_t  = (pitch / 2 - backlash) / 2;
    add_h   = m;
    ded_h   = 1.25 * m;
    dx_tip  = add_h * tan(alpha);
    dx_root = ded_h * tan(alpha);
    half_n  = (n_teeth - 1) / 2;
    span_x  = (half_n + 1.0) * pitch;

    union() {
        // Носещ гръб от шийката (-18.50) до основата на зъбите (-21.10)
        translate([-span_x, sr_y_rack_root])
            square([2 * span_x, sr_y_rack_neck - sr_y_rack_root + 0.05]);

        for (i = [-half_n : 1 : half_n]) {
            cx = (i + 0.5) * pitch;
            if (abs(cx) <= 27.5)
                polygon([
                    [cx - (half_t + dx_root), sr_y_rack_root + 0.05],
                    [cx - (half_t - dx_tip),  sr_y_rack_tip],
                    [cx + (half_t - dx_tip),  sr_y_rack_tip],
                    [cx + (half_t + dx_root), sr_y_rack_root + 0.05]
                ]);
        }
    }
}

module _sr_m3_cs_hole(hole_d = 3.4, h = 3.0, cs_top_d = 5.5, cs_d = 1.65) {
    translate([0, 0, -0.5]) cylinder(d = hole_d, h = h + 1.0);
    translate([0, 0, h - cs_d]) cylinder(d1 = hole_d, d2 = cs_top_d + 0.15, h = cs_d + 0.10);
}


// ============================================================================
// ДЕТАЙЛ 1: ЕДНОЧАСТЕН МОНОЛИТЕН ДЪРЖАЧ (МОТОР + 45° ЛЕГЛО ЗА РЕЙКАТА)
// Монтира се САМО с 2 винта M3x10 на предните уши (X=±25.4, Y=-21.0, Z=16.0).
// Принтира се на плоската си задна стена (Y = -14.90 -> Z_print = 0), БЕЗ подпори.
// ============================================================================
module steering_housing_1pc() {
    body_half_x = 19.5;                          // Оставя ±5.90 mm чист достъп за отвертка над X=±25.4 и +1.30 mm до щангата при макс. ход!
    cx_servo    = -mg_shaft_end_x + mg_body_l / 2; // +5.40 mm
    cut_w       = mg_body_l + 2 * mg_cut_clr;    // 23.20 mm
    cut_d       = mg_body_w + 2 * mg_cut_clr;    // 12.60 mm
    shelf_t     = 3.0;                           // Дебелина на горния рафт за MG90S (Z = 32.50..35.50)
    shelf_y_min = sr_y_shaft - cut_d / 2 - 1.2;  // -38.91 mm
    ear_wing_h  = 2.50;                          // Дебелина на монтажните уши (Z = 16.00..18.50 mm -> +0.20 mm чисто под рейката!)

    color("SteelBlue")
    difference() {
        union() {
            // А) Основен блок с 45° легло тип "лястовича опашка" (Z = 16.00..27.50, X = -19.5..+19.5)
            // Задна плоска стена лежи на Y = -14.90; каналът се отваря на -Y (към пиньона)
            translate([-body_half_x, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = 2 * body_half_x)
                    polygon([
                        [-sr_y_back_face, sr_z_base_bot],
                        [-sr_y_dt_front,  sr_z_base_bot],
                        [-sr_y_dt_front,  sr_z_groove_bot + sr_dt_lip],
                        [-sr_y_dt_back,   sr_z_groove_bot],
                        [-sr_y_dt_back,   sr_z_groove_top],
                        [-sr_y_dt_front,  sr_z_groove_top - sr_dt_lip],
                        [-sr_y_dt_front,  sr_z_roof_top],
                        [-sr_y_back_face, sr_z_roof_top]
                    ]);

            // Б) Задна носеща стена нагоре до рафта на сервото (Y = -14.90..-17.50, Z = 27.00..35.50)
            translate([-body_half_x, sr_y_back_face - 2.6, sr_z_roof_top - 0.5])
                cube([2 * body_half_x, 2.6, sr_z_flange - (sr_z_roof_top - 0.5)]);

            // В) Две странични усилващи ребра от леглото до серво-рафта (X = ±16.5..±19.5)
            for (sx = [-1, 1]) {
                x0 = sx > 0 ? body_half_x - 3.0 : -body_half_x;
                translate([x0, sr_y_shaft + cut_d / 2, sr_z_roof_top - 0.5])
                    cube([3.0, sr_y_back_face - (sr_y_shaft + cut_d / 2), sr_z_flange - (sr_z_roof_top - 0.5)]);
            }

            // Г) Горен рафт за TowerPro MG90S (Z = 32.50..35.50, отворен отпред -> БЕЗ подпори!)
            translate([0, 0, sr_z_flange - shelf_t])
            linear_extrude(height = shelf_t)
                difference() {
                    union() {
                        // Задна плоча зад сервото (надясно плавен скос от X=19.5 при Y=-14.9 до X=22.4 за 0 надвеси при печат)
                        polygon([
                            [-body_half_x, sr_y_back_face],
                            [ body_half_x, sr_y_back_face],
                            [ 22.40,       sr_y_shaft + cut_d / 2],
                            [-body_half_x, sr_y_shaft + cut_d / 2]
                        ]);

                        // Ляво и дясно рамо за ушите на MG90S (отворени отпред -Y)
                        translate([-12.5, shelf_y_min])
                            square([6.30, (sr_y_shaft + cut_d / 2) - shelf_y_min + 0.5]);
                        translate([cx_servo + cut_w / 2, shelf_y_min])
                            square([5.40, (sr_y_shaft + cut_d / 2) - shelf_y_min + 0.5]);

                        // Плавна връзка от рамената към страничните ребра
                        for (sx = [-1, 1])
                            hull() {
                                translate([sx > 0 ? body_half_x - 3.0 : -body_half_x, sr_y_shaft + cut_d / 2])
                                    square([3.0, 4.0]);
                                translate([sx > 0 ? cx_servo + cut_w / 2 : -12.5, sr_y_shaft - 3.0])
                                    square([4.0, cut_d / 2 + 3.0]);
                            }
                    }
                    // П-образен отворен отпред прорез за тялото на MG90S (23.20 x 12.60 mm)
                    translate([cx_servo - cut_w / 2, shelf_y_min - 1.0])
                        square([cut_w, (sr_y_shaft + cut_d / 2) - (shelf_y_min - 1.0)]);
                }

            // Д) Две монтажни уши към централната плоча (X = ±25.40, Y = -21.00, Z = 16.00..19.00)
            // Излизат директно от задната плоска стена Y = -14.90, за да лягат изцяло на Z_print = 0 без подпори!
            for (sx = [-1, 1])
                translate([0, 0, sr_z_base_bot])
                linear_extrude(height = ear_wing_h)
                    hull() {
                        translate([sx * sr_ear_x, sr_ear_y]) circle(d = 10.0);
                        translate([sx * (body_half_x - 3.0), sr_y_back_face - 2.5]) circle(d = 5.0);
                        translate([sx * (body_half_x - 3.0), sr_ear_y]) circle(d = 9.0);
                    }
        }

        // 1. 2x проходни отвора ф3.4 mm със скрита фаска за болтовете M3x10 към предните уши на стойката
        for (sx = [-1, 1])
            translate([sx * sr_ear_x, sr_ear_y, sr_z_base_bot])
                _sr_m3_cs_hole(hole_d = 3.4, h = ear_wing_h, cs_top_d = 5.5, cs_d = 1.45);

        // 2. 2x Монтажни отвора ф2.1 mm за винтовете M2 в ушите на TowerPro MG90S
        for (sx = [-1, 1])
            translate([cx_servo + sx * (mg_tab_pitch / 2), sr_y_shaft, sr_z_flange - shelf_t - 0.5])
                cylinder(d = 2.1, h = shelf_t + 1.0);
    }
}

module steering_housing_1pc_print() {
    y_mid_z = (sr_z_base_bot + sr_z_flange) / 2; // 25.75 mm
    translate([0, -y_mid_z, -sr_y_back_face])
    rotate([-90, 0, 0])
        steering_housing_1pc();
}


// ============================================================================
// ДЕТАЙЛ 2: ЕДНОЧАСТНА ПЛЪЗГАЩА СЕ ЗЪБНА РЕЙКА С U-ПРОРЕЗИ (1 брой, Z=18.70..24.30 mm)
// Еднаква дебелина 5.60 mm по цялата дължина и изцяло пред Y=-18.50 -> плъзга се
// през леглото от всяка страна и ляга отгоре върху вертикалните щифтове на носачите!
// Принтира се плоска отдолу (Z_car = 18.70 -> Z = 0), БЕЗ подпори.
// ============================================================================
module steering_rack() {
    dt_lip_r = sr_dt_lip; // 1.20 mm (45° скосяване на езика, съвпадащо с канала)
    color("MediumSeaGreen")
    union() {
        // А) Зъбна част + носещ гръб (X = -29.5..+29.5, Z = 18.70..24.30 mm)
        translate([0, 0, sr_z_rack_bot])
            linear_extrude(height = sr_tooth_h)
                _sr_rack_2d();

        // Б) Пълнодължинна 45° "лястовича опашка" отзад (Y = -18.50..-17.30, X = -30.0..+30.0)
        translate([-30.0, 0, 0])
        rotate([90, 0, 90])
            linear_extrude(height = 60.0)
                polygon([
                    [-sr_y_rack_neck + 0.05, sr_z_rack_bot + dt_lip_r],
                    [-sr_y_rack_back,        sr_z_rack_bot],
                    [-sr_y_rack_back,        sr_z_rack_top],
                    [-sr_y_rack_neck + 0.05, sr_z_rack_top - dt_lip_r]
                ]);

        // В) Едночастни преходни рамена + U-образни прорязани вилки (X0 = ±52.865 mm, 5.60 mm високи)
        translate([0, 0, sr_z_rack_bot])
            linear_extrude(height = sr_tooth_h)
                difference() {
                    union() {
                        for (sx = [-1, 1]) {
                            // Диагонално преходно рамо от гърба на рейката към вътрешно-предната страна на вилката
                            hull() {
                                translate([sx * 28.0, sr_y_rack_neck - 2.20])
                                    circle(d = 4.40);
                                translate([sx * (sr_slot_x0 - sr_fork_half_x + 2.20), sr_fork_cy_f])
                                    circle(d = 4.40);
                            }

                            // Допълнително оребряване към вътрешното рогче на вилката
                            hull() {
                                translate([sx * (sr_slot_x0 - sr_fork_half_x + 1.25), sr_fork_cy_f])
                                    circle(d = sr_prong_t);
                                translate([sx * (sr_slot_x0 - sr_fork_half_x + 1.25), sr_fork_y_back - sr_prong_t / 2])
                                    circle(d = sr_prong_t);
                            }

                            // Предна полукръгла основа на U-вилката
                            translate([sx * sr_slot_x0, sr_fork_cy_f])
                                circle(r = sr_fork_half_x);

                            // Ляво и дясно рогче на U-прореза със заоблени върхове на Y = sr_fork_y_back
                            for (ps = [-1, 1])
                                hull() {
                                    translate([sx * sr_slot_x0 + ps * (sr_slot_w / 2 + sr_prong_t / 2), sr_fork_cy_f])
                                        circle(d = sr_prong_t);
                                    translate([sx * sr_slot_x0 + ps * (sr_slot_w / 2 + sr_prong_t / 2), sr_fork_y_back - sr_prong_t / 2])
                                        circle(d = sr_prong_t);
                                }
                        }
                    }

                    // Изрязване на двата отворени отзад U-прореза (ширина 4.15 mm)
                    for (sx = [-1, 1]) {
                        translate([sx * sr_slot_x0, sr_fork_cy_f])
                            circle(d = sr_slot_w);
                        translate([sx * sr_slot_x0 - sr_slot_w / 2, sr_fork_cy_f])
                            square([sr_slot_w, sr_fork_y_back - sr_fork_cy_f + 2.0]);
                    }
                }
    }
}

module steering_rack_print() {
    y_min = sr_fork_cy_f - sr_fork_half_x; // -36.575 mm
    y_max = sr_y_rack_back;                // -17.300 mm
    y_mid = (y_min + y_max) / 2;           // -26.9375 mm
    translate([0, -y_mid, -sr_z_rack_bot])
        steering_rack();
}


// ============================================================================
// ДЕТАЙЛ 3: ЗАДВИЖВАЩ ПИНЬОН Z=14 С ГНЕЗДО ЗА КОБИЛИЧКА MG90S (1 брой)
// Принтира се със зъбите надолу (Z = 0..7.80 mm), БЕЗ подпори.
// ============================================================================
module steering_pinion_z14() {
    hub_h     = 2.20;
    hub_d     = 16.0;
    total_h   = sr_tooth_h + hub_h; // 7.80 mm
    horn_boss = 7.20;               // Диаметър на главината на фабричната кобиличка MG90S
    horn_arm1 = 4.90;
    horn_arm2 = 3.60;
    horn_len  = 15.0;
    slot_d    = 2.10;

    color("Crimson")
    difference() {
        union() {
            linear_extrude(height = sr_tooth_h)
                _sr_involute_pinion_2d();

            translate([0, 0, sr_tooth_h - 0.05])
                cylinder(d = hub_d, h = hub_h + 0.05);
        }

        // А) Вкопано гнездо отгоре за фабричната бяла кобиличка на TowerPro MG90S
        translate([0, 0, total_h - slot_d])
            cylinder(d = horn_boss, h = slot_d + 0.5);
        translate([0, 0, total_h - slot_d])
            linear_extrude(height = slot_d + 0.5)
                hull() {
                    circle(d = horn_arm1);
                    translate([horn_len, 0]) circle(d = horn_arm2);
                }

        // Б) Централен проходен отвор ф2.6 mm за винта към шлица + достъп за отвертка отдолу
        translate([0, 0, -0.5])
            cylinder(d = 4.6, h = total_h - slot_d - 1.2);
        translate([0, 0, -0.5])
            cylinder(d = 2.6, h = total_h + 1.0);
    }
}

module steering_pinion_z14_print() {
    steering_pinion_z14();
}


// ============================================================================
// ДЕТАЙЛ 4 & 5: ВЪТРЕШЕН НОСАЧ С 4 mm ЩИФТ ЗА НАБИВАНЕ В ШЕНКЕЛА (L и R огледални)
// Монтира се БЕЗ болт и гайка — хоризонталният щифт ф4.00 x 8.00 mm влиза много плътно
// в отвора ф4.0 на рамото на шенкела, а горната и долната челюст фиксират завъртането.
// Предният вертикален щифт ф3.80 mm (Z_car = 18.50..25.70) влиза в U-прореза на рейката.
// Принтира се легнал на вътрешната си плоска стена (X_local = -6.80 -> Z_print = 0), БЕЗ подпори:
//   - Хоризонталният щифт ф4.00 mm стърчи вертикално нагоре (Z_print = 2.80..10.80 mm)
//   - Предният щифт ф3.80 mm лежи хоризонтално на плочата (Z_print = 0.00..3.65 mm -> макс. здравина!)
// Локални координати (side = 1 -> ДЕСЕН шенкел): (0, 0, 0) е отворът ф4.0 на рамото (Z_car = 21.50).
// ============================================================================
module knuckle_inboard_pin(side = 1) {
    arm_in_x    = -4.0;                              // Вътрешното лице на рамото (X = 53.915 за десен)
    bed_x       = -6.80;                             // Външна плоска стена (става Z_print = 0; дебелина 2.80 mm)
    base_z      = -6.00;                             // Z_car = 15.50
    pin_base_z  = sr_pin_z_bot - sr_wheel_z;         // -3.00 mm (Z_car = 18.50 mm, 0.20 mm под рейката)
    pin_local_x = -sr_pin_dx;                        // -5.05 mm (X0 = ±52.865 mm)
    pin_local_y = sr_pin_y - (-sr_arm_l);            // -13.00 mm пред отвора на рамото
    arm_chamf   = 0.50;                              // Водеща фаска 0.50 mm x 45° на щифта ф4.00
    pin_chamf   = 0.45;                              // Фаска на върха на вертикалния щифт ф3.80

    mirror([side < 0 ? 1 : 0, 0, 0])
    color("DarkCyan")
    intersection() {
        // Подравняване строго по плоската стена X_local >= bed_x (-6.80 -> Z_print = 0)
        translate([bed_x, -30, -15])
            cube([30, 50, 40]);

        union() {
            // А) Вътрешна монтажна стена до лицето на шенкела (X = -6.80..-4.00, Y = -4.15..+4.00, Z = -6.00..+6.00)
            translate([bed_x, -4.15, base_z])
                cube([arm_in_x - bed_x, 8.15, 12.0]);

            // Б) Плътен щифт ф4.00 x 8.00 mm за плътно набиване в рамото на шенкела (X = -4.00..+4.00)
            translate([arm_in_x - 0.1, 0, 0])
            rotate([0, 90, 0]) {
                cylinder(d = sr_arm_pin_d, h = sr_arm_pin_l - arm_chamf + 0.1);
                translate([0, 0, sr_arm_pin_l - arm_chamf + 0.1])
                    cylinder(d1 = sr_arm_pin_d, d2 = sr_arm_pin_d - 2 * arm_chamf, h = arm_chamf);
            }

            // В) Горна и долна челюст, обхващащи върха на рамото (Z = ±4.15..±6.00, спират завъртането в двете посоки)
            for (sz = [-1, 1]) {
                z_jaw = sz > 0 ? 4.15 : base_z;
                translate([arm_in_x - 0.1, -4.15, z_jaw])
                    cube([0.1 + 4.50, 3.35, 6.00 - 4.15]);
            }

            // Г) Носеща долна греда под рейката от стената напред до вертикалния щифт (Z = -6.00..-3.00)
            translate([bed_x, 0, 0])
            rotate([0, 90, 0])
                linear_extrude(height = (pin_local_x + sr_pin_d / 2) - bed_x)
                    hull() {
                        translate([-pin_base_z, -3.50])
                            square([pin_base_z - base_z, 3.0]);
                        translate([-(base_z + pin_base_z) / 2, pin_local_y])
                            circle(d = pin_base_z - base_z);
                    }

            // Д) Вертикален щифт ф3.80 mm нагоре (Z_car = 18.50..25.70 mm -> влиза в U-прореза на рейката)
            translate([pin_local_x, pin_local_y, pin_base_z - 0.05]) {
                cylinder(d = sr_pin_d, h = sr_pin_h - pin_chamf + 0.05);
                translate([0, 0, sr_pin_h - pin_chamf + 0.05])
                    cylinder(d1 = sr_pin_d, d2 = sr_pin_d - 2 * pin_chamf, h = pin_chamf);
            }
        }
    }
}

module knuckle_inboard_pin_print(side = 1) {
    translate([0, 5.5, 6.80])
    rotate([0, side < 0 ? 90 : -90, 0])
        knuckle_inboard_pin(side = side);
}


// ============================================================================
// ВИЗУАЛЕН МОДЕЛ НА TOWERPRO MG90S (САМО ЗА ПРЕГЛЕД В СГЛОБКАТА)
// ============================================================================
module mg90s_servo_mockup() {
    cx_servo = -mg_shaft_end_x + mg_body_l / 2; // +5.40 mm
    translate([0, sr_y_shaft, sr_z_flange]) {
        color("DimGray", 0.78) {
            translate([cx_servo - mg_body_l / 2, -mg_body_w / 2, -mg_tab_z_up])
                cube([mg_body_l, mg_body_w, mg_body_h]);
            translate([cx_servo - mg_tab_l / 2, -mg_body_w / 2, 0])
                cube([mg_tab_l, mg_body_w, 2.5]);
        }
        color("Silver") {
            translate([0, 0, -mg_tab_z_up - 3.6])
                cylinder(d = 11.8, h = 3.7);
            translate([0, 0, -mg_tab_z_up - 7.1])
                cylinder(d = 4.9, h = 3.6);
        }
        color("WhiteSmoke")
        translate([0, 0, -mg_tab_z_up - 5.6])
            linear_extrude(height = 2.0)
                hull() {
                    circle(d = 7.0);
                    translate([14.5, 0]) circle(d = 3.4);
                }
    }
}


// ============================================================================
// ПЪЛНА СГЛОБКА НА КОРМИЛНАТА РЕЙКА (В КООРДИНАТИТЕ НА ПРЕДНИЯ МОСТ)
// ============================================================================
module front_steering_assembly(steer = 0, show_servo = true) {
    s     = sr_pin_y * sin(steer);
    pin_a = -(s / sr_rp) * 180 / PI;

    // 1. Монолитен държач + серво MG90S
    steering_housing_1pc();
    if (show_servo)
        mg90s_servo_mockup();

    // 2. Движещ се пиньон Z=14
    translate([0, sr_y_shaft, sr_z_rack_bot])
    rotate([0, 0, pin_a])
        steering_pinion_z14();

    // 3. Едночастна плъзгаща се зъбна рейка с U-прорези в леглото
    translate([s, 0, 0])
        steering_rack();

    // 4. Вътрешни носачи с 4 mm щифт за набиване + вертикални щифтове ф3.80 в прорезите
    for (sx = [-1, 1]) {
        kx = sx * sr_kp_x - sr_arm_l * sin(steer);
        ky = -sr_arm_l * cos(steer);

        translate([kx, ky, sr_wheel_z])
        rotate([0, 0, -steer])
            knuckle_inboard_pin(side = sx);
    }
}


// ============================================================================
// ПЛОЧА ЗА 3D ПЕЧАТ: ВСИЧКИ 5 ДЕТАЙЛА (~115 x 78 mm, БЕЗ ПОДПОРИ, ЗА PRUSA MINI)
// ============================================================================
module front_steering_print_plate() {
    // Ред 1 (Y = +26): 1x Монолитен държач + легло (60.8 x 19.5 mm) + 1x Пиньон Z=14 (OD 20 mm)
    translate([-18, 26, 0]) steering_housing_1pc_print();
    translate([ 34, 26, 0]) steering_pinion_z14_print();

    // Ред 2 (Y = -4): 1x Едночастна зъбна рейка с U-прорези (114.9 x 19.3 mm)
    translate([0, -4, 0]) steering_rack_print();

    // Ред 3 (Y = -32): 2x Вътрешни носачи с 4 mm щифт (12.0 x 19.5 mm, L и R огледални)
    translate([-20, -32, 0]) knuckle_inboard_pin_print(side = -1);
    translate([ 20, -32, 0]) knuckle_inboard_pin_print(side =  1);
}
