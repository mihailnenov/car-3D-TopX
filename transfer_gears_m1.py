"""
Central 1:1 Motor-to-Transfer Herringbone Gears — m = 1.0 mm, Z = 19 -> 19 (Build123d).

Designed for car-3D-TopX (Pololu 37D 12V 19:1 motor -> central transfer shaft):
  - Exact center distance a = 19.20 mm matching the existing flat 7.40 mm motor
    mount plates in 'Suspension and Chassis.scad' (motor_shaft_z = 54.70 mm,
    transfer_z = 35.50 mm, face width w = 6.00 mm, Y_car = -29.30..-23.30 mm).
  - ISO 21771 transverse module m = 1.0 mm (repo convention matching
    carrier_flange_split.py & planet_gear_small.py), alpha = 20 deg,
    herringbone helix beta = 20 deg, symmetric profile shift x = +0.10383.
  - Zero set screws: snug symmetric press-fit D-bores on both gears.

Parts (Z = 0 sits flat on the print bed, support-free):
  1. Upper Motor Gear (hand = +1):
       - Z = 0.00 .. 6.00 mm: Z=19 herringbone gear (OD 21.19 mm).
       - Z = 6.00 .. 10.00 mm: Ø13.50 mm integral front hub boss (10.0 mm D-shaft grip).
       - Through D-bore for Pololu 37D Ø6.00 / 5.40 mm shaft (+0.14 mm tolerance,
         0.35 mm x 45° lead-in chamfers on both ends).
  2. Lower Driven Gear + Integrated Front Dogbone Drive Cup (hand = -1):
       - Z = 0.00 .. 6.00 mm: Z=19 herringbone gear (OD 21.19 mm).
       - Z = 5.90 .. 6.70 mm: conical transition collar Ø13.40 -> Ø12.00 mm (48.8°).
       - Z = 6.70 .. 14.70 mm: Ø12.00 mm dogbone cup body (cup mouth at Y_car = -38.00 mm,
         ball center at Z = 10.70 mm -> Y_car = -34.00 mm).
       - Rear Ø8.00 / 7.00 mm D-bore (Z = 0.00 .. 5.20 mm, +0.14 mm tolerance,
         self-supporting 45° roof to Z = 7.40 mm) for the central shaft riding in MR128 bearings.
       - Front Ø6.05 mm dogbone ball pocket (Z = 7.40 .. 14.70 mm, 0.80 mm mouth chamfer)
         and two opposite 1.80 mm cross-pin slots (Z = 8.20 .. 13.20 mm, rounded semicircular ends R = 0.90 mm).
  3. Central Transfer Shaft (exact length 15.00 mm):
       - Z = 0.00 .. 8.80 mm: full round Ø7.96 mm journal for the MR128 (8x12x3.5) bearing
         (Y_car = -22.30 .. -13.50 mm, bearing at Y_car = -21.05 .. -17.55 mm).
       - Z = 8.80 .. 9.80 mm: 45° transition ramp into the D-flat (completely outside bearing & gear).
       - Z = 9.80 .. 15.00 mm: 5.20 mm straight D-section (Ø7.96 / 6.96 mm, symmetric 0.09 mm clearance
         inside the lower gear's Ø8.14 / 7.14 mm D-bore, flat aligned on +X).
"""

import math
from pathlib import Path

from build123d import *

try:
    from ocp_vscode import show
    HAS_VIEWER = True
except ImportError:
    HAS_VIEWER = False


# =============================================================================
# PARAMETERS
# =============================================================================
render_mode = "print"         # "print", "mesh", "motor", "driven", "shaft"

# --- Gear Mesh (ISO 21771 transverse module convention matching repo) ---
m = 1.0                       # Transverse module (mm)
z = 19                        # Teeth per gear (1:1 ratio)
a = 19.20                     # Operating center distance (matches existing motor mounts)
alpha_deg = 20.0              # Transverse pressure angle (deg)
beta_deg = 20.0               # Herringbone helix angle (deg)
gear_w = 6.00                 # Toothed face width (mm, Y_car = -29.30 .. -23.30)
backlash_total = 0.14         # Total circumferential backlash at ref. pitch circle (mm)
involute_points = 33          # Points per involute flank

