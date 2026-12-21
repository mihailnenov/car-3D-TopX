// ============================================================================
// ЗАДЕН НЕЗАВИВАЩ МОСТ (СТАНД + ВЪНШНИ ЛАГЕРНИ СТОЙКИ 2x 6700 + ГЛАВИНИ + ПОЛУОСКИ)
//
// Напълно синхронизиран с предния мост ("Defential Stand Bottom.scad"):
// - Същата следа: 159.83 mm (външни лагери 2x 6700 на ±57.915 mm от центъра)
// - Същото междуосие на крайната предавка (14.655 mm) и просвет (6.5 / 13.0 mm)
// - Същият диференциал, стойки за 2x MR128 и 1x MR128 на колелата Z=14
// - Без шенкели, без скоби на пантата и без шарнирни полуоски-кучешки кости:
//   главините се въртят твърдо в 2x 6700 лагери и се задвижват директно от
//   прави усилени полуоски (без щифт ф1.5 mm).
// ============================================================================

use <Defential Stand Bottom.scad>
use <Helical Gear Deferantial - New Small.scad>
use <Flanges + Planet Gears.scad>
use <../wheel-and-transmission/Single Dogbone Shaft.scad>
use <../wheel-and-transmission/Wheel Axle with Integrated Drive Cup.scad>
use <../wheel-and-transmission/Wheel Drum.scad>
use <../wheel-and-transmission/Rear Spring And Bearing Holder.scad>

$fn = 120;

/* [Избор на изглед] */
// 0 = Сглобена 3-делна задна стойка/шаси (централна плоча + 2 задни крила)
// 1 = Задна външна лагерна стойка 2x 6700 (за печат на плоската страна, 2 еднакви броя)
// 2 = Задна главина без чашка (за печат вертикално, 2 еднакви броя)
// 3 = Задна права полуоска (за печат легнала на плоската страна, 2 еднакви броя)
// 4 = Сглобен заден мост: 3-делна стойка + диференциални/колесни/външни лагерни стойки + капаци
// 5 = ПЪЛНА СГЛОБКА на задния мост: диференциал + стойка + лагери + полуоски + главини + колела
// 6 = Само споделената централна плоча (плоска Z=0..4.0 mm, БЕЗ подпори)
// 7 = Само задно крило (плоско на Z=0, БЕЗ подпори — принтират се 2 еднакви броя)
// 8 = 3-те части на задната стойка наредени за печат (Z=0, БЕЗ подпори)
// 9 = Задна голяма лагерна стойка 2x MR128 (резба отдолу, за печат, 2 еднакви броя)
// 10 = Комбиниран заден държач MR128 + пружинно легло (от Rear Spring And Bearing Holder.scad, 2 еднакви броя)
rear_view   = 5;
show_stand  = true;   // true = показва стойката и лагерните стойки в rear_view = 5
show_wheels = true;   // true = показва правите полуоски, главините и колелата в rear_view = 5
show_ground = true;   // true = показва земята (240 x 120 mm) под задния мост в rear_view = 5

/* [Параметри от "Defential Stand Bottom.scad"] */
stand_center_z     = stand_param("stand_center_z");
stand_inner_gap    = stand_param("stand_inner_gap");
stand_base_h       = stand_param("stand_base_h");
stand_depth        = stand_param("stand_depth");
center_raise       = stand_param("center_raise");
total_boss_w       = stand_param("total_boss_w");
wb_x0              = stand_param("wb_x0");
wb_total_w         = stand_param("wb_total_w");
corner_r           = stand_param("corner_r");
ear_ext            = stand_param("ear_ext");
mount_boss_d       = stand_param("mount_boss_d");
mount_hole_d       = stand_param("mount_hole_d");
db_tab_w           = stand_param("db_tab_w");
db_slot_clr        = stand_param("db_slot_clr");
db_wing_hole_y     = stand_param("db_wing_hole_y");
db_tap_d           = stand_param("db_tap_d");
wb_tab_w           = stand_param("wb_tab_w");
wb_slot_clr        = stand_param("wb_slot_clr");
wb_wing_hole_y     = stand_param("wb_wing_hole_y");
wb_tap_d           = stand_param("wb_tap_d");
wheel_axis_z       = stand_param("wheel_axis_z");
kingpin_from_center = stand_param("kingpin_from_center"); // 57.915 mm
wing_pad_inner_y   = stand_param("wing_pad_inner_y");
wing_pad_x_in      = stand_param("wing_pad_x_in");
wing_step_clr      = stand_param("wing_step_clr");
wing_step_w        = stand_param("wing_step_w");
center_bottom_z    = stand_param("center_bottom_z");
center_deck_top    = stand_param("center_deck_top");
wing_col_top_z     = stand_param("wing_col_top_z");

