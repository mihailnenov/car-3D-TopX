// ============================================================================
// САМОСТОЯТЕЛЕН МОДЕЛ: ШАСИ С ПОВДИГНАТ ЦЕНТЪР + ОТДЕЛНИ ЛАГЕРНИ СТОЙКИ
// - Повдигната централна плоча под диференциала: center_raise = 6.5 mm (13.0 mm
//   просвет над земята, 2.75 mm хлабина до венеца Z=27), свързана с ниските
//   странични крила (Z = 0..3 mm) чрез 2 наклонени рампи около колелата Z=14
// - Отделни големи лагерни стойки за 2x MR128 на полуоските (stand_view = 4, 2 бр.):
//   полукръгли легла, отворени отгоре (обхващат долната половина на лагерите H8xD12),
//   влизат с правоъгълен шип в канали в повдигнатия център и се завинтват с 2x M3
//   (отвори ф3.4 mm в крилцата -> ф2.65 mm в шасито)
// - Отделни полукапаци / скоби за притискане на 2x MR128 (stand_view = 5, 2 бр.):
//   завинтват се с 2x M3 (скрита глава) към горните ушички на големите лагерни стойки
// - Отделни малки лагерни стойки за MR128 на колелата Z=14 (stand_view = 3, 2 бр.)
// - Скоба на горната панта: отделен детайл (stand_view = 1 / 2), L и R са огледални
// - Триъгълно оребряване (1 mm) на повдигнатата основа
// - Триъгълни проходни отвори (олекотяване) в повдигнатата основа под диференциала
// - 100% FDM принт без подпори
// ============================================================================

$fn = 90;

/* [Основни габарити на стойката] */
stand_inner_gap  = 41.8;  // Вътрешно разстояние между опорите: лагерите MR128 са на 21.0..28.0 mm от центъра
                          // -> легло 20.9..28.1 mm, праг 28.1..29.9 mm (виж "Square shaft small.scad")
stand_depth      = 28.0;  // Ширина на централната част и удълженията по ос Y
stand_base_h     = 3.0;   // Дебелина на основната плоча
center_raise     = 6.5;   // Повдигане на централната част под диференциала (Z = 6.5..9.5 mm ->
                          // 13.0 mm просвет над земята, 2.75 mm до долния ръб на венеца Z=27)
wheel_axis_drop  = 14.655; // Оста на колелото е под оста на диференциала (крайна предавка a_final
                           // в "Helical Gear Deferantial - New Small.scad": 1.2 * (12 + 0.25 * 0.85))
floor_below_wheel_axis = 12.0; // Горната повърхност на ниския под е ТОЧНО 12.0 mm под оста на колелото
stand_center_z   = stand_base_h + wheel_axis_drop + floor_below_wheel_axis;
                           // 3.0 + 14.655 + 12.0 = 29.655 mm от долното ниво (Z=0) до оста на диференциала

/* [Отделни лагерни стойки за 2x MR128 на полуоските (диференциала)] */
// (влизат в правоъгълен канал в повдигнатия център и се завинтват с 2x M3 през крилцата)
boss_od           = 18.0;  // Външен диаметър на полукръглото легло около лагерите 2x MR128 (срязано на Z = stand_center_z)
stand_brg_d       = 12.10; // Полукръгло легло за 2x MR128 (0.10 mm толеранс)
stand_brg_seat_w  = 7.20;  // Дължина на леглото (за 2 лагера x 3.5 mm = 7.0 mm)
stand_lip_w       = 1.80;  // Външен аксиален борд (стопер за лагера)
stand_lip_d       = 10.00; // Проходен полукръгъл отвор ф10.0 mm в борда
total_boss_w      = stand_brg_seat_w + stand_lip_w; // 9.0 mm обща дебелина на стойката
db_tab_w          = 14.0;  // Ширина на правоъгълния шип (по Y), влизащ в канала на шасито
db_tab_bottom_clr = 0.10;  // 0.1 mm над долната равнина на повдигнатия център (да не стърчи отдолу)
db_slot_clr       = 0.10;  // Хлабина по стените на канала (+0.20 mm общо)
db_wing_h         = 3.0;   // Дебелина на крилцата (лягат отгоре на повдигнатия под Z = 9.5..12.5)
db_wing_half_y    = 13.8;  // Полуширина на крилцата по Y (в рамките на stand_depth/2 = 14.0 mm)
db_wing_hole_y    = 10.8;  // Междуосие на отворите за M3: +/-10.8 mm (21.6 mm)
db_wing_hole_d    = 3.4;   // Проходен отвор ф3.4 mm в крилцата
db_tap_d          = 2.65;  // Отвор ф2.65 mm в шасито за резба M3
db_cap_ear_h      = 4.0;   // Дебелина на ушичките на полукапака (над Z = stand_center_z)
db_lower_ear_h    = 5.5;   // Височина на горните ушички на долната стойка (под Z = stand_center_z, за резба M3)
db_cap_half_y     = 14.2;  // Полуширина на ушичките по Y (ф5.4 фаската е изцяло на плоската част)
db_cap_hole_y     = 11.2;  // Междуосие на болтовете M3 за полукапака: +/-11.2 mm (22.4 mm)
db_cap_clamp_gap  = 0.10;  // 0.10 mm притискаща хлабина в челото (при стягане притиска лагерите MR128)

/* [Триъгълно оребряване на основата] */
rib_through      = true;  // true = проходни триъгълни отвори (олекотяване); false = глухи джобове отгоре
rib_depth        = 1.0;   // Дълбочина на глухите джобове отгоре (само при rib_through = false)
rib_wall         = 2.4;   // Дебелина на ребрата и външната рамка

