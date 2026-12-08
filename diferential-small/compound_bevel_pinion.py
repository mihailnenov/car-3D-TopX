"""
Compound Helical (Herringbone) + Spiral Bevel Pinion & Mating Dogbone Bevel Cup (Build123d).

Designed for the center drivetrain of car-3D-TopX:
  1. Compound Pinion (monolithic, Z-up on print bed):
       - 16T herringbone gear (m = 1.2, beta = 20 deg, w = 6.0 mm, hand = -1),
         meshing with the 27T differential carrier flange at a_drive = 25.85 mm.
       - Connecting neck (dia 12.0 mm) clearing the differential planets (radial >= 0.84 mm).
       - 17T RH spiral bevel gear (m = 0.90, 90 deg 1:1 pair, face_width = 5.5 mm,
         spiral_angle = 30 deg) positioned so its pitch apex sits at X = 0.000 mm
         (car centerline).
       - Deep Ø8.08 mm bore (Z = 0.00 .. 12.50 mm) from the herringbone end holding
         two MR85 (5x8x2.5 mm) bearings at 10.0 mm span, separated by a printable
         Ø7.95 / Ø6.60 x 7.50 mm spacer sleeve, plus a Ø5.30 mm through-bore out
         the bevel toe for the stationary 5.0 mm shaft.
  2. Mating 17T LH Spiral Bevel with Integrated Dogbone Drive Cup:
       - Centered on the car centerline (X = 0.000 mm), axis along +Y, meshing 1:1
         at 90 deg with the compound bevel.
       - Integrated rear shaft/cup (OD 10.10 mm for 6700 10x15x4 mm bearing,
         ID 6.05 mm pocket with 45 deg roof, and 1.80 mm rounded-arch cross-pin
         slots for a 5.8 mm dogbone ball + 1.5 mm pin).
"""

import math
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from build123d import *
from OCP.BRepBuilderAPI import BRepBuilderAPI_MakeSolid, BRepBuilderAPI_Sewing
from OCP.BRepOffsetAPI import BRepOffsetAPI_ThruSections
from OCP.ShapeFix import ShapeFix_Solid
from OCP.TopoDS import TopoDS

from carrier_flange_split import carrier_flange, herringbone_gear_3d

try:
    from ocp_vscode import Camera, show
    from ocp_vscode.comms import port_check
    HAS_VIEWER = True
except ImportError:
    HAS_VIEWER = False


# =============================================================================
# PARAMETERS
# =============================================================================
render_mode = "mesh"        # "mesh" (car coords + clash checks), "print", "compound", "mate"

# Differential flange (from Flanges + Planet Gears.scad / carrier_flange_split.py)
ring_m = 1.2
ring_z = 27
ring_x = 0.00
ring_beta = 20.0
flange_thick = 6.0
carrier_gap = 28.0
planet_env_r = 16.724       # R_sp (10.561) + planet tip radius (6.1625)
planet_half_span = 10.6     # Planet teeth cover X = -10.6 .. +10.6 mm

# Compound herringbone section (12 + 4 = 16T)
hb_z = 16
hb_x = 0.00
hb_w = 6.0
hb_hand = -1
a_drive = ring_m * ((ring_z + hb_z) / 2 + (ring_x + hb_x) * 0.85) + 0.05  # 25.85 mm

# Spiral bevel section (20 - 3 = 17T, 1:1 @ 90 deg)
bevel_z = 17
bevel_mate_z = 17
bevel_m = 0.90
face_width = 5.5            # Full tooth face width across the 45 deg pitch cone
spiral_angle = 30.0
pressure_angle = 20.0
backlash = 0.10
spiral_type = "logarithmic"
addendum_coef = 1.0
dedendum_coef = 1.2

# Compound assembly & print-bed layout (Z=0 is outer face of herringbone, X_car=-20)
compound_apex_z = carrier_gap / 2 + flange_thick  # 20.00 mm -> apex at X_car = 0.000
neck_dia = 12.0                                   # Fits inside HB root (16.20) & bevel heel root (13.77)