/* [Външна лагерна стойка за 2x 6700 (10x15x4 mm) при X = ±57.915 mm] */
rb_brg_d           = 15.10; // Легло за 2x 6700 (10x15x4)
rb_brg_w           = 8.05;  // Дълбочина за два допрени лагера 6700 (2 x 4.0 mm = 8.0 mm)
rb_lip_w           = 1.45;  // Вътрешен аксиален борд (стопер откъм Z=14)
rb_lip_d           = 13.00; // Проходен отвор ф13.0 mm (опира само във външната гривна)
rb_total_w         = rb_brg_w + rb_lip_w; // 9.50 mm обща ширина
rb_od              = 21.0;  // Външен диаметър около 2x 6700
rb_x_center        = kingpin_from_center; // 57.915 mm (център на 8.0 mm легло: 53.915..61.915)
rb_tab_w           = 14.0;  // Ширина на правоъгълния шип в канала на стойката
rb_tab_bottom_clr  = 0.10;  // 0.1 mm над Z = 0
rb_slot_clr        = 0.10;  // Хлабина по стените на канала
rb_wing_h          = 5.0;   // Дебелина на крилцата (Z = 3.0..8.0 mm — за здрава резба M3 отдолу, болт M3x8)
rb_wing_half_y     = 13.5;  // Полуширина на крилцата по Y
rb_wing_hole_y     = 10.5;  // Междуосие на болтовете M3: ±10.5 mm
rb_wing_hole_d     = 3.4;   // Проходен отвор ф3.4 mm в задното крило (със скрита фаска отдолу Z = 0)
rb_tap_d           = 2.65;  // Отвор ф2.65 mm за резба M3 в крилцата на стойката (влиза отдолу)

/* [Локални задни стойки MR128 / 2x MR128 с винтове отдолу нагоре (от Z = 0)] */
rear_db_wing_h     = 5.5;   // Дебелина на долните крила на 2x MR128 (Z = 9.5..15.0 mm -> резба 5.5 mm, болт M3x14 / M3x16)
rear_wb_wing_h     = 5.0;   // Дебелина на крилцата на MR128 за Z=14 (Z = 3.0..8.0 mm -> резба 5.0 mm, болт M3x8)
rear_m3_cs_top_d   = 5.4;   // Горен диаметър на скритата фаска M3 при Z = 0
rear_m3_cs_depth   = 1.65;  // Дълбочина на скритата фаска M3
rear_m3_tap_chamf  = 0.4;   // Водеща фаска 0.4 mm x 45° отдолу на отворите за резба M3

/* [Задна главина (без чашка) и права полуоска] */
hub_cup_len        = hub_param("cup_len");   // 8.0 mm (лагерна шийка 2x 6700)
hub_neck_len       = 15.0;
hub_base_len       = 10.0;
hub_cone_h         = 5.0;
hub_face_z         = hub_cup_len + hub_neck_len + hub_base_len; // 33.0 mm
hub_cup_od         = 10.10;
hub_neck_od        = 12.0;
hub_base_od        = hub_param("base_od");   // 22.0 mm
hub_socket_depth   = 10.0;                   // Дълбочина на профилния отвор за полуоската

flat_z             = dogbone_param("flat_z");          // 2.45 mm
dogbone_fit_clr    = dogbone_param("dogbone_fit_clr"); // 0.05 mm
fd_w               = dogbone_param("fd_w");            // 7.0 mm
wheel_gear_outer_d = stand_param("wheel_gear_outer_d");// 37.5 mm
wheel_gear_inner_x = wheel_gear_outer_d - fd_w;        // 30.5 mm (вътрешно чело на Z=14)
rear_hub_start_x   = rb_x_center - hub_cup_len / 2;    // 53.915 mm (начало на главината)
rear_shaft_embed   = 9.0;                              // Навлизане в главината (оставя 1 mm дъно)
rear_shaft_len     = (rear_hub_start_x + rear_shaft_embed) - wheel_gear_inner_x; // 32.415 mm