/* [Заобляне и монтажни уши за M3] */
corner_r         = 4.0;   // Радиус на заобляне на вертикалните ръбове
ear_ext          = 12.0;  // Колко да излизат монтажните уши отстрани (по ос Y)
mount_hole_d     = 2.65;  // Отвор ф2.65 mm за резба M3 (за горен преходен отвор ф3.4 mm в капак/детайл)
mount_boss_d     = 10.0;  // Външен диаметър на заобленото монтажно ухо

/* [Фаски за болтове M3 (скрита глава и водене на метчик)] */
m3_cs_top_d   = 5.4;  // Горен диаметър на конусната фаска (за глава ф5.2 mm с +0.2 mm хлабина)
m3_cs_depth   = 1.65; // Дълбочина на фаската (за глава с височина 1.6 mm -> ляга напълно наравно)
m3_tap_chamf  = 0.4;  // Водеща фаска 0.4 mm x 45° на входа на отворите ф2.65 mm за метчик M3

/* [УДЪЛЖЕНИЕ НА СТОЙКАТА (ШАСИ) ДО ШЕНКЕЛИТЕ] */
// Копия от "Helical Gear Deferantial - New Small.scad" (проверяват се там с ВНИМАНИЕ)
kingpin_from_center = 57.915; // Ос на завиване (шенкел) от центъра на касетата
                              // = 30.5 (вътрешно чело на Z=14) + 27.415 (полуоска-кучешка кост)
wheel_gear_outer_d  = 37.5;   // Външно чело на колелото Z=14 от центъра
wg_shoulder_h       = 1.0;    // Рамо ф9.4 на колелото Z=14 (опира във вътрешната гривна на MR128)

wheel_axis_z     = stand_base_h + floor_below_wheel_axis; // 15.0 mm - ос на колелото от дъното

ext_floor_w      = stand_depth;   // Ширина на удължението на пода (по Y)
ext_floor_end    = 3.0;   // Пълната ширина свършва на 3.0 mm навътре от оста на завиване
tongue_w         = 12.0;  // Език под долното ухо на шенкела
tongue_r         = 6.0;   // Радиус на заоблението на езика около оста на завиване
kingpin_hole_d   = 2.65;  // Отвор за резба M3 (метчик) в рамото на скобата - горният винт M3x8 е и щифт
                          // на горното ухо на шенкела
// Долна панта: стоманен щифт ф3 x 6 mm, набит отгоре в глух отвор в пода - НЕ излиза под пода
kp_pin_d         = 3.0;   // Щифт ф3 (влиза с хлабина в отвора ф4 на ухото на шенкела)
kp_pin_len       = 6.0;   // 2.6 mm в пода + 3.4 mm в ухото (връх на 8.6 mm от оста - извън лагерите ф15)
kp_pin_skin      = 0.4;   // Плътно дъно под глухия отвор (2 слоя)
kp_pin_depth     = stand_base_h - kp_pin_skin; // 2.6 mm дълбочина на глухия отвор
kp_pin_hole_d    = 3.0;   // Отвор за набиване (FDM отворите излизат ~0.1-0.15 mm по-малки)

// Отделна лагерна стойка за MR128 (8x12x3.5) на главината на колелото Z=14
// (влиза в правоъгълен канал в пода и се завинтва с 2x M3 през крилцата)
wb_brg_d          = 12.10; // Легло за MR128 (кръгло, печата се вертикално без подпори)
wb_brg_w          = 3.60;  // Дълбочина на леглото (лагерът е 3.5 mm)
wb_lip_w          = 2.90;  // Външен аксиален борд (обща дебелина 6.50 mm -> 1.55 mm стена около отвора ф3.4)
wb_lip_d          = 10.00; // Проходен отвор ф10.0 mm в борда
wb_total_w        = wb_brg_w + wb_lip_w; // 6.50 mm
wb_od             = 16.0;  // Закръглен външен диаметър около лагера (без заостряне)
wb_x0             = wheel_gear_outer_d + wg_shoulder_h - 0.05; // 38.45 mm (вътрешно лице към Z=14)
wb_tab_w          = 12.0;  // Ширина на правоъгълния шип (по Y), влизащ в канала на шасито
wb_tab_bottom_clr = 0.10;  // 0.1 mm отстояние от долната равнина Z=0 (да не стърчи под шасито)
wb_slot_clr       = 0.10;  // Хлабина по стените на правоъгълния канал в шасито (+0.20 mm общо)
wb_wing_h         = 3.0;   // Дебелина на крилцата (лягат отгоре на пода Z = 3.0..6.0)
wb_wing_half_y    = 12.8;  // Полуширина на крилцата по Y (0.2 mm хлабина до стъпалото на скобата y=13.0)
wb_wing_hole_y    = 9.8;   // Междуосие на отворите за M3: +/-9.8 mm (19.6 mm)
wb_wing_hole_d    = 3.4;   // Проходен отвор ф3.4 mm в крилцата
wb_tap_d          = 2.65;  // Отвор ф2.65 mm в шасито за нарязване на резба M3

/* [Скоба на горната панта (отделен детайл, L и R огледални)] */
// Локални координати: x = навътре от оста на завиване, y = настрани, z = над горната повърхност на пода
br_y0            = 13.0;  // Вътрешно лице на колонката (по Y)
br_t             = 6.0;   // Дебелина на колонката и стъпалото (по Y) - лицето y = 19 ляга на плочата
br_post_x        = [3.0, 9.0];
br_foot_x        = [3.0, 25.0];
br_foot_h        = 3.0;
br_arm_z0        = 2 * floor_below_wheel_axis + 0.3; // 24.3: 0.3 mm над горното ухо на шенкела
br_arm_h         = 4.0;
br_boss_r        = 5.0;
br_gusset        = 4.0;   // 45-градусово усилване между колонката и стъпалото (не пречи на главите на болтовете)
br_screw_x       = [16.5, 22.0];
br_screw_d       = 3.4;   // Проходен отвор ф3.4 mm в стъпалото на скобата за M3
br_tap_d         = 2.65;  // Отвор ф2.65 mm в шасито за нарязване на резба M3