# Derived ISO 21771 geometry
alpha = math.radians(alpha_deg)
r_p = (m * z) / 2.0                                                   # 9.5000 mm
a0 = m * z                                                            # 19.0000 mm
r_b = r_p * math.cos(alpha)                                           # 8.9271 mm
aw = math.acos((a0 / a) * math.cos(alpha))                            # 21.5801 deg
_inv = lambda rad: math.tan(rad) - rad
x_sum = (2 * z) * (_inv(aw) - _inv(alpha)) / (2 * math.tan(alpha))    # +0.20767
x_nom = x_sum / 2.0                                                   # +0.10383 per gear
dy = x_sum - (a - a0) / m                                             # 0.00767 mm
r_a = r_p + m * (1.0 + x_nom - dy)                                    # 10.5962 mm (OD 21.19 mm)
r_d = r_p - m * (1.25 - x_nom)                                        # 8.3538 mm (root D 16.71 mm)

# --- Car Assembly Reference Coordinates (from Suspension and Chassis.scad) ---
gear_y_rear_car = -23.30      # Rear face of both gears (0.30 mm ahead of front plate -23.00)
motor_shaft_z_car = 54.70     # Upper Pololu 37D output shaft axis
transfer_z_car = 35.50        # Lower central transfer shaft axis (54.70 - 35.50 = 19.20)
skid_top_z_car = 23.00        # Top surface of lower skid plate

# --- Part 1: Upper Motor Gear (Pololu 37D Ø6 mm D-shaft, NO set screw) ---
motor_hub_od = 13.50          # Integral front hub boss OD (mm)
motor_total_h = 10.00         # Gear (6.00 mm) + hub (4.00 mm) = 10.00 mm shaft engagement
motor_shaft_d = 6.00          # Pololu 37D shaft nominal OD (mm)
motor_shaft_flat = 5.40       # Pololu 37D flat-to-back dimension (flat at x = +2.40 mm)
motor_bore_tol = 0.14         # Symmetric snug press-fit tolerance (mm)
motor_hub_chamfer = 0.50      # Outer top hub chamfer (mm x 45 deg)
bore_lead_chamfer = 0.35      # Entry chamfer on D-bores (mm x 45 deg)

# --- Part 2: Lower Driven Gear + Integrated Front Dogbone Cup (Ø8 mm D-shaft, NO set screw) ---
driven_collar_od = 13.40      # Base of 48.8 deg transition collar on gear face (Z = 5.90 mm)
collar_z0 = gear_w - 0.10     # Slight overlap into gear face for clean boolean union (5.90 mm)
collar_z1 = 6.70              # End of collar / start of straight cup body
cup_od = 12.00                # Straight dogbone cup outer diameter (mm)
cup_len = 8.00                # Straight cup length (Z = 6.70 .. 14.70 mm)
driven_total_h = collar_z1 + cup_len  # 14.70 mm (cup mouth at Y_car = -38.00 mm)
cup_top_chamfer = 0.40        # Outer top lip chamfer at Z = 14.70 mm

# Rear Ø8.00 mm D-bore (rides on central shaft supported by MR128 8x12x3.5 bearings)
shaft_d = 8.00                # Central shaft nominal OD (mm)
shaft_flat = 7.00             # Central shaft flat-to-back dimension (flat at x = +3.00 mm)
shaft_bore_tol = 0.14         # Symmetric snug press-fit tolerance (mm)
shaft_bore_depth = 5.20       # Straight D-bore depth (Z = 0.00 .. 5.20 mm)
shaft_roof_top_z = 7.40       # 45 deg conical roof transition Z = 5.20 .. 7.40 (R 4.07 -> 1.87 mm)

# --- Part 3: Central Transfer Shaft (exact 15.00 mm, rides in MR128 + lower gear D-bore) ---
shaft_len = 15.00             # Exact total shaft length (mm, Z = 0.00 .. 15.00)
shaft_print_od = 7.96         # -0.04 mm smooth fit inside MR128 8.000 mm inner race (0.09 mm radial clr in gear bore)
shaft_print_flat_x = 2.98     # Flat cut at x = +2.98 mm -> 6.96 mm across flat (0.09 mm flat clr in 7.14 mm bore)
shaft_d_engage_len = shaft_bore_depth  # 5.20 mm straight D-section (Z = 9.80 .. 15.00 mm)
shaft_ramp_len = 1.00         # 45 deg transition ramp (Z = 8.80 .. 9.80 mm, outside gear & MR128)
shaft_end_chamfer = 0.35      # 45 deg lead-in chamfer on both ends (Z = 0.00 and Z = 15.00)