// Достъп до размерите от други файлове
function rear_param(key) =
    let (t = [
        ["rear_shaft_len", rear_shaft_len],
        ["rear_hub_start_x", rear_hub_start_x],
        ["wheel_gear_inner_x", wheel_gear_inner_x],
        ["rb_total_w", rb_total_w]
    ], i = search([key], t)[0])
    assert(is_num(i), str("rear_param: непознат ключ ", key))
    t[i][1];

/* [Параметри за пълната сглобка на задния мост] */
rear_carrier_gap   = diff_param("carrier_gap");    // 28.0
rear_explode_dist  = diff_param("explode_dist");   // 28.0
rear_a_final       = diff_param("a_final");        // 14.655
rear_fd_z_drive    = diff_param("fd_z_drive");     // 10
rear_fd_z_wheel    = diff_param("fd_z_wheel");     // 14
rear_fd_z0         = diff_param("fd_z0");          // -23.5
rear_sun_f_phase   = diff_param("sun_f_phase");
rear_sun_m_phase   = diff_param("sun_m_phase");
rear_wg_shoulder_h = dogbone_param("wg_shoulder_h");
rear_brg_mr128_w   = dogbone_param("brg_mr128_w");
rear_hub_kingpin_z = hub_param("cup_len") / 2;     // 4.0
rear_kingpin_z     = -kingpin_from_center + rear_carrier_gap / 2; // -43.915
rear_tire_d        = 56.0; // Истинска гума LEGO 56x26 (OD = 56.0 mm)
rear_tire_w        = 26.0; // Истинска гума LEGO 56x26 (ширина = 26.0 mm)
rear_drum_bottom_t = 3.0;
rear_drum_w        = 20.0;
rear_drum_board_t  = 2.0;
rear_drum_cone_h   = 0.8;
rear_drum_bed_d    = 27.0;
rear_wheel_axis_h  = 21.50; // Вътрешна базова височина на оста (не променяме геометрията на моста!)
rear_diff_axis_h   = rear_wheel_axis_h + rear_a_final; // 36.155


// ============================================================================
// РЕНДЕРИРАНЕ
// ============================================================================
if (rear_view == 0) rear_u_stand();
if (rear_view == 1) rear_outer_bearing_block_print();
if (rear_view == 2) rear_wheel_hub();
if (rear_view == 3) translate([0, 0, flat_z]) rear_drive_shaft();
if (rear_view == 4) {
    rear_u_stand();
    chassis_rear_wheel_bearing_blocks();
    chassis_rear_diff_bearing_blocks();
    chassis_diff_bearing_caps();
    chassis_rear_outer_bearing_blocks();
}
if (rear_view == 5) {
    rear_axle_assembly(cutaway = false, exploded = false,
                       show_stand_opt = show_stand, show_wheels_opt = show_wheels);
    if (show_ground)
        color("DarkOliveGreen", 0.25)
        translate([-120, -60, rear_wheel_axis_h - rear_tire_d / 2 - 1])
            cube([240, 120, 1]);
}
if (rear_view == 6) stand_center_plate_print();
if (rear_view == 7) rear_wing_left();
if (rear_view == 8) rear_stand_3pc_print();
if (rear_view == 9) rear_diff_bearing_block_print();
if (rear_view == 10) rear_wheel_bearing_block_print();


// ============================================================================
// 1. 3-ДЕЛНА ЗАДНА СТОЙКА (СПОДЕЛЕНА ЦЕНТРАЛНА ПЛОЧА + 2 ЕДНАКВИ КРИЛА БЕЗ ПОДПОРИ)
// ============================================================================
module rear_u_stand() {
    stand_center_plate();
    rear_wing_left();
    rear_wing_right();
}

// Задно крило (симетрично по Y -> принтират се 2 еднакви броя легнали на Z = 0)
module rear_wing_left() {
    total_len  = stand_inner_gap + 2 * total_boss_w; // 59.8 mm
    x_step     = -(total_len / 2 + wing_step_clr);    // -29.95 mm
    x_step_out = x_step - wing_step_w;                // -32.45 mm
    x_ramp_bot = -(total_len / 2 + center_raise + 1.0); // -37.40 mm
    x_pad_in   = -wing_pad_x_in;                      // -20.90 mm
    pad_w_y    = stand_depth / 2 - wing_pad_inner_y;  // 6.50 mm
    outer_end  = rb_x_center + 5.5;                   // 63.415 mm