/* [Разделяне на стойката на 3 части за печат без подпори (център + 2 крила)] */
wing_pad_inner_y  = 7.50;              // Вътрешен ръб на стъпалото (0.4 mm хлабина до канала db_tab |Y|<=7.10)
wing_pad_x_in     = stand_inner_gap / 2; // 20.90 mm (0.90 mm хлабина до венеца Z=27)
wing_step_clr     = 0.05;              // Хлабина при плъзгащия праг X = +-29.95 mm към центъра
wing_step_w       = 2.50;              // Ширина на горния опорен праг (X = +-29.95..-32.45 mm, Z = 0..9.50)
center_base_h     = stand_base_h + 1.0; // 4.0 mm дебелина на централната плоча (+1 mm спрямо 3.0 mm)
center_deck_top   = center_raise + stand_base_h; // 9.50 mm непроменена горна равнина
center_bottom_z   = center_deck_top - center_base_h; // 5.50 mm долна равнина на централната плоча
pad_corner_r      = 1.5;               // Заобляне на вертикалните ръбове на стъпалата (план)
pad_fillet_r      = 2.5;               // Радиус на заоблението корен на стъпалото -> колона (по Y)
center_frame_wall = rib_wall + 1.0;    // 3.4 mm ширина на крайните пръти/рамка (+1 mm спрямо 2.4 mm)
wing_col_top_z    = center_deck_top + db_wing_h; // 12.50 mm (+3 mm до горния ръб на основата на MR128 стойката)

/* [Изглед] */
// 0 = Сглобена 3-делна основна стойка (централна плоча + 2 странични крила)
// 1 = само скоба L - за печат
// 2 = само скоба R - за печат
// 3 = само малката лагерна стойка MR128 (колело Z=14) - за печат (2 еднакви броя)
// 4 = само голямата долна лагерна стойка 2x MR128 (диференциал) - за печат (2 еднакви броя)
// 5 = само полукапакът (скобата) за 2x MR128 на диференциала - за печат (2 еднакви броя)
// 6 = сглобен изглед (3-делна стойка + 2 скоби + 2 малки + 2 големи стойки + 2 полукапака)
// 7 = разглобен изглед (крилата на +-8 / Z-4, скоби и долни стойки на +14, полукапаци на +28 mm)
// 8 = само централната плоча (плоска Z=0..4.0 mm, за печат БЕЗ подпори)
// 9 = само предно ляво крило (плоско на Z=0, за печат БЕЗ подпори)
// 10 = само предно дясно крило (плоско на Z=0, за печат БЕЗ подпори)
// 11 = 3-те части на предната стойка наредени за печат (Z=0, БЕЗ подпори)
stand_view = 6;

// Достъп до размерите от други файлове (use <...> внася само модули и функции, не и променливи)
function stand_param(key) =
    let (t = [
        ["stand_center_z", stand_center_z], ["stand_inner_gap", stand_inner_gap],
        ["stand_base_h", stand_base_h], ["floor_below_wheel_axis", floor_below_wheel_axis],
        ["wheel_axis_drop", wheel_axis_drop], ["kingpin_from_center", kingpin_from_center],
        ["wheel_gear_outer_d", wheel_gear_outer_d], ["wg_shoulder_h", wg_shoulder_h],
        ["kp_pin_d", kp_pin_d], ["kp_pin_len", kp_pin_len], ["kp_pin_depth", kp_pin_depth],
        ["stand_depth", stand_depth], ["center_raise", center_raise],
        ["total_boss_w", total_boss_w], ["wb_x0", wb_x0], ["wb_total_w", wb_total_w],
        ["corner_r", corner_r], ["ear_ext", ear_ext],
        ["mount_boss_d", mount_boss_d], ["mount_hole_d", mount_hole_d],
        ["db_tab_w", db_tab_w], ["db_slot_clr", db_slot_clr],
        ["db_wing_hole_y", db_wing_hole_y], ["db_tap_d", db_tap_d],
        ["wb_tab_w", wb_tab_w], ["wb_slot_clr", wb_slot_clr],
        ["wb_wing_hole_y", wb_wing_hole_y], ["wb_tap_d", wb_tap_d],
        ["wheel_axis_z", wheel_axis_z],
        ["wing_pad_inner_y", wing_pad_inner_y], ["wing_pad_x_in", wing_pad_x_in],
        ["wing_step_clr", wing_step_clr], ["wing_step_w", wing_step_w],
        ["center_base_h", center_base_h], ["center_bottom_z", center_bottom_z],
        ["center_deck_top", center_deck_top], ["wing_col_top_z", wing_col_top_z]
    ], i = search([key], t)[0])
    assert(is_num(i), str("stand_param: непознат ключ ", key))
    t[i][1];

// ============================================================================
// РЕНДЕРИРАНЕ
// ============================================================================