# Dual MR85 (ID 5.0 x OD 8.0 x W 2.5 mm) bearing bore + internal spacer sleeve
mr85_id = 5.0
mr85_od = 8.0
mr85_w = 2.5
brg_seat_d = 8.08                                 # Deep bore for 2x MR85 (loaded from Z=0 end, +0.08 mm fit)
brg_bore_top_z = 12.50                            # Top stop for inner MR85 (Z = 10.00..12.50 under bevel heel)
shaft_pass_d = 5.30                               # 5.0 mm stationary shaft through-bore out the bevel toe
brg_lead_chamfer = 0.30                           # Entry chamfer at Z=0 & toe
spacer_od = 7.95                                  # Printable spacer sleeve between MR85 outer races
spacer_id = 6.60
spacer_len = brg_bore_top_z - 2 * mr85_w          # 7.50 mm (holds inner bearing at Z = 10.00..12.50)

# Mating 17T bevel + dogbone drive cup (exact wheel hub cup from "Wheel Axle with Integrated Drive Cup.scad")
cup_tol = 0.10                                    # Press-fit tolerance for 2x 6700 (10x15x4 mm) bearings
cup_len = 8.0                                     # Z = 0.0 .. 8.0 mm straight OD 10.10 mm
cup_od = 10.0 + cup_tol                           # 10.10 mm
cup_neck_od = 12.0                                # 90 deg bearing-stop shoulder at Z = 8.0 mm
mate_hub_h = 11.5                                 # Apex Z = 19.15 -> back cone hits D=12 at Z=9.85 (1.85 mm collar)
cup_id = 6.0                                      # 6.00 mm internal bore (2.05 mm wall thickness)
slot_margin = 1.5                                 # 1.5 mm retaining ring at Z = 0..1.5 and 6.5..8.0
slot_w = 1.80                                     # 5.0 mm long closed slot (Z = 1.5..6.5) for 1.5 mm pin
cup_vent_d = 2.5                                  # Central through-bore 2.5 mm (matches wheel hub)

# Mesh phasing angles (deg) - centered in zero-clash backlash windows
hb_phase_deg = 5.625
bevel_phase_deg = -0.40

# Resolution & export
flank_points = 14
cone_sections = 9
stl_tolerance = 0.005
stl_angular_tolerance = 0.1
OUT_DIR = HERE


# =============================================================================
# SPHERICAL INVOLUTE BEVEL HELPERS (from spiral_bevel_gear_m125.py)
# =============================================================================
def sph_involute(psi: float, base_angle: float) -> tuple[float, float]:
    sb, cb = math.sin(base_angle), math.cos(base_angle)
    a = psi * sb
    cx, cy, cz = sb * math.cos(psi), sb * math.sin(psi), cb
    tx, ty = -math.sin(psi), math.cos(psi)
    px = cx * math.cos(a) - tx * math.sin(a)
    py = cy * math.cos(a) - ty * math.sin(a)
    pz = cz * math.cos(a)
    return math.acos(max(-1.0, min(1.0, pz))), math.atan2(py, px)


def psi_for_polar(polar: float, base_angle: float) -> float:
    lo, hi = 0.0, math.pi / math.sin(base_angle)
    for _ in range(80):
        mid = 0.5 * (lo + hi)
        if sph_involute(mid, base_angle)[0] < polar:
            lo = mid
        else:
            hi = mid
    return 0.5 * (lo + hi)