# Front dogbone ball pocket & cross-pin slots (ball center Z = 10.70 -> Y_car = -34.00)
cup_id = 6.05                 # Internal bore for Ø5.80 mm dogbone ball (+0.25 mm clearance)
cup_mouth_chamfer = 0.80      # 45 deg mouth lead-in (Ø6.05 -> Ø7.65 mm)
slot_w = 1.80                 # Cross-pin slot width for Ø1.50 mm pin (R = 0.90 mm rounded ends)
slot_z_bot = 8.20             # Slot lower edge (mm)
slot_z_top = 13.20            # Slot upper edge (leaves 1.50 mm retaining ring at Z = 13.20 .. 14.70)

# --- Export ---
OUT_DIR = Path(__file__).resolve().parent / "build"
STL_TOL = 0.002
STL_ANG_TOL = 0.1


# =============================================================================
# GEOMETRY HELPERS
# =============================================================================
def single_tooth_face() -> Face:
    """Single ISO 21771 involute tooth wedge centered on +X."""
    t_max = math.sqrt((r_a / r_b) ** 2 - 1.0)
    t_min = math.sqrt((r_d / r_b) ** 2 - 1.0) if r_d > r_b else 0.0
    t_p = math.sqrt((r_p / r_b) ** 2 - 1.0)
    inv_p = math.degrees(t_p) - math.degrees(math.atan(t_p))

    s_p = (math.pi * m / 2.0) + 2.0 * m * x_nom * math.tan(alpha) - (backlash_total / 2.0)
    s_angle = math.degrees(s_p / r_p)
    offset = s_angle / 2.0 + inv_p

    pts = []
    for i in range(involute_points):
        t = t_min + i * (t_max - t_min) / (involute_points - 1)
        r = r_b * math.sqrt(1.0 + t * t)
        theta = math.degrees(t) - math.degrees(math.atan(t))
        ang = math.radians(offset - theta)
        pts.append(Vector(r * math.cos(ang), r * math.sin(ang)))

    mirror_pts = [Vector(p.X, -p.Y) for p in pts]
    origin = Vector(0.0, 0.0)
    wire = Wire([
        Edge.make_line(origin, mirror_pts[0]),
        Edge.make_spline(mirror_pts),
        Edge.make_line(mirror_pts[-1], pts[-1]),
        Edge.make_spline(list(reversed(pts))),
        Edge.make_line(pts[0], origin),
    ])
    return Face(wire)


def gear_2d_profile() -> Face:
    """Full 2D Z=19 involute profile with tooth centered on +X (valley on -X for odd Z)."""
    tooth = single_tooth_face()
    profile = Face(Wire.make_circle(r_d + 0.05))
    for i in range(z):
        profile = profile.fuse(tooth.rotate(Axis.Z, i * 360.0 / z))
    return profile.clean().faces()[0]


def herringbone_gear_3d(hand: int = 1) -> Part:
    """Exact helicoidal herringbone gear body spanning Z = 0 .. gear_w."""
    half_h = gear_w / 2.0
    twist_deg = hand * math.degrees(half_h * math.tan(math.radians(beta_deg)) / r_p)
    prof = gear_2d_profile()
    lower = Solid.extrude_linear_with_rotation(
        prof, center=(0, 0, 0), normal=(0, 0, half_h), angle=-twist_deg
    )
    upper = Solid.extrude_linear_with_rotation(
        Pos(0, 0, half_h) * prof.rotate(Axis.Z, -twist_deg),
        center=(0, 0, half_h), normal=(0, 0, half_h), angle=twist_deg
    )
    return (lower + upper).clean()


def make_d_profile_face(nom_d: float, nom_flat: float, tol: float) -> Face:
    """Symmetric press-fit D-shape 2D face (flat perpendicular to +X)."""
    bore_r = (nom_d + tol) / 2.0
    flat_x = (nom_flat - nom_d / 2.0) + (tol / 2.0)
    span = bore_r * 3.0
    with BuildSketch() as sk:
        Circle(bore_r)
        with Locations(((flat_x - span / 2.0), 0.0)):
            Rectangle(span, span, mode=Mode.INTERSECT)
    return sk.sketch.faces()[0]