    color("CornflowerBlue")
    difference() {
        union() {
            // А) Нисък под с пълна ширина (Z = 0..stand_base_h)
            hull()
                for (x = [x_ramp_bot, -(outer_end - corner_r)], dy = [-1, 1])
                    translate([x, dy * (stand_depth / 2 - corner_r), 0])
                        cylinder(r = corner_r, h = stand_base_h);
            translate([x_ramp_bot - 0.1, -stand_depth / 2, 0])
                cube([corner_r + 0.1, stand_depth, stand_base_h]);

            // Б) Симетрични плътни отдолу странични колони покрай Z=14 до Z = wing_col_top_z (12.50 mm -> +3 mm до основата на MR128 стойката)
            for (sy = [-1, 1]) {
                y0 = (sy < 0) ? -stand_depth / 2 : 10.2;
                w  = stand_depth / 2 - 10.2;
                translate([0, y0, 0])
                rotate([-90, 0, 0])
                linear_extrude(height = w)
                    polygon([
                        [x_ramp_bot, 0],
                        [x_step,     0],
                        [x_step,     -wing_col_top_z],
                        [x_step_out, -wing_col_top_z],
                        [x_ramp_bot, -stand_base_h]
                    ]);
            }

            // В) Две вътрешни опорни стъпала под централната плоча (Z = 0..center_bottom_z = 5.50 mm)
            wing_support_pads();
        }

        // Отвори в ниския под (MR128 стойка + външна стойка 2x 6700)
        rear_floor_holes_left();

        // 2x проходни отвора ф3.4 mm със скрита фаска отдолу (Z = 0) за болтовете M3x14/M3x16 към 2x MR128 стойката
        for (sy = [-1, 1])
            translate([-(stand_inner_gap / 2 + total_boss_w / 2), sy * db_wing_hole_y, 0])
                rear_m3_bottom_countersunk_hole(rb_wing_hole_d, center_bottom_z);
    }
}

module rear_wing_right() {
    mirror([1, 0, 0])
        rear_wing_left();
}

module rear_stand_3pc_print() {
    stand_center_plate_print();
    translate([-11, 0, 0]) rear_wing_left();
    translate([ 11, 0, 0]) rear_wing_right();
}

module rear_floor_holes_left() {
    // 1. Малка лагерна стойка MR128 (колело Z=14) — болтове M3x8 отдолу нагоре (скрита фаска при Z = 0)
    translate([-(wb_x0 + wb_total_w / 2), 0, stand_base_h / 2])
        cube([wb_total_w + 2 * wb_slot_clr, wb_tab_w + 2 * wb_slot_clr, stand_base_h + 2], center = true);
    for (sy = [-1, 1])
        translate([-(wb_x0 + wb_total_w / 2), sy * wb_wing_hole_y, 0])
            rear_m3_bottom_countersunk_hole(rb_wing_hole_d, stand_base_h);

    // 2. Външна лагерна стойка 2x 6700 (център на леглото при X = -rb_x_center) — болтове M3x8 отдолу нагоре
    rb_block_x_center = rb_x_center - rb_lip_w / 2;
    translate([-rb_block_x_center, 0, stand_base_h / 2])
        cube([rb_total_w + 2 * rb_slot_clr, rb_tab_w + 2 * rb_slot_clr, stand_base_h + 2], center = true);
    for (sy = [-1, 1])
        translate([-rb_block_x_center, sy * rb_wing_hole_y, 0])
            rear_m3_bottom_countersunk_hole(rb_wing_hole_d, stand_base_h);
}

// Проходен отвор (z = 0..h) със скрита фаска ОТДОЛУ (при z = 0) за болт M3, завинтван отдолу нагоре
module rear_m3_bottom_countersunk_hole(hole_d, h) {
    eps = 0.05;
    d_bot_ext = rear_m3_cs_top_d + (rear_m3_cs_top_d - hole_d) * (eps / rear_m3_cs_depth);
    translate([0, 0, -1])
        cylinder(d = hole_d, h = h + 2);
    translate([0, 0, -eps])
        cylinder(d1 = d_bot_ext, d2 = hole_d, h = rear_m3_cs_depth + eps);
}

// Отвор за резба M3 (z = 0..h) с водеща фаска 0.4 mm x 45° ОТДОЛУ (при z = 0) за винт отдолу нагоре
module rear_m3_bottom_tapped_hole(hole_d, h) {
    eps = 0.05;
    translate([0, 0, -1])
        cylinder(d = hole_d, h = h + 1.5);
    translate([0, 0, -eps])
        cylinder(d1 = hole_d + 2 * (rear_m3_tap_chamf + eps), d2 = hole_d, h = rear_m3_tap_chamf + eps);
}