class BevelGeometry:
    def __init__(self, z: int, z_mate: int, m_val: float, fw: float, apex_z: float):
        self.z = z
        self.m = m_val
        self.fw = fw
        self.delta = math.atan2(z, z_mate)
        self.r_po = m_val * z / 2
        self.cd_o = self.r_po / math.sin(self.delta)
        self.cd_i = self.cd_o - fw
        if self.cd_i <= 0:
            raise ValueError("face_width is larger than the cone distance")
        self.apex_z = apex_z
        self.theta_a = self.delta + addendum_coef * m_val / self.cd_o
        self.theta_f = self.delta - dedendum_coef * m_val / self.cd_o
        self.delta_b = math.asin(math.sin(self.delta) * math.cos(math.radians(pressure_angle)))

    def cone_point(self, cd: float, polar: float) -> tuple[float, float]:
        return cd * math.sin(polar), self.apex_z - cd * math.cos(polar)

    def cone_x_perp(self, cd: float, polar: float) -> tuple[float, float]:
        return self.cone_point(cd / math.cos(polar - self.delta), polar)

    def perp_axis_z(self, cd: float) -> float:
        r, z = self.cone_point(cd, self.delta)
        return z - r * math.tan(self.delta)

    def tooth_profile(self) -> tuple[list[tuple[float, float]], float, float]:
        m_ang = self.m / self.cd_o
        polar_lo = self.theta_f - 0.5 * m_ang
        polar_hi = self.theta_a + 0.3 * m_ang
        half_t = math.pi / (2 * self.z) - (backlash / 2) / self.r_po
        lam_p = sph_involute(psi_for_polar(self.delta, self.delta_b), self.delta_b)[1]
        offset = -lam_p - half_t

        pts = []
        if polar_lo < self.delta_b:
            n_rad = 3
            for k in range(n_rad):
                p = polar_lo + (self.delta_b - polar_lo) * k / n_rad
                pts.append((p, offset))
            psi_lo = 0.0
        else:
            psi_lo = psi_for_polar(polar_lo, self.delta_b)
        psi_hi = psi_for_polar(polar_hi, self.delta_b)
        for k in range(flank_points):
            u = 0.5 - 0.5 * math.cos(math.pi * k / (flank_points - 1))
            polar, lam = sph_involute(psi_lo + (psi_hi - psi_lo) * u, self.delta_b)
            pts.append((polar, lam + offset))

        if pts[-1][1] >= 0:
            raise ValueError("Tooth becomes pointed: reduce addendum/backlash or add teeth")
        return pts, polar_lo, polar_hi

    def twist(self, cd: float, hand: int) -> float:
        k = math.tan(math.radians(spiral_angle)) / math.sin(self.delta)
        if spiral_type == "logarithmic":
            return hand * k * math.log(self.cd_o / cd)
        return hand * k * (self.cd_o - cd) / self.cd_o


def sphere_pt(g: BevelGeometry, cd: float, polar: float, az: float) -> Vector:
    return Vector(
        cd * math.sin(polar) * math.cos(az),
        cd * math.sin(polar) * math.sin(az),
        g.apex_z - cd * math.cos(polar),
    )


def make_bevel_tooth(g: BevelGeometry, hand: int) -> Solid:
    flank, polar_lo, polar_hi = g.tooth_profile()
    ext = max(0.5, 0.75 * g.m)
    wires = []
    for s in range(cone_sections):
        cd = (g.cd_o + ext) - (g.fw + 2 * ext) * s / (cone_sections - 1)
        tw = g.twist(cd, hand)
        left = [sphere_pt(g, cd, p, a + tw) for p, a in flank]
        right = [sphere_pt(g, cd, p, -a + tw) for p, a in reversed(flank)]
        tip_mid = sphere_pt(g, cd, polar_hi, tw)
        root_mid = sphere_pt(g, cd, polar_lo, tw)
        edges = [
            Edge.make_spline(left),
            Edge.make_three_point_arc(left[-1], tip_mid, right[0]),
            Edge.make_spline(right),
            Edge.make_three_point_arc(right[-1], root_mid, left[0]),
        ]
        wires.append(Wire(edges))

    loft_shell = BRepOffsetAPI_ThruSections(False, False)
    for w in wires:
        loft_shell.AddWire(w.wrapped)
    loft_shell.Build()
    sew = BRepBuilderAPI_Sewing(1e-4)
    sew.Add(loft_shell.Shape())
    sew.Add(Face.make_surface(wires[0]).wrapped)
    sew.Add(Face.make_surface(wires[-1]).wrapped)
    sew.Perform()
    fix = ShapeFix_Solid(BRepBuilderAPI_MakeSolid(TopoDS.Shell(sew.SewedShape())).Solid())
    fix.Perform()
    tooth = Solid(TopoDS.Solid(fix.Solid()))
    if not tooth.is_valid or tooth.volume <= 0:
        raise RuntimeError("Bevel tooth loft failed")
    return tooth