def make_outer_top_chamfer_cutter(outer_r: float, z_top: float, ch: float) -> Solid:
    """Annular wedge subtracting a 45 deg chamfer off an outer top cylinder edge."""
    pts = [
        (outer_r - ch, z_top + 0.05),
        (outer_r + 0.50, z_top + 0.05),
        (outer_r + 0.50, z_top - ch - 0.50),
        (outer_r, z_top - ch),
        (outer_r - ch, z_top),
    ]
    with BuildSketch(Plane.XZ) as sk:
        Polygon(*pts, align=None)
    return revolve(sk.sketch, axis=Axis.Z, revolution_arc=360.0)


def make_outer_bot_chamfer_cutter(outer_r: float, z_bot: float, ch: float) -> Solid:
    """Annular wedge subtracting a 45 deg chamfer off an outer bottom cylinder edge."""
    pts = [
        (outer_r - ch, z_bot - 0.05),
        (outer_r + 0.50, z_bot - 0.05),
        (outer_r + 0.50, z_bot + ch + 0.50),
        (outer_r, z_bot + ch),
        (outer_r - ch, z_bot),
    ]
    with BuildSketch(Plane.XZ) as sk:
        Polygon(*pts, align=None)
    return revolve(sk.sketch, axis=Axis.Z, revolution_arc=360.0)


def make_rounded_pin_slot_cutter(x_span: float) -> Solid:
    """Cross-pin slot along +-X with rounded semicircular ends (stadium slot, R = 0.90 mm)."""
    z_mid = 0.5 * (slot_z_bot + slot_z_top)
    slot_len = slot_z_top - slot_z_bot
    with BuildSketch(Plane.YZ) as sk:
        with Locations((0.0, z_mid)):
            SlotOverall(slot_len, slot_w, rotation=90)
    cutter = extrude(sk.sketch, amount=x_span / 2.0, both=True)
    bb = cutter.bounding_box()
    hw = slot_w / 2.0
    assert (
        abs(bb.min.Y - (-hw)) < 1e-4
        and abs(bb.max.Y - hw) < 1e-4
        and abs(bb.min.Z - slot_z_bot) < 1e-4
        and abs(bb.max.Z - slot_z_top) < 1e-4
    ), f"Unexpected slot cutter bbox: Y=[{bb.min.Y:.4f}, {bb.max.Y:.4f}], Z=[{bb.min.Z:.4f}, {bb.max.Z:.4f}]"
    return cutter


# =============================================================================
# PART BUILDERS
# =============================================================================
def build_motor_gear() -> Part:
    """Upper Z=19 motor gear (hand = +1) for Pololu 37D Ø6.00/5.40 D-shaft."""
    teeth = herringbone_gear_3d(hand=1)
    hub = Pos(0, 0, gear_w - 0.10) * Solid.make_cylinder(
        motor_hub_od / 2.0, motor_total_h - gear_w + 0.10
    )
    body = (teeth + hub).clean()

    d_face = make_d_profile_face(motor_shaft_d, motor_shaft_flat, motor_bore_tol)
    d_bore = extrude(Plane.XY.offset(-1.0) * d_face, amount=motor_total_h + 2.0)

    bore_r = (motor_shaft_d + motor_bore_tol) / 2.0
    bot_ch = Solid.make_cone(bore_r + bore_lead_chamfer, bore_r, bore_lead_chamfer + 0.01)
    top_ch = Pos(0, 0, motor_total_h - bore_lead_chamfer) * Solid.make_cone(
        bore_r, bore_r + bore_lead_chamfer, bore_lead_chamfer + 0.01
    )
    hub_ch = make_outer_top_chamfer_cutter(motor_hub_od / 2.0, motor_total_h, motor_hub_chamfer)

    return (body - d_bore - bot_ch - top_ch - hub_ch).clean()