// ============================================================================
// 2. ЗАДНА ВЪНШНА ЛАГЕРНА СТОЙКА ЗА 2x 6700 (10x15x4 mm, 2 еднакви броя)
// Локални координати: x = 0..rb_brg_w е леглото за 2x 6700 (влиза отвън, x=0),
// x = rb_brg_w..rb_total_w е вътрешният аксиален борд (стопер откъм Z=14).
// ============================================================================
module rear_outer_bearing_block() {
    color("Teal")
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = rb_total_w)
                union() {
                    translate([0, wheel_axis_z])
                        circle(d = rb_od);

                    translate([-rb_tab_w / 2, rb_tab_bottom_clr])
                        square([rb_tab_w, wheel_axis_z - rb_tab_bottom_clr]);

                    translate([-rb_wing_half_y, stand_base_h])
                        square([2 * rb_wing_half_y, rb_wing_h]);
                }

        // А) Легло ф15.10 mm за 2x 6700 (откъм външната страна x = 0..rb_brg_w)
        translate([-0.5, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = rb_brg_d, h = rb_brg_w + 0.5);

        // Водеща фаска 0.30 mm на входа (x = 0)
        translate([-0.05, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d1 = rb_brg_d + 0.5, d2 = rb_brg_d, h = 0.35);

        // Б) Вътрешен аксиален борд (отвор ф13.0 mm, x = rb_brg_w..rb_total_w)
        translate([rb_brg_w - 0.1, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = rb_lip_d, h = rb_lip_w + 0.6);

        // В) 2x отвора ф2.65 mm в крилцата за резба M3 (болт M3x8 влиза отдолу от Z = 0)
        for (sy = [-1, 1])
            translate([rb_total_w / 2, sy * rb_wing_hole_y, stand_base_h])
                rear_m3_bottom_tapped_hole(rb_tap_d, rb_wing_h);
    }
}

module rear_outer_bearing_block_print() {
    translate([-wheel_axis_z, 0, rb_total_w])
        rotate([0, 90, 0])
            rear_outer_bearing_block();
}

module chassis_rear_outer_bearing_blocks() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(rb_x_center + rb_brg_w / 2), 0, 0])
                rear_outer_bearing_block();
}

// ============================================================================
// 2Б. ЛОКАЛНИ ЗАДНИ ЛАГЕРНИ СТОЙКИ ЗА 2x MR128 И MR128 (С РЕЗБА M3 ОТДОЛУ)
// Същите габарити и лагерни легла като в "Defential Stand Bottom.scad",
// но долните крила са удебелени (5.5 / 5.0 mm) и с резба M3 отдолу нагоре,
// за да се завинтват свободно с обикновена отвертка от долната страна Z = 0.
// ============================================================================
module rear_diff_bearing_block() {
    boss_od           = 18.0;
    stand_brg_d       = 12.10;
    stand_brg_seat_w  = 7.20;
    stand_lip_w       = 1.80;
    stand_lip_d       = 10.00;
    db_tab_bottom_clr = 0.10;
    db_wing_half_y    = 13.8;
    db_lower_ear_h    = 5.5;
    db_cap_half_y     = 14.2;
    db_cap_hole_y     = 11.2;