def revolve_rz(points: list[tuple[float, float]]) -> Part:
    face = Face(Wire.make_polygon([Vector(r, 0, z) for r, z in points], close=True))
    return revolve(face, axis=Axis.Z)


def make_bevel_gear_body(z: int, z_mate: int, m_val: float, fw: float,
                         hand: int, apex_z: float) -> tuple[Part, BevelGeometry]:
    g = BevelGeometry(z, z_mate, m_val, fw, apex_z)
    heel_tip = g.cone_x_perp(g.cd_o, g.theta_a)
    toe_root = g.cone_x_perp(g.cd_i, g.theta_f)
    toe_tip = g.cone_x_perp(g.cd_i, g.theta_a)
    z_back_axis = g.perp_axis_z(g.cd_o)
    z_top = toe_root[1]

    big = 3 * g.cd_o
    root_cone = revolve_rz([(0, g.apex_z), g.cone_point(big, g.theta_f),
                            (0, g.apex_z - big * math.cos(g.theta_f))])
    tooth = make_bevel_tooth(g, hand)
    teeth_solids = [tooth.rotate(Axis.Z, 360 * k / z) for k in range(z)]

    envelope = revolve_rz([(0, z_back_axis), heel_tip, toe_tip, toe_root, (0, z_top)])
    gear = (root_cone + teeth_solids) & envelope
    return gear, g


# =============================================================================
# 1. COMPOUND PINION: 16T HERRINGBONE + NECK + 17T SPIRAL BEVEL
# =============================================================================
def make_compound_pinion() -> tuple[Part, BevelGeometry]:
    # A. 16T herringbone pinion at Z = 0.00 .. 6.00
    hb = herringbone_gear_3d(hb_z, ring_m, hb_w, ring_beta, hb_x, hand=hb_hand)

    # Bottom bed trim on herringbone (clean Z = 0 face)
    hb_od = ring_m * (hb_z + 2 + 2 * hb_x)
    bed_trim = revolve_rz([(0, 0), (hb_od, 0), (hb_od, 100), (0, 100)])
    hb = hb & bed_trim

    # B. 17T RH spiral bevel with apex at Z = 20.00 (maps to X_car = 0.000)
    bevel, g = make_bevel_gear_body(bevel_z, bevel_mate_z, bevel_m, face_width,
                                    hand=1, apex_z=compound_apex_z)

    # C. Connecting cylindrical neck (dia 12.0 mm): spans from Z = hb_w - 0.5 to inside bevel back
    z_back_axis = g.perp_axis_z(g.cd_o)
    heel_root_r, heel_root_z = g.cone_x_perp(g.cd_o, g.theta_f)
    neck_r = neck_dia / 2
    neck_top_z = z_back_axis + neck_r + 1.5  # Deep enough to stay inside bevel body cleanly
    neck = Pos(0, 0, hb_w - 0.5) * Cylinder(
        neck_r, neck_top_z - (hb_w - 0.5), align=(Align.CENTER, Align.CENTER, Align.MIN))

    # D. Combine herringbone + neck + bevel
    part = hb + neck + bevel

    # E. Deep Ø8.08 mm bore (Z = 0 .. 12.50 mm) for two MR85 bearings + 45 deg roof + Ø5.30 mm toe bore
    toe_z = g.cone_x_perp(g.cd_i, g.theta_f)[1]
    seat_r = brg_seat_d / 2
    pass_r = shaft_pass_d / 2
    ch = brg_lead_chamfer
    taper_z = brg_bore_top_z + (seat_r - pass_r)  # 45 deg support-free stop at 12.50 -> 13.89 mm
    bore_and_pockets = revolve_rz([
        (0, -1.0),
        (seat_r + ch, -1.0),
        (seat_r + ch, 0.0),
        (seat_r, ch),
        (seat_r, brg_bore_top_z),
        (pass_r, taper_z),
        (pass_r, toe_z - ch),
        (pass_r + ch, toe_z),
        (pass_r + ch, toe_z + 1.0),
        (0, toe_z + 1.0),
    ])
    part = part - bore_and_pockets
    return part, g