if (stand_view == 0) diff_u_stand();
if (stand_view == 1) kingpin_bracket_print();
if (stand_view == 2) mirror([1, 0, 0]) kingpin_bracket_print();
if (stand_view == 3) wheel_bearing_block_print();
if (stand_view == 4) diff_bearing_block_print();
if (stand_view == 5) diff_bearing_cap_print();
if (stand_view == 6) {
    diff_u_stand();
    chassis_brackets();
    chassis_wheel_bearing_blocks();
    chassis_diff_bearing_blocks();
    chassis_diff_bearing_caps();
}
if (stand_view == 7) {
    stand_center_plate();
    translate([-8, 0, -4]) front_wing_left();
    translate([ 8, 0, -4]) front_wing_right();
    translate([0, 0, 14]) {
        chassis_brackets();
        chassis_wheel_bearing_blocks();
        chassis_diff_bearing_blocks();
    }
    translate([0, 0, 28])
        chassis_diff_bearing_caps();
}
if (stand_view == 8)  stand_center_plate_print();
if (stand_view == 9)  front_wing_left();
if (stand_view == 10) front_wing_right();
if (stand_view == 11) front_stand_3pc_print();

// ============================================================================
// 3-ДЕЛНА СТОЙКА: СПОДЕЛЕНА ЦЕНТРАЛНА ПЛОЧА + 2 ПРЕДНИ КРИЛА (БЕЗ ПОДПОРИ)
// ============================================================================

module diff_u_stand() {
    stand_center_plate();
    front_wing_left();
    front_wing_right();
}

// Споделена централна плоча (Z = 5.50 .. 9.50 mm -> 4.0 mm дебелина,
// печати се легнала на Z = 0..4.0 mm без подпори — еднаква за преден и заден мост)
module stand_center_plate() {
    total_len = stand_inner_gap + 2 * total_boss_w; // 59.8 mm
    ear_y     = stand_depth / 2 + ear_ext - mount_boss_d / 2;

    color("SteelBlue")
    difference() {
        intersection() {
            union() {
                // А) Повдигната централна плоча (Z = center_bottom_z .. center_deck_top, 4.0 mm)
                translate([-total_len / 2, -stand_depth / 2, center_bottom_z])
                    cube([total_len, stand_depth, center_base_h]);

                // Б) 4 заоблени монтажни уши отстрани (4.0 mm)
                for (side_x = [-1, 1], side_y = [-1, 1]) {
                    hull() {
                        translate([
                            side_x * (stand_inner_gap / 2 + total_boss_w / 2),
                            side_y * (stand_depth / 2 - corner_r),
                            center_bottom_z
                        ])
                        cylinder(d = mount_boss_d, h = center_base_h);

                        translate([
                            side_x * (stand_inner_gap / 2 + total_boss_w / 2),
                            side_y * ear_y,
                            center_bottom_z
                        ])
                        cylinder(d = mount_boss_d, h = center_base_h);
                    }
                }
            }

            // Отрязване наравно с X = +-29.90 mm, за да не опират ушите в колоните на крилата (x_step = +-29.95)
            translate([-total_len / 2, -(ear_y + mount_boss_d), center_bottom_z - 1])
                cube([total_len, 2 * (ear_y + mount_boss_d), center_base_h + 2]);
        }

        // А) Канали за 2x MR128 стойки и проходни отвори ф3.4 mm (болтовете M3 завинтват чак в крилата!)
        for (side = [-1, 1]) {
            translate([side * (stand_inner_gap / 2 + total_boss_w / 2), 0, center_bottom_z + center_base_h / 2])
                cube([total_boss_w + 2 * db_slot_clr, db_tab_w + 2 * db_slot_clr, center_base_h + 2], center = true);

            for (sy = [-1, 1])
                translate([side * (stand_inner_gap / 2 + total_boss_w / 2), sy * db_wing_hole_y, center_bottom_z - 1])
                    cylinder(d = db_wing_hole_d, h = center_base_h + 2);
        }

        // Б) 4 отвора ф2.65 mm в ушите за нарязване на резба M3
        for (side_x = [-1, 1], side_y = [-1, 1]) {
            translate([
                side_x * (stand_inner_gap / 2 + total_boss_w / 2),
                side_y * ear_y,
                center_bottom_z
            ])
            m3_tapped_hole(mount_hole_d, center_base_h);
        }

        // В) Триъгълни олекотяващи джобове под диференциала (крайните пръти са 3.4 mm)
        pocket_h = rib_through ? center_base_h : rib_depth;
        translate([0, 0, center_deck_top - pocket_h - (rib_through ? 0.1 : 0)])
            linear_extrude(height = pocket_h + (rib_through ? 0.2 : 0.1))
                triangular_floor_pockets();
    }
}

module stand_center_plate_print() {
    translate([0, 0, -center_bottom_z])
        stand_center_plate();
}

// Предно ляво крило (плоско отдолу на Z = 0, със стъпало под центъра и ребра до Z = 9.50 mm)
module front_wing_left() {
    total_len   = stand_inner_gap + 2 * total_boss_w; // 59.8 mm
    K           = kingpin_from_center;
    x_step      = -(total_len / 2 + wing_step_clr);    // -29.95 mm (опорен праг към централната плоча)
    x_step_out  = x_step - wing_step_w;                // -32.45 mm
    x_ramp_bot  = -(total_len / 2 + center_raise + 1.0); // -37.40 mm (+1.05 mm преди wb_x0 = -38.45)
    x_pad_in    = -wing_pad_x_in;                      // -20.90 mm
    pad_w_y     = stand_depth / 2 - wing_pad_inner_y;  // 6.50 mm