def build_driven_gear_with_cup() -> Part:
    """Lower Z=19 driven gear (hand = -1) with Ø8 D-bore & integrated dogbone cup."""
    teeth = herringbone_gear_3d(hand=-1)
    collar = Pos(0, 0, collar_z0) * Solid.make_cone(
        driven_collar_od / 2.0, cup_od / 2.0, collar_z1 - collar_z0
    )
    cup_body = Pos(0, 0, collar_z1 - 0.10) * Solid.make_cylinder(
        cup_od / 2.0, cup_len + 0.10
    )
    body = (teeth + collar + cup_body).clean()

    # Rear Ø8.00 / 7.00 mm D-bore (Z = 0.00 .. 5.20 mm) + 45 deg roof (Z = 5.20 .. 7.40 mm)
    shaft_bore_r = (shaft_d + shaft_bore_tol) / 2.0                  # 4.07 mm
    roof_h = shaft_roof_top_z - shaft_bore_depth                      # 2.20 mm
    roof_top_r = shaft_bore_r - roof_h                                # 1.87 mm (exact 45 deg)
    d_face = make_d_profile_face(shaft_d, shaft_flat, shaft_bore_tol)
    d_bore = extrude(Plane.XY.offset(-1.0) * d_face, amount=shaft_bore_depth + 1.0)
    d_roof = Pos(0, 0, shaft_bore_depth) * Solid.make_cone(shaft_bore_r, roof_top_r, roof_h + 0.05)
    d_lead = Solid.make_cone(
        shaft_bore_r + bore_lead_chamfer, shaft_bore_r, bore_lead_chamfer + 0.01
    )

    # Front Ø6.05 mm dogbone ball pocket (Z = 7.40 .. 14.70 mm) + mouth chamfer + pin slots
    cup_bore = Pos(0, 0, shaft_roof_top_z - 0.05) * Solid.make_cylinder(
        cup_id / 2.0, driven_total_h - shaft_roof_top_z + 1.05
    )
    mouth_ch = Pos(0, 0, driven_total_h - cup_mouth_chamfer) * Solid.make_cone(
        cup_id / 2.0, cup_id / 2.0 + cup_mouth_chamfer, cup_mouth_chamfer + 0.05
    )
    pin_slots = make_rounded_pin_slot_cutter(cup_od + 4.0)
    top_ch = make_outer_top_chamfer_cutter(cup_od / 2.0, driven_total_h, cup_top_chamfer)

    return (body - d_bore - d_roof - d_lead - cup_bore - mouth_ch - pin_slots - top_ch).clean()


def build_central_shaft() -> Part:
    """Exact 15.00 mm central transfer shaft (round Ø7.96 journal + 45° ramp + Ø7.96/6.96 D-end)."""
    r = shaft_print_od / 2.0
    z_d0 = shaft_len - shaft_d_engage_len
    z_ramp0 = z_d0 - shaft_ramp_len

    body = Part(Solid.make_cylinder(r, shaft_len).wrapped)

    flat_pts = [
        (shaft_print_flat_x, z_d0),
        (r + 0.02, z_ramp0),
        (r + 2.0, z_ramp0),
        (r + 2.0, shaft_len + 1.0),
        (shaft_print_flat_x, shaft_len + 1.0),
    ]
    with BuildSketch(Plane.XZ) as sk:
        Polygon(*flat_pts, align=None)
    d_cutter = extrude(sk.sketch, amount=shaft_print_od, both=True)

    top_ch = make_outer_top_chamfer_cutter(r, shaft_len, shaft_end_chamfer)
    bot_ch = make_outer_bot_chamfer_cutter(r, 0.0, shaft_end_chamfer)

    shaft = (body - d_cutter - top_ch - bot_ch).clean()
    bb = shaft.bounding_box()
    assert abs(bb.min.Z) < 1e-4 and abs(bb.max.Z - shaft_len) < 1e-4, (
        f"Unexpected shaft Z bounds: [{bb.min.Z:.4f}, {bb.max.Z:.4f}]"
    )
    assert shaft.is_valid, "Central shaft solid is invalid!"
    return shaft


def place_shaft_in_car_coords(shaft: Part, rot_deg: float = 0.0) -> Part:
    """Place the 15.00 mm shaft seated coaxially & flat-aligned inside the driven gear D-bore."""
    local_shift_z = -(shaft_len - shaft_d_engage_len)  # -9.80 mm: D-end Z=9.8..15 -> gear Z=0..5.2
    return Pos(0, gear_y_rear_car, transfer_z_car) * (
        Rot(90, 0, 0) * (Pos(0, 0, local_shift_z) * shaft).rotate(Axis.Z, 90.0 - rot_deg)
    )