    color("RoyalBlue")
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = total_boss_w)
                union() {
                    // Външен контур около 2x MR128 (над Z = stand_center_z се изрязва до полукръг)
                    translate([0, stand_center_z])
                        circle(d = boss_od);

                    // Право стъбло до центъра на лагерите + шип в канала на централната плоча
                    translate([-db_tab_w / 2, center_raise + db_tab_bottom_clr])
                        square([db_tab_w, stand_center_z - (center_raise + db_tab_bottom_clr)]);

                    // Долни крила за резба M3 отдолу (Z = center_deck_top .. center_deck_top + rear_db_wing_h)
                    translate([-db_wing_half_y, center_deck_top])
                        square([2 * db_wing_half_y, rear_db_wing_h]);

                    // Горни ушички за монтиране на полукапака (Z = stand_center_z - db_lower_ear_h .. stand_center_z)
                    translate([-db_cap_half_y, stand_center_z - db_lower_ear_h])
                        square([2 * db_cap_half_y, db_lower_ear_h]);
                }

        // А) Полукръгло легло ф12.10 mm за 2x MR128 (дълбочина 7.20 mm)
        translate([stand_lip_w, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d = stand_brg_d, h = stand_brg_seat_w + 0.5);

        // Лека водеща фаска 0.25 mm на входа на леглото
        translate([total_boss_w - 0.25, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d1 = stand_brg_d, d2 = stand_brg_d + 0.4, h = 0.25 + 0.05);

        // Б) Проходен полукръгъл отвор ф10.0 mm през външния борд
        translate([-0.5, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d = stand_lip_d, h = stand_lip_w + 1.0);

        // В) 2x отвора ф2.65 mm в долните крила за резба M3 (болт M3x14/M3x16 влиза отдолу от Z = 0)
        for (sy = [-1, 1])
            translate([total_boss_w / 2, sy * db_wing_hole_y, center_deck_top])
                rear_m3_bottom_tapped_hole(db_tap_d, rear_db_wing_h);

        // Г) 2x отвора ф2.65 mm в горните ушички за полукапака (болт M3 отгоре)
        for (sy = [-1, 1])
            translate([total_boss_w / 2, sy * db_cap_hole_y, stand_center_z - db_lower_ear_h])
                m3_tapped_hole(db_tap_d, db_lower_ear_h);

        // Д) Срязване над оста (Z = stand_center_z)
        translate([-1, -boss_od, stand_center_z])
            cube([total_boss_w + 2, 2 * boss_od, boss_od]);
    }
}

module rear_diff_bearing_block_print() {
    translate([stand_center_z, 0, 0])
        rotate([0, -90, 0])
            rear_diff_bearing_block();
}

module chassis_rear_diff_bearing_blocks() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(stand_inner_gap / 2 + total_boss_w), 0, 0])
                rear_diff_bearing_block();
}

module rear_wheel_bearing_block() {
    wb_brg_d          = 12.10;
    wb_brg_w          = 3.60;
    wb_lip_w          = 2.90;
    wb_lip_d          = 10.00;
    wb_od             = 16.0;
    wb_tab_bottom_clr = 0.10;
    wb_wing_half_y    = 12.8;

    color("DarkCyan")
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = wb_total_w)
                union() {
                    translate([0, wheel_axis_z])
                        circle(d = wb_od);

                    translate([-wb_tab_w / 2, wb_tab_bottom_clr])
                        square([wb_tab_w, wheel_axis_z - wb_tab_bottom_clr]);

                    // Крилца за резба M3 отдолу (Z = stand_base_h .. stand_base_h + rear_wb_wing_h)
                    translate([-wb_wing_half_y, stand_base_h])
                        square([2 * wb_wing_half_y, rear_wb_wing_h]);
                }

        // А) Кръгло легло ф12.10 mm за MR128
        translate([wb_lip_w, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_brg_d, h = wb_brg_w + 0.5);

        // Лека водеща фаска 0.25 mm на входа на леглото
        translate([wb_total_w - 0.25, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d1 = wb_brg_d, d2 = wb_brg_d + 0.4, h = 0.25 + 0.05);

        // Б) Проходен кръгъл отвор ф10.0 mm през външния борд
        translate([-0.5, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_lip_d, h = wb_lip_w + 1.0);

        // В) 2x отвора ф2.65 mm в крилцата за резба M3 (болт M3x8 влиза отдолу от Z = 0)
        for (sy = [-1, 1])
            translate([wb_total_w / 2, sy * wb_wing_hole_y, stand_base_h])
                rear_m3_bottom_tapped_hole(wb_tap_d, rear_wb_wing_h);
    }
}

module rear_wheel_bearing_block_print() {
    rear_spring_bearing_holder_print();
}

module chassis_rear_wheel_bearing_blocks() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(wb_x0 + wb_total_w), 0, 0])
                rear_spring_bearing_holder();
}


