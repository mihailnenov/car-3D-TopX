"""
Bolt-On Gearbox Stand + Cap for Compound Pinion & Centered Bevel Cup (Build123d).

Mounts onto the existing raised center deck and tapped M3 ears of
'Defential Stand Bottom.scad' / 'Rear Axle Stand.scad' (ears at X = +-25.40,
Y = +21.00, top Z = -20.155 mm in diff-centered coordinates), holding:
  1. Stationary Ø5.0 mm steel shaft for the 16T/17T compound pinion (on 2x MR85)
     at Y = +25.85 mm, Z = 0.00 mm (X = -25.00 .. -20.50 & +10.00 .. +15.00 mm).
  2. Two 6700 (10x15x4 mm) bearings for the centered 17T mating bevel + dogbone
     cup at X = 0.000 mm, Y = +37.00 .. +45.00 mm, with an outer +Y thrust lip
     (Y = +45.00 .. +46.50 mm) and removable top clamping cap.

100% support-free FDM printing:
  - pinion_bevel_stand: prints flat on its bottom face (Z_car = -20.155 -> Z = 0).
  - bevel_cup_cap:      prints flat on its +Y outer thrust-lip face (Z = 0).
"""

import json
import math
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

from build123d import *

from compound_bevel_pinion import (
    a_drive,
    bevel_phase_deg,
    brg_bore_top_z,
    carrier_flange,
    carrier_gap,
    compound_apex_z,
    flange_thick,
    hb_phase_deg,
    make_compound_pinion,
    make_mating_bevel_cup,
    make_mr85_spacer,
    mr85_id,
    mr85_od,
    mr85_w,
    planet_env_r,
    planet_half_span,
    revolve_rz,
)

try:
    from ocp_vscode import Camera, show
    from ocp_vscode.comms import port_check
    HAS_VIEWER = True
except ImportError:
    HAS_VIEWER = False


# =============================================================================
# PARAMETERS (synced with "Defential Stand Bottom.scad" & "compound_bevel_pinion.py")
# =============================================================================
render_mode = "mesh"        # "mesh", "print", "stand", "cap"

# Existing axle stand geometry (in car-axle coords: diff axis at Y=0, Z=0)
stand_center_z = 29.655
stand_base_h = 3.0
center_raise = 6.5
stand_inner_gap = 41.8
stand_depth = 28.0
total_boss_w = 9.0
ear_ext = 12.0
mount_boss_d = 10.0

stand_top_z = center_raise + stand_base_h - stand_center_z  # -20.155 mm
ear_x = stand_inner_gap / 2 + total_boss_w / 2              # 25.40 mm
ear_y = stand_depth / 2 + ear_ext - mount_boss_d / 2        # 21.00 mm

# Lower gearbox stand base & shaft supports
base_h = 4.0                                                # Z = -20.155 .. -16.155 mm
base_top_z = stand_top_z + base_h                           # -16.155 mm
tongue_half_x = 18.50                                       # Clears diff bearing blocks (+-20.90) by 2.40 mm
tongue_y_min = 10.50                                        # Clears Z=27 flanges at base level

shaft_bore_d = 5.05                                         # Stationary Ø5.0 mm shaft (+0.05 mm fit)
post_w_y = 12.0                                             # Width of shaft cheek/post around Y = a_drive (R=6.0)
left_cheek_x0 = -25.00
left_cheek_x1 = -20.50                                      # 4.5 mm cheek + 0.5 mm thrust boss -> -20.00
thrust_boss_od = 6.60                                       # Touches only MR85 inner race (5.0..6.0)
right_post_x0 = 10.00                                       # Clears mating bevel X_max (8.29) by 1.71 mm
right_post_x1 = 15.00                                       # 5.0 mm wide post