def place_in_car_coords(motor_gear: Part, driven_gear: Part, rot_deg: float = 0.0) -> tuple[Part, Part]:
    """Place both parts in Suspension and Chassis.scad coordinates (+Z_print -> -Y_car).

    Rotating motor by +90 deg around its Z axis puts a tooth valley at -Y_print
    (facing -Z_car toward the driven gear) and rotating driven by +90 deg puts
    a tooth peak at +Y_print (facing +Z_car into the motor valley) for odd Z = 19.
    """
    m_car = Pos(0, gear_y_rear_car, motor_shaft_z_car) * (
        Rot(90, 0, 0) * motor_gear.rotate(Axis.Z, 90.0 + rot_deg)
    )
    d_car = Pos(0, gear_y_rear_car, transfer_z_car) * (
        Rot(90, 0, 0) * driven_gear.rotate(Axis.Z, 90.0 - rot_deg)
    )
    return m_car, d_car


def export_part(part: Part, name: str, export_stl_file: bool = True) -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    step_path = OUT_DIR / f"{name}.step"
    export_step(part, str(step_path))
    if export_stl_file:
        stl_path = OUT_DIR / f"{name}.stl"
        export_stl(part, str(stl_path), tolerance=STL_TOL, angular_tolerance=STL_ANG_TOL)
    bb = part.bounding_box()
    sz = bb.size
    print(f"Exported {name}: {sz.X:.2f} x {sz.Y:.2f} x {sz.Z:.2f} mm, "
          f"vol={part.volume:.1f} mm^3, valid={part.is_valid}")


# =============================================================================
# VERIFICATION & EXPORTS
# =============================================================================
def verify_mesh_and_clearances(motor_gear: Part, driven_gear: Part, central_shaft: Part) -> None:
    print("=== GEAR PARAMETERS ===")
    print(f"m_t={m:.2f} mm, Z={z}:{z}, a={a:.2f} mm, alpha={alpha_deg:.1f} deg, beta={beta_deg:.1f} deg")
    print(f"r_p={r_p:.4f}, r_b={r_b:.4f}, alpha_w={math.degrees(aw):.4f} deg, x={x_nom:+.5f}, dy={dy:.5f}")
    print(f"OD={2*r_a:.3f} mm (r_a={r_a:.4f}), root D={2*r_d:.3f} mm (r_d={r_d:.4f})")

    m_car, d_car = place_in_car_coords(motor_gear, driven_gear, rot_deg=0.0)
    s_car = place_shaft_in_car_coords(central_shaft, rot_deg=0.0)
    mb, db, sb = m_car.bounding_box(), d_car.bounding_box(), s_car.bounding_box()
    print("\n=== CAR-COORDINATE PLACEMENT CHECK ===")
    print(f"Motor gear  Y=[{mb.min.Y:.2f}, {mb.max.Y:.2f}], Z=[{mb.min.Z:.2f}, {mb.max.Z:.2f}]")
    print(f"Driven+cup  Y=[{db.min.Y:.2f}, {db.max.Y:.2f}], Z=[{db.min.Z:.2f}, {db.max.Z:.2f}]")
    print(f"Shaft 15mm  Y=[{sb.min.Y:.2f}, {sb.max.Y:.2f}] (len={sb.size.Y:.4f} mm), "
          f"Z=[{sb.min.Z:.2f}, {sb.max.Z:.2f}], valid={central_shaft.is_valid}")
    print(f"Expected:   gear faces Y=[-29.30, -23.30], cup mouth Y=-38.00, ball Y=-34.00, shaft Y=[-28.50, -13.50]")
    print(f"Skid plate clr (transfer_z - r_a - skid_top): {(transfer_z_car - r_a - skid_top_z_car):+.2f} mm")
    print(f"Cup-to-motor-gear radial clr (a - cup_r - r_a): {(a - cup_od / 2.0 - r_a):+.2f} mm")

    inter_sd = s_car & d_car
    inter_sm = s_car & m_car
    print(f"Shaft-vs-driven-gear clash = {(inter_sd.volume if inter_sd else 0.0):.6f} mm^3")
    print(f"Shaft-vs-motor-gear  clash = {(inter_sm.volume if inter_sm else 0.0):.6f} mm^3")

    print("\n=== 3D MESH CLASH CHECK (car coordinates) ===")
    for deg in [0.0, 3.0, 6.0, 9.47, 12.0, 15.0]:
        mc, dc = place_in_car_coords(motor_gear, driven_gear, rot_deg=deg)
        inter = mc & dc
        vol = inter.volume if inter else 0.0
        print(f"  rot={deg:5.2f} deg -> clash = {vol:.6f} mm^3")

    # Angular backlash window
    m0, _ = place_in_car_coords(motor_gear, driven_gear, rot_deg=0.0)
    def find_contact(sign: int) -> float:
        lo, hi = 0.0, 2.0
        for _ in range(18):
            mid = 0.5 * (lo + hi)
            dc = Pos(0, gear_y_rear_car, transfer_z_car) * (
                Rot(90, 0, 0) * driven_gear.rotate(Axis.Z, 90.0 + sign * mid)
            )
            inter = m0 & dc
            if (inter.volume if inter else 0.0) > 1e-5:
                hi = mid
            else:
                lo = mid
        return lo

    bl_plus = find_contact(+1)
    bl_minus = find_contact(-1)
    bl_arc_mm = math.radians(bl_plus + bl_minus) * (a / 2.0)
    print(f"Backlash window: -{bl_minus:.3f} deg .. +{bl_plus:.3f} deg "
          f"(total {bl_plus + bl_minus:.3f} deg = {bl_arc_mm:.4f} mm at operating pitch circle)")