    color("CornflowerBlue")
    difference() {
        union() {
            // А) Нисък под с пълна ширина (Z = 0..stand_base_h) от x_ramp_bot до 3.0 mm преди пантата
            hull()
                for (x = [x_ramp_bot, -(K - ext_floor_end - corner_r)], dy = [-1, 1])
                    translate([x, dy * (ext_floor_w / 2 - corner_r), 0])
                        cylinder(r = corner_r, h = stand_base_h);
            translate([x_ramp_bot - 0.1, -ext_floor_w / 2, 0])
                cube([corner_r + 0.1, ext_floor_w, stand_base_h]);

            // Б) Език под долното ухо на шенкела
            hull() {
                translate([-K, 0, 0])
                    cylinder(r = tongue_r, h = stand_base_h);
                translate([-(K - ext_floor_end - 2), -tongue_w / 2, 0])
                    cube([2, tongue_w, stand_base_h]);
            }

            // В) Площадка за стъпалото на скобата на горната панта (+Y)
            hull()
                for (a = [br_foot_x[0] + 1, br_foot_x[1] - 1], y = [br_y0 + 1, br_y0 + br_t - 1])
                    translate([-K + a, y, 0])
                        cylinder(r = 2, h = stand_base_h);

            // Г) Две плътни отдолу странични колони покрай Z=14 до Z = wing_col_top_z (12.50 mm -> +3 mm нагоре до основата на MR128 стойката)
            for (r = [[-ext_floor_w / 2, ext_floor_w / 2 - 10.2], [10.2, br_y0 - 0.2 - 10.2]])
                translate([0, r[0], 0])
                rotate([-90, 0, 0])
                linear_extrude(height = r[1])
                    polygon([
                        [x_ramp_bot, 0],
                        [x_step,     0],
                        [x_step,     -wing_col_top_z],
                        [x_step_out, -wing_col_top_z],
                        [x_ramp_bot, -stand_base_h]
                    ]);

            // Изравняване на предната +Y колона до Y = +14.0 mm при контактното лице x_step_out..x_step (+0.465 mm преди скобата)
            translate([x_step_out, br_y0 - 0.2 - 0.05, 0])
                cube([x_step - x_step_out, stand_depth / 2 - (br_y0 - 0.2 - 0.05), wing_col_top_z]);

            // Д) Две вътрешни опорни стъпала под централната плоча (Z = 0..center_bottom_z = 5.50 mm)
            wing_support_pads();
        }

        // Отвори в ниския под (MR128 стойка, панта ф3, скоба M3)
        floor_extension_holes_left();

        // 2x отвора ф2.65 mm за резба M3 в опорните стъпала (навити под болтовете на MR128 стойката)
        for (sy = [-1, 1])
            translate([-(stand_inner_gap / 2 + total_boss_w / 2), sy * db_wing_hole_y, 0])
                m3_tapped_hole(db_tap_d, center_bottom_z);
    }
}

// Профил в равнината X-Z, изтеглен по Y от y0 до y1 (за пресичане с други тела)
module xz_extrude(y0, y1) {
    rotate([90, 0, 0])
        translate([0, 0, -y1])
            linear_extrude(height = y1 - y0)
                children();
}

// Двете опорни стъпала на крилото (под централната плоча, Z = 0..center_bottom_z = 5.50 mm),
// симетрични по Y. Подсилени срещу чупене и БЕЗ странични процепи/прагове:
//   - коренът на стъпалото е удължен чак до пода (X = x_ramp_bot) и покрива цялата му ширина,
//     а не само 2.6..3.8 mm колона -> няма "висяща конзола" с остър вътрешен ъгъл;
//   - външната стена на стъпалото е на Y = +-14.0 mm, ПЛОСКА с пода и колоната (без ръб и без заобляне до колоната).
//     Изключение е само +Y страна под стъпалото на скобата на пантата (Y > 12.8 mm е заето при X < -32.45 mm);
//   - предната (към колелото) стена на корена е В ЕДНА РАВНИНА с наклона на колоната (един и същ наклон);
//   - заоблени са само свободните краища на стъпалото (pad_corner_r) и вътрешният радиус
//     pad_fillet_r между корена и лицето на колоната (Y = 10.2).
// Използва се и от "Rear Axle Stand.scad" (еднакви крила).
module wing_support_pads() {
    total_len  = stand_inner_gap + 2 * total_boss_w;
    x_step     = -(total_len / 2 + wing_step_clr);
    x_step_out = x_step - wing_step_w;
    x_ramp_bot = -(total_len / 2 + center_raise + 1.0);
    x_pad_in   = -wing_pad_x_in;
    y_in       = wing_pad_inner_y;     // 7.5 mm (0.4 mm хлабина до канала на шипа)
    y_out      = stand_depth / 2;      // 14.0 mm
    y_root_out = br_y0 - 0.2;          // 12.8 mm (0.2 mm хлабина до стъпалото на скобата на пантата, само +Y)
    y_col      = 10.2;                 // вътрешно лице на колоната (зъбите на Z=14 са при |Y| <= 9.6 mm)
    r          = pad_corner_r;

    // Наклонът на колоната (X-Z): от (x_ramp_bot, stand_base_h) до (x_step_out, wing_col_top_z)
    slope_dx   = x_step_out - x_ramp_bot;
    slope_dz   = wing_col_top_z - stand_base_h;
    // Къде този наклон достига горната равнина на стъпалото (Z = center_bottom_z)
    x_slope_top = x_ramp_bot + (center_bottom_z - stand_base_h) * slope_dx / slope_dz;