// ============================================================================
// 3. ЗАДНА ГЛАВИНА (БЕЗ ЧАШКА) И ПРАВА ПОЛУОСКА
// ============================================================================
module rear_wheel_hub() {
    top_z = hub_cup_len + hub_neck_len + hub_base_len; // 33.0 mm
    color("SteelBlue")
    difference() {
        union() {
            // Секция 1: вал ф10.10 mm за двата лагера 6700 (Z = 0..8 mm)
            cylinder(d = hub_cup_od, h = hub_cup_len);

            // Секция 2: шийка ф12.0 mm с праг на Z = 8.0 mm (Z = 8..23 mm)
            translate([0, 0, hub_cup_len])
                cylinder(d = hub_neck_od, h = hub_neck_len);

            // Секция 3: основа ф22.0 mm с 45° конус (Z = 23..33 mm)
            translate([0, 0, hub_cup_len + hub_neck_len]) {
                cylinder(d1 = hub_neck_od, d2 = hub_base_od, h = hub_cone_h);
                translate([0, 0, hub_cone_h])
                    cylinder(d = hub_base_od, h = hub_base_len - hub_cone_h);
            }

            // Централен водач ф5.80 mm на челото
            translate([0, 0, top_z]) {
                cylinder(d = 5.80, h = 2.4);
                translate([0, 0, 2.4])
                    cylinder(d1 = 5.80, d2 = 5.20, h = 0.6);
            }

            // 3x Водещи "Pill" пинове за барабана
            for (i = [0 : 2]) {
                rotate([0, 0, i * 120 + 60])
                translate([7.8, 0, top_z])
                hull() {
                    translate([0, -1.6, 0]) cylinder(d = 1.8, h = 2.2);
                    translate([0,  1.6, 0]) cylinder(d = 1.8, h = 2.2);
                    translate([0, -1.4, 2.2]) cylinder(d = 1.4, h = 0.6);
                    translate([0,  1.4, 2.2]) cylinder(d = 1.4, h = 0.6);
                }
            }
        }

        // Гнездо с профила на полуоската (10.0 mm дълбочина от Z = 0)
        translate([0, 0, -0.5])
            linear_extrude(height = hub_socket_depth + 0.5)
                offset(delta = dogbone_fit_clr)
                    dogbone_body_profile_2d();

        // 3x отвора ф2.65 mm за резба M3
        for (i = [0 : 2]) {
            rotate([0, 0, i * 120])
            translate([7.5, 0, top_z - 8.5]) {
                cylinder(d = 2.65, h = 9.0);
                translate([0, 0, 7.8])
                    cylinder(d1 = 2.65, d2 = 3.4, h = 0.8);
            }
        }

        // Централен отвор ф2.5 mm (излизане на въздуха и избутване на оста)
        translate([0, 0, -1])
            cylinder(d = 2.5, h = top_z + 6);
    }
}

// Задна права полуоска (от вътрешното чело на Z=14 до дъното на главината, печати се легнала)
module rear_drive_shaft() {
    color("MediumSeaGreen")
    rotate([0, 90, 0])
        linear_extrude(height = rear_shaft_len)
            dogbone_body_profile_2d();
}


// ============================================================================
// 4. ПЪЛНА СГЛОБКА НА ЗАДНИЯ МОСТ (ДИФЕРЕНЦИАЛ + СТОЙКА + ЛАГЕРИ + КОЛЕЛА)
// ============================================================================

// Световни координати: центърът на диференциала е на X = 0, Y = 0, Z = rear_diff_axis_h,
// земята е на Z = 0, пиньонът сочи към +Y. (В Car Assembled Model.scad се завърта на 180° около Z.)
module rear_axle_assembly(cutaway = false, exploded = false,
                          show_stand_opt = true, show_wheels_opt = true,
                          show_pinion_opt = true) {
    translate([-rear_carrier_gap / 2, 0, rear_diff_axis_h])
    rotate([0, 90, 0])
        rear_axle_assembly_local(
            cutaway         = cutaway,
            exploded        = exploded,
            show_stand_opt  = show_stand_opt,
            show_wheels_opt = show_wheels_opt,
            show_pinion_opt = show_pinion_opt
        );
}