if __name__ == "__main__":
    motor_gear = build_motor_gear()
    driven_gear = build_driven_gear_with_cup()
    central_shaft = build_central_shaft()

    assert motor_gear.is_valid, "Motor gear solid is invalid!"
    assert driven_gear.is_valid, "Driven gear+cup solid is invalid!"
    assert central_shaft.is_valid, "Central shaft solid is invalid!"

    print("\n=== EXPORTS ===")
    export_part(motor_gear, "Transfer Motor Gear Z19 M1")
    export_part(driven_gear, "Transfer Driven Gear Cup Z19 M1")
    export_part(central_shaft, "Transfer Central Shaft 15mm")

    pair_print = Compound([Pos(-13.0, 0, 0) * motor_gear, Pos(13.0, 0, 0) * driven_gear])
    export_part(pair_print, "Transfer Gears Z19 M1 Pair")

    kit_print = Compound([
        Pos(-13.0, 0, 0) * motor_gear,
        Pos(13.0, 0, 0) * driven_gear,
        Pos(31.0, 0, 0) * central_shaft,
    ])
    export_part(kit_print, "Transfer Gears + Shaft 15mm Kit")

    m_car, d_car = place_in_car_coords(motor_gear, driven_gear, rot_deg=0.0)
    s_car = place_shaft_in_car_coords(central_shaft, rot_deg=0.0)
    meshed = Compound([m_car, d_car, s_car])
    export_part(meshed, "Transfer Gears Z19 M1 Meshed", export_stl_file=False)

    print("")
    verify_mesh_and_clearances(motor_gear, driven_gear, central_shaft)

    if HAS_VIEWER:
        try:
            if render_mode == "mesh":
                show(m_car, d_car, s_car,
                     names=["Motor Gear Z19", "Driven Gear+Cup Z19", "Central Shaft 15mm"],
                     colors=["Crimson", "DarkOrange", "Gold"], port=3939)
            elif render_mode == "motor":
                show(motor_gear, names=["Motor Gear Z19"], colors=["Crimson"], port=3939)
            elif render_mode == "driven":
                show(driven_gear, names=["Driven Gear+Cup Z19"], colors=["DarkOrange"], port=3939)
            elif render_mode == "shaft":
                show(central_shaft, names=["Central Shaft 15mm"], colors=["Gold"], port=3939)
            else:
                show(Pos(-13.0, 0, 0) * motor_gear, Pos(13.0, 0, 0) * driven_gear,
                     Pos(31.0, 0, 0) * central_shaft,
                     names=["Motor Gear Z19", "Driven Gear+Cup Z19", "Central Shaft 15mm"],
                     colors=["Crimson", "DarkOrange", "Gold"], port=3939)
        except Exception as e:
            print(f"Viewer notice: {e}")