# Centered 2x 6700 (10x15x4 mm) bearing cradle & cap (X = 0.000 mm, Y = 37.00 .. 45.00 mm)
brg6700_id = 10.0
brg6700_od = 15.0
brg6700_w = 4.0
cup_shoulder_y = a_drive + 19.15 - 8.0                      # 37.00 mm (cup shoulder face)
cradle_y0 = cup_shoulder_y - 0.05                           # 36.95 mm (clears shoulder)
cradle_brg_w = 8.05                                         # Seat for 2x 4.0 mm = 8.00 mm
cradle_lip_w = 1.50                                         # +Y thrust-retention lip (Y = 45.00..46.50)
cradle_y1 = cradle_y0 + cradle_brg_w + cradle_lip_w         # 46.50 mm
cradle_brg_d = 15.10                                        # +0.10 mm FDM bearing seat
cradle_lip_d = 13.00                                        # Retains 15 mm outer ring against +Y thrust
cradle_od = 21.0                                            # Outer arch diameter
cradle_half_x = 14.20                                       # Clamping ear outer X
cradle_hole_x = 11.20                                       # Clamping M3 centers (+-11.20 mm)
cradle_mid_y = (cradle_y0 + cradle_y1) / 2                  # 41.725 mm
cradle_lower_ear_h = 6.0                                    # Z = -6.00 .. 0.00 mm
cap_ear_h = 4.0                                             # Z = +0.10 .. +4.10 mm
cap_clamp_gap = 0.10

# M3 fastener dimensions (synced with Defential Stand Bottom.scad)
m3_pass_d = 3.4
m3_tap_d = 2.65
m3_cs_top_d = 5.4
m3_cs_depth = 1.65
m3_tap_chamf = 0.4

stl_tolerance = 0.005
stl_angular_tolerance = 0.1
OUT_DIR = HERE