// Локални координати (+X = надолу, +Z = 0 .. carrier_gap, +Y = пиньон).
module rear_axle_assembly_local(cutaway = false, exploded = false,
                                show_stand_opt = true, show_wheels_opt = true,
                                show_pinion_opt = true) {
    difference() {
        union() {
            // 1. САМИЯТ ДИФЕРЕНЦИАЛ (касета + полуоски + дистанционер + ос + пиньон Z=16 + колела Z=10)
            differential_unit_local(
                cutaway              = false,
                exploded             = exploded,
                show_pinion          = show_pinion_opt,
                show_final_drive_z10 = true
            );

            // 2. ЗАДНА СТОЙКА + ВЪТРЕШНИ И ВЪНШНИ (2x 6700) ЛАГЕРНИ СТОЙКИ
            if (show_stand_opt)
                translate([stand_center_z, 0, rear_carrier_gap / 2])
                rotate([0, -90, 0]) {
                    rear_u_stand();
                    translate([0, 0, exploded ? 14 : 0]) {
                        chassis_rear_wheel_bearing_blocks();
                        chassis_rear_diff_bearing_blocks();
                        chassis_rear_outer_bearing_blocks();
                    }
                    translate([0, 0, exploded ? 28 : 0])
                        chassis_diff_bearing_caps();
                }

            // 3. КРАЙНА ПРЕДАВКА Z=14 + ПРАВИ ПОЛУОСКИ + 2x 6700 + ГЛАВИНИ + КОЛЕЛА
            rear_final_drive_side(exploded = exploded, shaft_rot = rear_sun_f_phase,
                                  show_wheels_opt = show_wheels_opt);

            translate([0, 0, rear_carrier_gap])
            rotate([180, 0, 0])
                rear_final_drive_side(exploded = exploded, shaft_rot = -rear_sun_m_phase,
                                      show_wheels_opt = show_wheels_opt);
        }

        if (cutaway)
            translate([-80, 0, -100]) cube([160, 80, 230]);
    }
}

// Една страна на задния мост: Z=14 + MR128 + права полуоска + 2x 6700 + главина без чашка + джанта + гума
module rear_final_drive_side(exploded = false, shaft_rot = 0, show_wheels_opt = true) {
    e_shaft   = exploded ? rear_explode_dist * 1.60 : 0;
    e_wheel   = exploded ? rear_explode_dist * 0.60 : 0;
    e_corner  = exploded ? rear_explode_dist * 1.00 : 0;
    wheel_rot = 180 / rear_fd_z_wheel - shaft_rot * rear_fd_z_drive / rear_fd_z_wheel;

    // Z=14 в зацепване с Z=10 + лагер MR128 + задна права полуоска
    translate([rear_a_final + e_wheel, 0, rear_fd_z0 - e_shaft])
    rotate([0, 0, wheel_rot]) {
        color("Orchid")
            wheel_gear();

        color("LightSlateGray", 0.65)
        translate([0, 0, -rear_wg_shoulder_h - rear_brg_mr128_w - e_corner * 0.3])
            wheel_gear_bearing();

        // Права полуоска: плоската й страна сочи -Y (съвпада с -Y на отвора в Z=14)
        if (show_wheels_opt)
            translate([0, 0, fd_w - e_corner * 0.6])
            rotate([0, 90, 0])
                rear_drive_shaft();
    }

    // 2 лагера 6700 + задна главина без чашка + джанта + гума
    if (show_wheels_opt)
        translate([rear_a_final + e_wheel, 0, rear_kingpin_z - e_shaft - e_corner]) {
            color("Silver")
            for (z0 = [-4, 0])
                translate([0, 0, z0])
                    bearing_ring(od = 15.0, id = 10.0, w = 4.0);

            rotate([0, 0, wheel_rot])
            rotate([180, 0, 180])
            translate([0, 0, -rear_hub_kingpin_z]) {
                rear_wheel_hub();

                translate([0, 0, hub_face_z + rear_drum_bottom_t])
                mirror([0, 0, 1]) {
                    color("DimGray")
                        wheel_drum_symmetrical();

                    color("DarkSlateGray", 0.55)
                    translate([0, 0, -(rear_tire_w - rear_drum_w) / 2])
                        difference() {
                            union() {
                                cylinder(d1 = rear_tire_d - 5.0, d2 = rear_tire_d, h = 3.0);
                                translate([0, 0, 3.0])
                                    cylinder(d = rear_tire_d, h = rear_tire_w - 6.0);
                                translate([0, 0, rear_tire_w - 3.0])
                                    cylinder(d1 = rear_tire_d, d2 = rear_tire_d - 5.0, h = 3.0);
                            }
                            translate([0, 0, -1])
                                cylinder(d = rear_drum_bed_d + 0.2, h = rear_tire_w + 2);
                            translate([0, 0, (rear_tire_w - rear_drum_w) / 2 - 0.1])
                                cylinder(d = 30.2, h = rear_drum_board_t + rear_drum_cone_h + 0.1);
                            translate([0, 0, (rear_tire_w + rear_drum_w) / 2 - (rear_drum_board_t + rear_drum_cone_h)])
                                cylinder(d = 30.2, h = rear_drum_board_t + rear_drum_cone_h + 0.1);
                        }
                }
            }
        }
}