    for (m = [0, 1])
        mirror([0, m, 0]) {
            // На +Y (m = 0) коренът спира на 12.8 mm (скобата), на -Y стената е плоска до 14.0 mm
            y_root = (m == 0) ? y_root_out : y_out;

            // 1) Стъпало + разширен корен
            intersection() {
                linear_extrude(height = center_bottom_z)
                    union() {
                        // Корен: заоблен само вътрешният преден ъгъл (Y = y_in), външната стена е плоска
                        hull() {
                            translate([x_ramp_bot + r, y_in + r]) circle(r = r, $fn = 48);
                            translate([x_ramp_bot, y_root - 0.01]) square([r, 0.01]);
                            translate([x_step + 0.5, y_in]) square([0.01, y_root - y_in]);
                        }
                        // Стъпало: плоско към колоната (X = x_step), заоблени само двата свободни ъгъла към центъра
                        hull() {
                            translate([x_step, y_in]) square([0.01, y_out - y_in]);
                            for (yy = [y_in + r, y_out - r])
                                translate([x_pad_in - r, yy]) circle(r = r, $fn = 48);
                        }
                    }
                // Профил X-Z: предната стена следва наклона на колоната
                xz_extrude(y_in - 1, y_out + 1)
                    polygon([
                        [x_ramp_bot,  -1],
                        [x_pad_in,    -1],
                        [x_pad_in,    center_bottom_z],
                        [x_slope_top, center_bottom_z],
                        [x_ramp_bot,  stand_base_h]
                    ]);
            }

            // 2) Вътрешен радиус (галтел) между горната равнина на корена и лицето на колоната Y = y_col
            //    (следва наклона на колоната; не засяга плочата, която започва от X = -29.90 mm)
            intersection() {
                translate([x_slope_top, 0, 0])
                    rotate([90, 0, 90])
                        linear_extrude(height = x_step - x_slope_top + 0.01)
                            difference() {
                                translate([y_col - pad_fillet_r, center_bottom_z - 0.1])
                                    square([pad_fillet_r + 0.01, pad_fillet_r + 0.1]);
                                translate([y_col - pad_fillet_r, center_bottom_z + pad_fillet_r])
                                    circle(r = pad_fillet_r, $fn = 60);
                            }
                xz_extrude(y_col - pad_fillet_r - 1, y_col + 1)
                    polygon([
                        [x_ramp_bot, 0],
                        [x_step,     0],
                        [x_step,     wing_col_top_z],
                        [x_step_out, wing_col_top_z],
                        [x_ramp_bot, stand_base_h]
                    ]);
            }
        }
}

module front_wing_right() {
    mirror([1, 0, 0])
        front_wing_left();
}

module front_stand_3pc_print() {
    stand_center_plate_print();
    translate([-11, 0, 0]) front_wing_left();
    translate([ 11, 0, 0]) front_wing_right();
}

module floor_extension_holes_left() {
    K = kingpin_from_center;

    // Правоъгълен проходен канал за шипа на отделната лагерна стойка MR128
    translate([-(wb_x0 + wb_total_w / 2), 0, stand_base_h / 2])
        cube([wb_total_w + 2 * wb_slot_clr, wb_tab_w + 2 * wb_slot_clr, stand_base_h + 2], center = true);

    // 2x отвора ф2.65 mm за резба M3 (завинтване на крилцата на лагерната стойка)
    for (sy = [-1, 1])
        translate([-(wb_x0 + wb_total_w / 2), sy * wb_wing_hole_y, 0])
            m3_tapped_hole(wb_tap_d, stand_base_h);

    // Глух отвор отгоре за щифта ф3 на долната панта (0.4 mm плътно дъно - нищо не излиза отдолу)
    translate([-K, 0, stand_base_h - kp_pin_depth])
        cylinder(d = kp_pin_hole_d, h = kp_pin_depth + 1);

    // Отвори ф2.65 mm за нарязване на резба M3 в шасито (за двата болта на скобата)
    for (sx = br_screw_x)
        translate([-K + sx, br_y0 + br_t / 2, 0])
            m3_tapped_hole(br_tap_d, stand_base_h);
}

// ============================================================================
// ОТДЕЛНА ЛАГЕРНА СТОЙКА ЗА MR128 НА КОЛЕЛОТО Z=14 (симетрична: 2 еднакви броя)
// Локални координати: x = 0..wb_total_w (x=0 е външният борд, x=wb_total_w е входът
// за MR128 към Z=14), y = 0 е оста, z = 0 е дъното на шасито.
// ============================================================================
module wheel_bearing_block() {
    color("DarkCyan")
    difference() {
        // Позитивно тяло: плосък 2D профил в равнината Y-Z, екструдиран по X (0..wb_total_w)
        // rotate([90, 0, 90]) мапва 2D (u, v) -> (Y, Z) и екструзията -> +X
        rotate([90, 0, 90])
            linear_extrude(height = wb_total_w)
                union() {
                    // Закръглен връх около лагера MR128
                    translate([0, wheel_axis_z])
                        circle(d = wb_od);

                    // Право стъбло от пода до центъра на лагера + шип в канала на шасито
                    translate([-wb_tab_w / 2, wb_tab_bottom_clr])
                        square([wb_tab_w, wheel_axis_z - wb_tab_bottom_clr]);

                    // Крилца, лягащи отгоре на пода (Z = stand_base_h .. stand_base_h + wb_wing_h)
                    translate([-wb_wing_half_y, stand_base_h])
                        square([2 * wb_wing_half_y, wb_wing_h]);
                }

        // А) Кръгло легло ф12.10 mm за MR128 (влиза откъм x = wb_total_w, дълбочина wb_brg_w)
        translate([wb_lip_w, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_brg_d, h = wb_brg_w + 0.5);

        // Лека водеща фаска 0.25 mm на входа на леглото за MR128
        translate([wb_total_w - 0.25, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d1 = wb_brg_d, d2 = wb_brg_d + 0.4, h = 0.25 + 0.05);

        // Б) Проходен кръгъл отвор ф10.0 mm през външния борд
        translate([-0.5, 0, wheel_axis_z])
            rotate([0, 90, 0])
                cylinder(d = wb_lip_d, h = wb_lip_w + 1.0);

        // В) 2x проходни отвора ф3.4 mm в крилцата за болтове M3 (със скрита фаска)
        for (sy = [-1, 1])
            translate([wb_total_w / 2, sy * wb_wing_hole_y, stand_base_h])
                m3_countersunk_hole(wb_wing_hole_d, wb_wing_h);
    }
}

// За 3D печат без подпори: ляга плоско на външното лице x=0 (бордът е отдолу, леглото ф12.10 нагоре)
module wheel_bearing_block_print() {
    translate([wheel_axis_z, 0, 0])
        rotate([0, -90, 0])
            wheel_bearing_block();
}

// Двете лагерни стойки, разположени в координатите на шасито
module chassis_wheel_bearing_blocks() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(wb_x0 + wb_total_w), 0, 0])
                wheel_bearing_block();
}