# =============================================================================
# M3 HOLE HELPERS
# =============================================================================
def m3_countersunk_cut(x: float, y: float, z0: float, h: float, from_top: bool = True) -> Part:
    """Through hole Ø3.4 mm + countersink Ø5.4 x 1.65 mm."""
    cyl = Pos(x, y, z0 - 1.0) * Cylinder(
        m3_pass_d / 2, h + 2.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    if from_top:
        z_top = z0 + h
        cs = Pos(x, y, z_top - m3_cs_depth) * Cone(
            m3_pass_d / 2, m3_cs_top_d / 2 + 0.15, m3_cs_depth + 0.25,
            align=(Align.CENTER, Align.CENTER, Align.MIN))
    else:
        cs = Pos(x, y, z0 - 0.25) * Cone(
            m3_cs_top_d / 2 + 0.15, m3_pass_d / 2, m3_cs_depth + 0.25,
            align=(Align.CENTER, Align.CENTER, Align.MIN))
    return cyl + cs


def m3_tapped_cut(x: float, y: float, z_top: float, depth: float, through: bool = False) -> Part:
    """Tapped hole Ø2.65 mm descending from z_top with 0.4 mm lead chamfer."""
    z0 = z_top - depth
    h = depth + (1.0 if through else 0.0)
    cyl = Pos(x, y, z0 - (1.0 if through else 0.0)) * Cylinder(
        m3_tap_d / 2, h + 0.5, align=(Align.CENTER, Align.CENTER, Align.MIN))
    chamf = Pos(x, y, z_top - m3_tap_chamf) * Cone(
        m3_tap_d / 2, m3_tap_d / 2 + m3_tap_chamf + 0.1, m3_tap_chamf + 0.1,
        align=(Align.CENTER, Align.CENTER, Align.MIN))
    return cyl + chamf


# =============================================================================
# 1. LOWER PINION & BEVEL STAND (car-axle coords; print Z = 0 at stand_top_z)
# =============================================================================
def make_pinion_bevel_stand() -> Part:
    # A. Flat base deck (Z = stand_top_z .. base_top_z, 4.0 mm thick)
    # Main cross-deck + rounded mounting ears at (+-25.40, 21.00)
    ear_bar = (
        Pos(0, ear_y, stand_top_z)
        * Box(2 * ear_x, mount_boss_d, base_h, align=(Align.CENTER, Align.CENTER, Align.MIN))
    )
    for sx in (-1, 1):
        ear_bar += Pos(sx * ear_x, ear_y, stand_top_z) * Cylinder(
            mount_boss_d / 2, base_h, align=(Align.CENTER, Align.CENTER, Align.MIN))

    # Rear stabilizing foot resting on diff_u_stand raised plate (X = +-18.50, Y = 10.50..16.50)
    rear_foot = Pos(0, tongue_y_min, stand_top_z) * Box(
        2 * tongue_half_x, ear_y - tongue_y_min, base_h,
        align=(Align.CENTER, Align.MIN, Align.MIN))

    # Tapered forward deck connecting shaft cheek/post footprint to the 2x 6700 cradle
    poly_pts = [
        Vector(-ear_x, ear_y),
        Vector(ear_x, ear_y),
        Vector(ear_x, a_drive + post_w_y / 2 - 1.0),
        Vector(cradle_half_x, cradle_y0 + 1.5),
        Vector(cradle_half_x, cradle_y1),
        Vector(-cradle_half_x, cradle_y1),
        Vector(-cradle_half_x, cradle_y0 + 1.5),
        Vector(-ear_x, a_drive + post_w_y / 2 - 1.0),
    ]
    fwd_deck = extrude(Face(Wire.make_polygon(poly_pts, close=True)), base_h)
    fwd_deck = Pos(0, 0, stand_top_z) * fwd_deck

    base_plate = ear_bar + rear_foot + fwd_deck

    # B. Left shaft cheek (X = -25.00 .. -20.50 mm) + 0.5 mm inner-race thrust boss
    cheek_r = post_w_y / 2
    left_cheek_w = left_cheek_x1 - left_cheek_x0
    left_cheek = Pos(left_cheek_x0, a_drive, base_top_z - 0.1) * Box(
        left_cheek_w, post_w_y, -base_top_z + 0.1,
        align=(Align.MIN, Align.CENTER, Align.MIN))
    left_boss = Pos(left_cheek_x0, a_drive, 0.0) * Rot(0, 90, 0) * Cylinder(
        cheek_r, left_cheek_w, align=(Align.CENTER, Align.CENTER, Align.MIN))
    thrust_boss = Pos(left_cheek_x1 - 0.1, a_drive, 0.0) * Rot(0, 90, 0) * Cylinder(
        thrust_boss_od / 2, 0.50 + 0.1, align=(Align.CENTER, Align.CENTER, Align.MIN))

    # C. Right shaft post (X = +10.00 .. +15.00 mm)
    right_post_w = right_post_x1 - right_post_x0
    right_post = Pos(right_post_x0, a_drive, base_top_z - 0.1) * Box(
        right_post_w, post_w_y, -base_top_z + 0.1,
        align=(Align.MIN, Align.CENTER, Align.MIN))
    right_boss = Pos(right_post_x0, a_drive, 0.0) * Rot(0, 90, 0) * Cylinder(
        cheek_r, right_post_w, align=(Align.CENTER, Align.CENTER, Align.MIN))

    # D. Lower 2x 6700 bearing cradle (X = -14.20 .. +14.20, Y = 36.95 .. 46.50, Z <= 0.00)
    cradle_len = cradle_y1 - cradle_y0
    cradle_r = cradle_od / 2
    saddle_cyl = Pos(0, cradle_y0, 0.0) * Rot(-90, 0, 0) * Cylinder(
        cradle_r, cradle_len, align=(Align.CENTER, Align.CENTER, Align.MIN))
    saddle_stem = Pos(0, cradle_y0, base_top_z - 0.1) * Box(
        cradle_od, cradle_len, -base_top_z + 0.1,
        align=(Align.CENTER, Align.MIN, Align.MIN))
    cradle_ears = Pos(0, cradle_y0, -cradle_lower_ear_h) * Box(
        2 * cradle_half_x, cradle_len, cradle_lower_ear_h,
        align=(Align.CENTER, Align.MIN, Align.MIN))
    # Trim cradle cleanly at Z = 0.00 (supports lower half up to Z = 0)
    cradle = (saddle_cyl + saddle_stem + cradle_ears) & (
        Pos(0, cradle_mid_y, -50.0) * Box(50.0, 30.0, 50.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    )

    # E. Gusset ribs linking left & right cradle edges forward of gears (Z <= -11.50 -> clears HB R=10.80 & bevel R=8.29)
    gusset_h = -11.50 - base_top_z  # 4.655 mm tall
    gussets = []
    for sx in (-1, 1):
        gussets.append(
            Pos(sx * (cradle_half_x - 1.5), a_drive, base_top_z - 0.1) * Box(
                3.0, cradle_y0 - a_drive + 1.0, gusset_h + 0.1,
                align=(Align.CENTER, Align.MIN, Align.MIN))
        )

    stand = base_plate + left_cheek + left_boss + thrust_boss + right_post + right_boss + cradle + gussets

    # --- SUBTRACT BORES, BEARING SEATS, AND M3 HARDWARE ---
    cuts = []

    # 1. Existing stand M3 mounting holes at (+-25.40, +21.00)
    for sx in (-1, 1):
        cuts.append(m3_countersunk_cut(sx * ear_x, ear_y, stand_top_z, base_h, from_top=True))

    # 2. Screw-head side-pocket & vertical Allen-key channel at (-25.40, +21.00) to clear left cheek
    head_pocket = Pos(-ear_x, ear_y, base_top_z) * Cylinder(
        3.2, 11.655, align=(Align.CENTER, Align.CENTER, Align.MIN))  # Z = -16.155 .. -4.50
    head_cone = Pos(-ear_x, ear_y, -4.50) * Cone(
        3.2, 1.8, 1.4, align=(Align.CENTER, Align.CENTER, Align.MIN))
    key_channel = Pos(-ear_x, ear_y, base_top_z - 0.5) * Cylinder(
        1.8, 30.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    cuts.extend([head_pocket, head_cone, key_channel])

    # 3. Stationary Ø5.05 mm shaft bore through left cheek & right post + M3 set-screw tap
    shaft_bore = Pos(left_cheek_x0 - 1.0, a_drive, 0.0) * Rot(0, 90, 0) * Cylinder(
        shaft_bore_d / 2, right_post_x1 - left_cheek_x0 + 2.0,
        align=(Align.CENTER, Align.CENTER, Align.MIN))
    cuts.append(shaft_bore)
    cuts.append(m3_tapped_cut((left_cheek_x0 + left_cheek_x1) / 2, a_drive,
                              cheek_r, cheek_r - shaft_bore_d / 2 + 0.5, through=False))

    # 4. 2x 6700 bearing bore (Ø15.10 mm, Y = 36.95..45.00), entry chamfer, and +Y lip bore (Ø13.00 mm)
    brg_bore = Pos(0, cradle_y0 - 0.5, 0.0) * Rot(-90, 0, 0) * Cylinder(
        cradle_brg_d / 2, cradle_brg_w + 0.5, align=(Align.CENTER, Align.CENTER, Align.MIN))
    brg_chamf = Pos(0, cradle_y0 - 0.1, 0.0) * Rot(-90, 0, 0) * Cone(
        cradle_brg_d / 2 + 0.25, cradle_brg_d / 2, 0.35, align=(Align.CENTER, Align.CENTER, Align.MIN))
    lip_bore = Pos(0, cradle_y0 + cradle_brg_w - 0.5, 0.0) * Rot(-90, 0, 0) * Cylinder(
        cradle_lip_d / 2, cradle_lip_w + 1.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    cuts.extend([brg_bore, brg_chamf, lip_bore])

    # 5. M3 tapped clamping holes in cradle ears (X = +-11.20, Y = 41.725, from Z = 0.00 down)
    for sx in (-1, 1):
        cuts.append(m3_tapped_cut(sx * cradle_hole_x, cradle_mid_y, 0.0, cradle_lower_ear_h, through=True))

    return stand - cuts


# =============================================================================
# 2. TOP CLAMPING CAP FOR 2x 6700 (car-axle coords; prints flat on +Y = 46.50)
# =============================================================================
def make_bevel_cup_cap() -> Part:
    cradle_len = cradle_y1 - cradle_y0
    cradle_r = cradle_od / 2

    cap_cyl = Pos(0, cradle_y0, 0.0) * Rot(-90, 0, 0) * Cylinder(
        cradle_r, cradle_len, align=(Align.CENTER, Align.CENTER, Align.MIN))
    cap_ears = Pos(0, cradle_y0, cap_clamp_gap) * Box(
        2 * cradle_half_x, cradle_len, cap_ear_h,
        align=(Align.CENTER, Align.MIN, Align.MIN))
    # Keep upper half above Z = cap_clamp_gap (0.10 mm clamp gap)
    cap = (cap_cyl + cap_ears) & (
        Pos(0, cradle_mid_y, cap_clamp_gap) * Box(50.0, 30.0, 50.0, align=(Align.CENTER, Align.CENTER, Align.MIN))
    )

    cuts = [
        Pos(0, cradle_y0 - 0.5, 0.0) * Rot(-90, 0, 0) * Cylinder(
            cradle_brg_d / 2, cradle_brg_w + 0.5, align=(Align.CENTER, Align.CENTER, Align.MIN)),
        Pos(0, cradle_y0 - 0.1, 0.0) * Rot(-90, 0, 0) * Cone(
            cradle_brg_d / 2 + 0.25, cradle_brg_d / 2, 0.35, align=(Align.CENTER, Align.CENTER, Align.MIN)),
        Pos(0, cradle_y0 + cradle_brg_w - 0.5, 0.0) * Rot(-90, 0, 0) * Cylinder(
            cradle_lip_d / 2, cradle_lip_w + 1.0, align=(Align.CENTER, Align.CENTER, Align.MIN)),
    ]
    for sx in (-1, 1):
        cuts.append(m3_countersunk_cut(
            sx * cradle_hole_x, cradle_mid_y, cap_clamp_gap, cap_ear_h, from_top=True))

    return cap - cuts


def stand_to_print(stand: Part) -> Part:
    return Pos(0, 0, -stand_top_z) * stand


def cap_to_print(cap: Part) -> Part:
    """Place outer +Y lip face (Y = cradle_y1) flat on Z = 0 print bed."""
    return Rot(-90, 0, 0) * Pos(0, -cradle_y1, 0) * cap


def export_part(part: Part, name: str) -> None:
    export_stl(part, str(OUT_DIR / f"{name}.stl"),
               tolerance=stl_tolerance, angular_tolerance=stl_angular_tolerance)
    export_step(part, str(OUT_DIR / f"{name}.step"))
    bb = part.bounding_box().size
    print(f"Exported {name}: {bb.X:.2f} x {bb.Y:.2f} x {bb.Z:.2f} mm, "
          f"volume {part.volume:.1f} mm^3, valid={part.is_valid}")


# =============================================================================
# BUILD & COMPREHENSIVE B-REP VERIFICATION
# =============================================================================
if __name__ == "__main__":
    stand_car = make_pinion_bevel_stand()
    cap_car = make_bevel_cup_cap()

    stand_print = stand_to_print(stand_car)
    cap_print = cap_to_print(cap_car)

    export_part(stand_print, "pinion_bevel_stand")
    export_part(cap_print, "bevel_cup_cap")

    if render_mode == "stand":
        shown, names, colors = [stand_print], ["Pinion & Bevel Stand (print)"], ["#3B6AA0"]

    elif render_mode == "cap":
        shown, names, colors = [cap_print], ["Bevel Cup Cap (print)"], ["#4D88B8"]

    elif render_mode == "print":
        shown = [Pos(0, -20, 0) * stand_print, Pos(0, 26, 0) * cap_print]
        names = ["Pinion & Bevel Stand (print)", "Bevel Cup Cap (print)"]
        colors = ["#3B6AA0", "#4D88B8"]

    elif render_mode == "mesh":
        compound, cg = make_compound_pinion()
        mate, mg = make_mating_bevel_cup()
        mr85_spacer = make_mr85_spacer()

        flange_L = Pos(-carrier_gap / 2, 0, 0) * Rot(0, 90, 0) * carrier_flange()
        flange_R = Pos(carrier_gap / 2, 0, 0) * Rot(0, -90, 0) * carrier_flange()
        planet_env = Pos(-planet_half_span, 0, 0) * Rot(0, 90, 0) * Cylinder(
            planet_env_r, 2 * planet_half_span, align=(Align.CENTER, Align.CENTER, Align.MIN))

        compound_car = Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Rot(0, 0, hb_phase_deg) * compound
        mate_car = Pos(0, a_drive + mg.apex_z, 0) * Rot(90, 0, 0) * Rot(0, 0, bevel_phase_deg) * mate
        shaft_car = Pos(left_cheek_x0, a_drive, 0) * Rot(0, 90, 0) * Cylinder(
            mr85_id / 2, right_post_x1 - left_cheek_x0, align=(Align.CENTER, Align.CENTER, Align.MIN))

        def make_ring(id_d: float, od_d: float, w: float) -> Part:
            return revolve_rz([(id_d / 2, 0.0), (od_d / 2, 0.0), (od_d / 2, w), (id_d / 2, w)])

        mr85_outer = Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * make_ring(mr85_id, mr85_od, mr85_w)
        mr85_inner = Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Pos(0, 0, brg_bore_top_z - mr85_w) * make_ring(mr85_id, mr85_od, mr85_w)
        spacer_car = Pos(-compound_apex_z, a_drive, 0) * Rot(0, 90, 0) * Pos(0, 0, mr85_w) * mr85_spacer

        brg6700_in = Pos(0, cup_shoulder_y, 0) * Rot(-90, 0, 0) * make_ring(brg6700_id, brg6700_od, brg6700_w)
        brg6700_out = Pos(0, cup_shoulder_y + brg6700_w, 0) * Rot(-90, 0, 0) * make_ring(brg6700_id, brg6700_od, brg6700_w)

        # Reference existing diff_u_stand raised plate + mounting ears + diff bearing blocks
        diff_deck = Pos(0, 0, stand_top_z - stand_base_h) * Box(
            stand_inner_gap + 2 * total_boss_w, stand_depth, stand_base_h,
            align=(Align.CENTER, Align.CENTER, Align.MIN))
        for sx in (-1, 1):
            diff_deck += Pos(sx * ear_x, ear_y, stand_top_z - stand_base_h) * Cylinder(
                mount_boss_d / 2, stand_base_h, align=(Align.CENTER, Align.CENTER, Align.MIN))
            diff_deck += Pos(sx * ear_x, 0, stand_top_z - stand_base_h) * Box(
                total_boss_w, stand_depth, stand_base_h, align=(Align.CENTER, Align.CENTER, Align.MIN))

        diff_blocks = Compound([
            Pos(sx * ear_x, 0, -9.0) * Box(total_boss_w, 28.4, 18.0, align=(Align.CENTER, Align.CENTER, Align.CENTER))
            for sx in (-1, 1)
        ])

        # Exact B-rep clash & clearance checks
        c_stand_comp = (stand_car & compound_car).volume
        d_stand_comp = stand_car.distance_to(compound_car)
        c_stand_mate = (stand_car & mate_car).volume
        d_stand_mate = stand_car.distance_to(mate_car)
        c_cap_mate = (cap_car & mate_car).volume
        d_cap_mate = cap_car.distance_to(mate_car)
        c_stand_6700 = (stand_car & (brg6700_in + brg6700_out)).volume
        c_cap_6700 = (cap_car & (brg6700_in + brg6700_out)).volume
        c_stand_fl = (stand_car & (flange_L + flange_R)).volume
        d_stand_fl = stand_car.distance_to(flange_L + flange_R)
        c_stand_pl = (stand_car & planet_env).volume
        d_stand_pl = stand_car.distance_to(planet_env)
        c_stand_deck = (stand_car & diff_deck).volume
        c_stand_dblk = (stand_car & diff_blocks).volume
        d_stand_dblk = stand_car.distance_to(diff_blocks)
        c_stand_cap = (stand_car & cap_car).volume

        print(f"Stand vs Compound Pinion: clash = {c_stand_comp:.4f} mm^3, min clr = {d_stand_comp:.3f} mm")
        print(f"Stand / Cap vs Mating Bevel Cup: clash = {c_stand_mate:.4f} / {c_cap_mate:.4f} mm^3, min clr = {d_stand_mate:.3f} / {d_cap_mate:.3f} mm")
        print(f"Stand / Cap vs 2x 6700 Bearings: clash = {c_stand_6700:.4f} / {c_cap_6700:.4f} mm^3")
        print(f"Stand vs Diff Flanges / Planets: clash = {c_stand_fl:.4f} / {c_stand_pl:.4f} mm^3, min clr = {d_stand_fl:.3f} / {d_stand_pl:.3f} mm")
        print(f"Stand vs Diff Deck / Blocks / Cap: clash = {c_stand_deck:.4f} / {c_stand_dblk:.4f} / {c_stand_cap:.4f} mm^3 (block clr = {d_stand_dblk:.3f} mm)")

        shown = [
            stand_car, cap_car, compound_car, mate_car,
            mr85_outer, mr85_inner, spacer_car,
            brg6700_in, brg6700_out, shaft_car,
            flange_L, flange_R, diff_deck, planet_env,
        ]
        names = [
            "Pinion & Bevel Stand",
            "Bevel Cup Cap",
            "Compound Pinion (16T HB + 17T Bevel)",
            "Mating 17T Bevel + Dogbone Cup (X=0)",
            "MR85 Outer (5x8x2.5)",
            "MR85 Inner (5x8x2.5)",
            "MR85 Spacer Sleeve",
            "6700 Inner (10x15x4)",
            "6700 Outer (10x15x4)",
            "5mm Stationary Shaft",
            "Diff Flange L (ref)",
            "Diff Flange R (ref)",
            "Existing Diff Stand Deck (ref)",
            "Diff Planets Envelope (ref)",
        ]
        colors = [
            "#3B6AA0", "#4D88B8", "#D94A38", "#E6B800",
            "#A0A8B0", "#A0A8B0", "#4682B4",
            "#B8C2CC", "#B8C2CC", "#555555",
            "#708090", "#708090", "#4682B455", "#64C86435",
        ]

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