def make_mr85_spacer() -> Part:
    """Printable internal spacer sleeve separating the two MR85 outer races."""
    r_in = spacer_id / 2
    r_out = spacer_od / 2
    c = 0.20
    return revolve_rz([
        (r_in + c, 0.0),
        (r_out - c, 0.0),
        (r_out, c),
        (r_out, spacer_len - c),
        (r_out - c, spacer_len),
        (r_in + c, spacer_len),
        (r_in, spacer_len - c),
        (r_in, c),
    ])


# =============================================================================
# 2. MATING 17T LH SPIRAL BEVEL WITH INTEGRATED DOGBONE DRIVE CUP
# =============================================================================
def make_mating_bevel_cup() -> tuple[Part, BevelGeometry]:
    apex_z = mate_hub_h + bevel_m * bevel_mate_z / 2  # 11.5 + 7.65 = 19.15 mm
    bevel, g = make_bevel_gear_body(bevel_mate_z, bevel_z, bevel_m, face_width,
                                    hand=-1, apex_z=apex_z)

    # Rear shaft/cup outer profile (matches exact_wheel_hub_conical):
    # Z = 0.0 .. 8.0: straight Ø10.10 mm cylinder (2x 6700 bearings, flush bottom)
    # Z = 8.0: 90 deg flat bearing-stop shoulder to Ø12.00 mm collar meeting the bevel back cone
    cup_r = cup_od / 2
    neck_r = cup_neck_od / 2
    z_back_axis = g.perp_axis_z(g.cd_o)
    heel_root_r, heel_root_z = g.cone_x_perp(g.cd_o, g.theta_f)
    neck_top_z = min(z_back_axis + neck_r + 1.0, heel_root_z)
    cup_hub = revolve_rz([
        (0, 0),
        (cup_r, 0),
        (cup_r, cup_len),
        (neck_r, cup_len),
        (neck_r, neck_top_z),
        (0, neck_top_z),
    ])

    part = bevel + cup_hub

    # A. Internal cup pocket: Ø6.00 mm straight to Z = 6.50 mm + Ø6.00 mm hemisphere + entry chamfer (0.8 mm)
    pocket_r = cup_id / 2
    dome_z = cup_len - slot_margin  # 6.50 mm
    pocket_cyl = Pos(0, 0, -0.1) * Cylinder(
        pocket_r, dome_z + 0.1, align=(Align.CENTER, Align.CENTER, Align.MIN))
    pocket_dome = Pos(0, 0, dome_z) * Sphere(pocket_r)
    entry_chamfer = revolve_rz([
        (0, -0.1),
        ((cup_id + 1.0) / 2, -0.1),
        (pocket_r, 0.7),
        (0, 0.7),
    ])
    part = part - (pocket_cyl + pocket_dome + entry_chamfer)

    # B. Closed stadium cross-pin slots: Z = 1.50 .. 6.50 mm (5.0 mm long, 1.80 mm wide)
    slot_r = slot_w / 2
    z_start = slot_margin + slot_r               # 2.40 mm (bottom edge at 1.50 mm)
    z_end = cup_len - slot_margin - slot_r       # 5.60 mm (top edge at 6.50 mm)
    slot_len = cup_od + 4.0
    slot_mid = Box(slot_w, slot_len, z_end - z_start,
                   align=(Align.CENTER, Align.CENTER, Align.CENTER))
    slot_mid = Pos(0, 0, (z_start + z_end) / 2) * slot_mid
    slot_c1 = Pos(0, 0, z_start) * Rot(90, 0, 0) * Cylinder(
        slot_r, slot_len, align=(Align.CENTER, Align.CENTER, Align.CENTER))
    slot_c2 = Pos(0, 0, z_end) * Rot(90, 0, 0) * Cylinder(
        slot_r, slot_len, align=(Align.CENTER, Align.CENTER, Align.CENTER))
    part = part - (slot_mid + slot_c1 + slot_c2)

    # C. Central through-hole Ø2.5 mm (matches wheel hub)
    toe_z = g.cone_x_perp(g.cd_i, g.theta_f)[1]
    vent_hole = Pos(0, 0, -1) * Cylinder(
        cup_vent_d / 2, toe_z + 4.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    part = part - vent_hole

    return part, g


# =============================================================================
# PHASING SOLVER + EXPORT
# =============================================================================
def find_non_clashing_phase(part_moving: Part, part_ref: Part, base_transform_fn,
                            teeth_count: int, steps: int = 72) -> tuple[float, float]:
    """Scan within one tooth pitch to pick the minimum-interference phasing angle."""
    pitch = 360.0 / teeth_count
    best_deg, best_vol = 0.0, float("inf")
    for i in range(steps):
        ang = i * pitch / steps
        placed = base_transform_fn(ang)
        vol = (placed & part_ref).volume
        if vol < best_vol:
            best_vol = vol
            best_deg = ang
            if vol <= 1e-4:
                return best_deg, best_vol
    return best_deg, best_vol


def export_part(part: Part, name: str) -> None:
    export_stl(part, str(OUT_DIR / f"{name}.stl"),
               tolerance=stl_tolerance, angular_tolerance=stl_angular_tolerance)
    export_step(part, str(OUT_DIR / f"{name}.step"))
    bb = part.bounding_box().size
    print(f"Exported {name}: {bb.X:.2f} x {bb.Y:.2f} x {bb.Z:.2f} mm, "
          f"volume {part.volume:.1f} mm^3, valid={part.is_valid}")


# =============================================================================
# BUILD & CHECK
# =============================================================================
if __name__ == "__main__":
    compound, cg = make_compound_pinion()
    mate, mg = make_mating_bevel_cup()
    mr85_spacer = make_mr85_spacer()

    export_part(compound, "compound_bevel_pinion_16T_17T")
    export_part(mate, "mating_bevel_cup_17T")
    export_part(mr85_spacer, "mr85_spacer_sleeve")

    if render_mode == "compound":
        shown, names, colors = [compound], ["Compound Pinion (16T HB + 17T Bevel)"], ["#D94A38"]

    elif render_mode == "mate":
        shown, names, colors = [mate], ["Mating 17T Bevel + Dogbone Cup"], ["#E6B800"]

    elif render_mode == "print":
        dx = 16.0
        shown = [Pos(-dx, 0, 0) * compound, Pos(dx, 0, 0) * mate, Pos(0, 20.0, 0) * mr85_spacer]
        names = ["Compound Pinion (print)", "Mating Bevel Cup (print)", "MR85 Spacer Sleeve (print)"]
        colors = ["#D94A38", "#E6B800", "#4682B4"]

    elif render_mode == "mesh":
        # Differential left flange in car coordinates: X = -20..-14, Y = 0, Z = 0
        flange_car = Pos(-carrier_gap / 2, 0, 0) * Rot(0, 90, 0) * carrier_flange()
        planet_env = Pos(-planet_half_span, 0, 0) * Rot(0, 90, 0) * Cylinder(
            planet_env_r, 2 * planet_half_span, align=(Align.CENTER, Align.CENTER, Align.MIN))

        # Place compound pinion at Y = a_drive, apex at X = 0.000
        def place_compound(ang_deg: float) -> Part:
            return Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Rot(0, 0, ang_deg) * compound

        hb_phase = hb_phase_deg
        compound_car = place_compound(hb_phase)
        hb_clash = (compound_car & flange_car).volume
        if hb_clash > 1e-4:
            hb_phase, hb_clash = find_non_clashing_phase(compound, flange_car, place_compound, hb_z)
            compound_car = place_compound(hb_phase)

        # Place mating bevel cup at X = 0.000 (car center), axis along +Y, apex at (0, a_drive, 0)
        def place_mate(ang_deg: float) -> Part:
            return Pos(0, a_drive + mg.apex_z, 0) * Rot(90, 0, 0) * Rot(0, 0, ang_deg) * mate

        bevel_phase = bevel_phase_deg
        mate_car = place_mate(bevel_phase)
        bevel_clash = (mate_car & compound_car).volume
        if bevel_clash > 1e-4:
            bevel_phase, bevel_clash = find_non_clashing_phase(mate, compound_car, place_mate, bevel_mate_z)
            mate_car = place_mate(bevel_phase)

        planet_clash = (compound_car & planet_env).volume
        planet_clr = compound_car.distance_to(planet_env)
        mate_planet_clash = (mate_car & planet_env).volume
        mate_flange_clash = (mate_car & flange_car).volume
        toe_z = cg.cone_x_perp(cg.cd_i, cg.theta_f)[1]
        rod_car = Pos(-26.0, a_drive, 0) * Rot(0, 90, 0) * Cylinder(
            mr85_id / 2, 32.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
        rod_mate_clash = (rod_car & mate_car).volume
        rod_mate_clr = rod_car.distance_to(mate_car)

        def make_mr85(z_local: float) -> Part:
            ring = revolve_rz([
                (mr85_id / 2, 0.0), (mr85_od / 2, 0.0),
                (mr85_od / 2, mr85_w), (mr85_id / 2, mr85_w),
            ])
            return Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Pos(0, 0, z_local) * ring

        mr85_bottom = make_mr85(0.0)
        mr85_top = make_mr85(brg_bore_top_z - mr85_w)
        spacer_car = Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Pos(0, 0, mr85_w) * mr85_spacer

        print(f"Car-center check: mating bevel axis X = 0.0000 mm (bbox center X = {mate_car.bounding_box().center().X:.4f} mm)")
        print(f"Herringbone mesh (16T vs 27T @ a_drive={a_drive:.2f} mm, phase={hb_phase:.3f} deg): clash = {hb_clash:.4f} mm^3")
        print(f"Spiral bevel mesh (17T vs 17T @ 90 deg, phase={bevel_phase:.3f} deg): clash = {bevel_clash:.4f} mm^3")
        print(f"Compound vs Diff Planets envelope: clash = {planet_clash:.4f} mm^3, min clearance = {planet_clr:.3f} mm")
        print(f"Mate vs Diff Flange / Planets: clash = {mate_flange_clash:.4f} / {mate_planet_clash:.4f} mm^3")
        print(f"5mm Shaft vs Mating Bevel Cup: clash = {rod_mate_clash:.4f} mm^3, min clearance = {rod_mate_clr:.3f} mm")

        shown = [compound_car, mate_car, mr85_bottom, mr85_top, spacer_car, flange_car, planet_env, rod_car]
        names = [
            "Compound Pinion (16T HB + 17T Bevel)",
            "Mating 17T Bevel + Dogbone Cup (X=0)",
            "MR85 Bearing Outer (5x8x2.5)",
            "MR85 Bearing Inner (5x8x2.5)",
            "MR85 Spacer Sleeve (7.50 mm)",
            "Diff Flange (27T, ref)",
            "Diff Planets Envelope (ref)",
            "5mm Shaft (ref)",
        ]
        colors = ["#D94A38", "#E6B800", "#A0A8B0", "#A0A8B0", "#4682B4", "#708090", "#64C86440", "#555555"]

    else:
        raise ValueError(f"Unknown render_mode: {render_mode}")

    if HAS_VIEWER:
        viewer_port = None
        env_port = os.environ.get("OCP_PORT", "")
        if env_port.isdigit() and port_check(int(env_port)):
            viewer_port = int(env_port)
        else:
            candidates = [3939, 3940, 3941]
            ocp_state = Path.home() / ".ocpvscode"
            if ocp_state.is_file():
                try:
                    import json
                    data = json.loads(ocp_state.read_text())
                    services = data.get("services") or {}
                    candidates = [int(p) for p in services.keys() if str(p).isdigit()] + candidates
                except Exception:
                    pass
            for p in dict.fromkeys(candidates):
                if port_check(p):
                    viewer_port = p
                    break

        if viewer_port is not None:
            try:
                show(*shown, names=names, colors=colors, port=viewer_port,
                     reset_camera=Camera.RESET)
            except Exception as e:
                print(f"Viewer notice: {e}")
        else:
            print("Viewer notice: No running OCP CAD Viewer detected (checked ~/.ocpvscode and ports 3939-3941). "
                  "Open the OCP CAD Viewer panel in your IDE to preview.")