// ============================================================================
// ОТДЕЛНА ГОЛЯМА ЛАГЕРНА СТОЙКА ЗА 2x MR128 НА ДИФЕРЕНЦИАЛА (2 еднакви броя)
// Локални координати: x = 0..total_boss_w (x=0 е външният борд ф10, x=total_boss_w
// е входът за 2x MR128 към диференциала), y = 0 е оста, z = 0 е дъното на шасито.
// ============================================================================
module diff_bearing_block() {
    deck_top = center_raise + stand_base_h; // 9.50 mm
    color("RoyalBlue")
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = total_boss_w)
                union() {
                    // Външен контур около 2x MR128 (над Z = stand_center_z се изрязва до полукръг)
                    translate([0, stand_center_z])
                        circle(d = boss_od);

                    // Право стъбло до центъра на лагерите + шип в канала на повдигнатия център
                    translate([-db_tab_w / 2, center_raise + db_tab_bottom_clr])
                        square([db_tab_w, stand_center_z - (center_raise + db_tab_bottom_clr)]);

                    // Крилца, лягащи отгоре на повдигнатия център (Z = deck_top .. deck_top + db_wing_h)
                    translate([-db_wing_half_y, deck_top])
                        square([2 * db_wing_half_y, db_wing_h]);

                    // Горни ушички за монтиране на полукапака (Z = stand_center_z - db_lower_ear_h .. stand_center_z)
                    translate([-db_cap_half_y, stand_center_z - db_lower_ear_h])
                        square([2 * db_cap_half_y, db_lower_ear_h]);
                }

        // А) Полукръгло легло ф12.10 mm за 2x MR128 (влиза откъм x = total_boss_w, дълбочина 7.20 mm)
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

        // В) 2x проходни отвора ф3.4 mm в крилцата за болтове M3 (със скрита фаска)
        for (sy = [-1, 1])
            translate([total_boss_w / 2, sy * db_wing_hole_y, deck_top])
                m3_countersunk_hole(db_wing_hole_d, db_wing_h);

        // Г) 2x отвора ф2.65 mm в горните ушички за резба M3 (с водеща фаска 0.4 mm отгоре)
        for (sy = [-1, 1])
            translate([total_boss_w / 2, sy * db_cap_hole_y, stand_center_z - db_lower_ear_h])
                m3_tapped_hole(db_tap_d, db_lower_ear_h);

        // Д) Срязване над оста (Z = stand_center_z), за да остане полукръгло легло (обхваща долната половина на 2x MR128)
        translate([-1, -boss_od, stand_center_z])
            cube([total_boss_w + 2, 2 * boss_od, boss_od]);
    }
}

// За 3D печат без подпори: ляга плоско на външното лице x=0 (бордът е отдолу, леглото ф12.10 нагоре)
module diff_bearing_block_print() {
    translate([stand_center_z, 0, 0])
        rotate([0, -90, 0])
            diff_bearing_block();
}

// Двете големи лагерни стойки, разположени в координатите на шасито
module chassis_diff_bearing_blocks() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(stand_inner_gap / 2 + total_boss_w), 0, 0])
                diff_bearing_block();
}

// ============================================================================
// ПОЛУКАПАК (СКОБА) ЗА ПРИТИСКАНЕ НА ЛАГЕРИТЕ 2x MR128 (2 еднакви броя)
// Локални координати като diff_bearing_block(): x = 0..total_boss_w,
// обхваща горната половина на 2x MR128 и се завинтва с 2x M3 (скрита глава).
// ============================================================================
module diff_bearing_cap() {
    color("DodgerBlue")
    difference() {
        rotate([90, 0, 90])
            linear_extrude(height = total_boss_w)
                union() {
                    // Горна дъга около 2x MR128
                    translate([0, stand_center_z])
                        circle(d = boss_od);

                    // Ушички за завинтване с 2x M3 (Z = stand_center_z .. stand_center_z + db_cap_ear_h)
                    translate([-db_cap_half_y, stand_center_z])
                        square([2 * db_cap_half_y, db_cap_ear_h]);
                }

        // А) Горна половина на леглото ф12.10 mm за 2x MR128 (дълбочина 7.20 mm)
        translate([stand_lip_w, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d = stand_brg_d, h = stand_brg_seat_w + 0.5);

        // Лека водеща фаска 0.25 mm на входа на леглото
        translate([total_boss_w - 0.25, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d1 = stand_brg_d, d2 = stand_brg_d + 0.4, h = 0.25 + 0.05);

        // Б) Горна половина на външния аксиален борд (отвор ф10.0 mm)
        translate([-0.5, 0, stand_center_z])
            rotate([0, 90, 0])
                cylinder(d = stand_lip_d, h = stand_lip_w + 1.0);

        // В) 2x проходни отвора ф3.4 mm в ушичките със скрита фаска M3 (ф5.4 x 1.65 mm)
        for (sy = [-1, 1])
            translate([total_boss_w / 2, sy * db_cap_hole_y, stand_center_z])
                m3_countersunk_hole(db_wing_hole_d, db_cap_ear_h);

        // Г) Срязване под оста (+db_cap_clamp_gap притискаща хлабина, за да притиска лагера при стягане)
        translate([-1, -db_cap_half_y - 2, stand_center_z - boss_od])
            cube([total_boss_w + 2, 2 * db_cap_half_y + 4, boss_od + db_cap_clamp_gap]);
    }
}

// За 3D печат без подпори: ляга плоско на външното лице x=0 (бордът е отдолу, леглото ф12.10 нагоре)
module diff_bearing_cap_print() {
    translate([stand_center_z, 0, 0])
        rotate([0, -90, 0])
            diff_bearing_cap();
}

// Двата полукапака, разположени в координатите на шасито
module chassis_diff_bearing_caps() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-(stand_inner_gap / 2 + total_boss_w), 0, 0])
                diff_bearing_cap();
}

// ============================================================================
// СКОБА НА ГОРНАТА ПАНТА НА ШЕНКЕЛА (отделен детайл, завинтва се за удължението)
// Локални координати: начало = ос на завиване на нивото на горната повърхност на пода,
// +x = навътре към диференциала. Скобата R е огледална на L.
// ============================================================================

module kingpin_bracket() {
    post_w = br_post_x[1] - br_post_x[0];
    color("Peru")
    difference() {
        union() {
            // Колонка
            translate([br_post_x[0], br_y0, 0])
                cube([post_w, br_t, br_arm_z0 + br_arm_h]);

            // Стъпало с 2 отвора M3
            translate([br_foot_x[0], br_y0, 0])
                cube([br_foot_x[1] - br_foot_x[0], br_t, br_foot_h]);

            // 45-градусово усилване колонка-стъпало
            hull() {
                translate([br_post_x[0], br_y0, 0])
                    cube([post_w, br_t, br_foot_h + br_gusset]);
                translate([br_post_x[0], br_y0, 0])
                    cube([post_w + br_gusset, br_t, br_foot_h]);
            }

            // Горно рамо с бос над горното ухо на шенкела
            hull() {
                translate([0, 0, br_arm_z0])
                    cylinder(r = br_boss_r, h = br_arm_h);
                translate([br_post_x[0], br_y0, br_arm_z0])
                    cube([post_w, br_t, br_arm_h]);
            }
        }

        // Отвор за резба M3 на пантата (винт M3x8 отгоре, с водеща фаска 0.4 mm за метчика)
        translate([0, 0, br_arm_z0])
            m3_tapped_hole(kingpin_hole_d, br_arm_h);

        // Отвори за болтовете M3 на стъпалото (със скрита фаска)
        for (sx = br_screw_x)
            translate([sx, br_y0 + br_t / 2, 0])
                m3_countersunk_hole(br_screw_d, br_foot_h);
    }
}

// За печат: ляга на външното лице на колонката (y = 19) - без подпори
module kingpin_bracket_print() {
    translate([0, 0, br_y0 + br_t])
        rotate([-90, 0, 0])
            kingpin_bracket();
}

// Двете скоби, разположени в координатите на стойката
module chassis_brackets() {
    for (side = [-1, 1])
        mirror([side > 0 ? 1 : 0, 0, 0])
            translate([-kingpin_from_center, 0, stand_base_h])
                kingpin_bracket();
}

// ============================================================================
// ПОМОЩНИ МОДУЛИ ЗА ОТВОРИ M3 (СКРИТА ГЛАВА И ВОДЕЩА ФАСКА ЗА МЕТЧИК)
// ============================================================================

// Проходен отвор (z = 0..h) с конусна фаска отгоре за скрита глава M3 (ф5.2 x 1.6 mm)
module m3_countersunk_hole(hole_d, h) {
    eps = 0.05;
    d_top_ext = m3_cs_top_d + (m3_cs_top_d - hole_d) * (eps / m3_cs_depth);
    translate([0, 0, -1])
        cylinder(d = hole_d, h = h + 2);
    translate([0, 0, h - m3_cs_depth])
        cylinder(d1 = hole_d, d2 = d_top_ext, h = m3_cs_depth + eps);
}

// Отвор за резба M3 (z = 0..h) с водеща фаска 0.4 mm x 45° отгоре за подвеждане на метчика
module m3_tapped_hole(hole_d, h) {
    eps = 0.05;
    translate([0, 0, -1])
        cylinder(d = hole_d, h = h + 2);
    translate([0, 0, h - m3_tap_chamf])
        cylinder(d1 = hole_d, d2 = hole_d + 2 * (m3_tap_chamf + eps), h = m3_tap_chamf + eps);
}

// ============================================================================
// ПОМОЩЕН МОДУЛ ЗА ТРИЪГЪЛНИТЕ ДЖОБОВЕ НА ОСНОВАТА
// ============================================================================

module triangular_floor_pockets() {
    bay_x = stand_inner_gap - 2 * center_frame_wall;
    bay_y = stand_depth - 2 * center_frame_wall;
    cells = 3; 
    cell_w = bay_x / cells;

    offset(r = 0.8) offset(r = -0.8) 
    difference() {
        square([bay_x, bay_y], center = true);

        for (i = [0 : cells - 1]) {
            cx = -bay_x / 2 + (i + 0.5) * cell_w;
            translate([cx, 0]) {
                for (ang = [atan2(bay_y, cell_w), -atan2(bay_y, cell_w)]) {
                    rotate([0, 0, ang])
                        square([sqrt(cell_w * cell_w + bay_y * bay_y) + 2, rib_wall], center = true);
                }
            }
            if (i > 0) {
                translate([-bay_x / 2 + i * cell_w, 0])
                    square([rib_wall, bay_y + 2], center = true);
            }
        }
    }
}
