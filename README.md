# 3D Car Model for Prusa MINI (`car-3D-TopX`)

Self-made 1:14-scale 4×4 car model (Volvo XC90-inspired body) designed to be printed on a **Prusa MINI (`180 × 180 × 180 mm`)**.

## Hardware & Electronics Specifications

### Drive Motor — Pololu 37D 12V 19:1 (530 RPM)
- **Model**: **Pololu 37D mm Metal Gearmotor 12V, 19:1 (exact `18.75:1`), ~530 RPM** — no-encoder version **`37Dx52L mm` (Pololu #4741)**
  *(Also clears the `68 mm` encoder version `#4751` in the centered layout if the rear battery tray moves back slightly.)*
- **Gearbox**: `Ø36.8 mm` OD × `22.0 mm` length (`Y = -18.5 .. +3.5 mm`)
- **Motor Can**: `Ø34.8 mm` OD, total body length `52.0 mm` (`Y = -18.5 .. +33.5 mm`)
- **Output Shaft**: `Ø6.0 mm` D-shaft (`5.4 mm` across flat), protruding `16.0 mm` past the `Ø12.0 × 6.0 mm` front alignment boss (`22.0 mm` total from faceplate, fits uncut down to `Y = -40.5 mm`)
- **Shaft Offset**: `7.0 mm` eccentric, pointed straight down (`-Z`) onto the transfer shaft
- **Faceplate Mounting**: `6× M3` holes on a `Ø31.0 mm` bolt circle (`R = 15.5 mm`, `60°` spacing) — **maximum `3.0 mm` screw penetration depth!** Use `M3×6` screws through the `4.5 mm` front transfer bulkhead (`1.5 mm` thread depth inside faceplate)
- **Mounting Position in Chassis** ([Suspension and Chassis.scad](Suspension%20and%20Chassis.scad)):
  - **Dead-center (`X = 0.00 mm`)** for 100% left-right weight balance: motor centerline `Z = 61.70 mm`, faceplate at `Y = -18.5 mm` (`+31.9 mm` headroom under Volvo XC90 cabin roof `Z = 112 mm`)
  - Eccentric shaft: `X = 0.00 mm`, `Z = 54.70 mm` (exact `19.20 mm` vertical center distance to central transfer shaft at `X = 0, Z = 35.50`)
  - Both front bulkhead (`Y = -23.0 .. -18.5 mm`, `Ø12.3 mm` pilot + `6× M3`) and rear bulkhead + `Ø35.2 mm` U-cradle (`Y = +19.5 .. +24.0 mm`) span **rail-to-rail (`X = ±51.65 mm`)** and rest directly on top of both ladder rails (`Z = 51..61 mm`), clearing the rail joiner sleeves (`Y = ±18.0 mm`)
  - Left/right side decks (`X = ±22..±53.5, Y = -46..+40 mm`) hold electronics; **rear battery tray** (`X = ±53.5, Y = +40..+82 mm, Z = 59.0..61.5 mm`) sits cleanly behind the motor (`+6.5 mm` gap)

### Drivetrain Gear Ratios & Theoretical Top Speed (`12V`)
| Stage | Teeth / Ratio | Module | Reduction |
|---|---|---|---|
| Pololu 37D gearbox | 19:1 (exact `18.75:1`) | — | `18.75:1` (`530 RPM` no-load @ 12V) |
| Center transfer case | `Z=16 → Z=16` (`a = 19.20 mm`) | `m = 1.2` | `1.00:1` |
| Axle spiral bevel pair | `17T : 17T` (`90°`) | `m = 0.90` | `1.00:1` |
| Differential ring gear | `16T → 27T` | `m = 1.2` | `1.6875:1` |
| Portal final drive | `Z=10 → Z=14` | `m = 1.2` | `1.40:1` |
| **Total (motor → wheel)** | — | — | **`44.30:1`** (`~224 RPM` wheel / **`~2.37 km/h`** on LEGO `56×26` tires) |

### Electronics & Power BOM
- **Battery Pack (3S1P)**: **`3× Samsung INR18650-35E`** (1-pack × 3) — `3.6V` nominal per cell (`10.8V` nominal / `12.6V` max in 3S), `3500 mAh`, `8 A` continuous discharge (`13 A` max), `Ø18.55 × 65.25 mm` unprotected flat-top Li-Ion *(use with a high-current leaf-spring 3S holder or welded pack, `3S` BMS / low-voltage cutoff, and `XT30` plug)*
- **Microcontroller**: **Raspberry Pi Pico 2 W** (RP2350, mounted pins-up on `5.0 mm` standoffs)
- **Motor Driver**: **Cytron MD13S** (`13 A`, `6–30V`, PWM/DIR)
- **5V Regulator**: **SparkFun BabyBuck 5V 3A**
- **Capacitors**: `1× 470–1000 µF 25V` (MD13S `VIN/GND`) + `1× 470–1000 µF 16V` (BabyBuck `5V OUT/GND`), `Ø10 × 16 mm` radial electrolytic
- **Power Protection & Wiring**: `XT30` connector, `10–15 A` fuse, `SPST` power switch, `18 AWG` main power wires, `22 AWG` (`~1.35 mm` OD) 5V & signal wires (see [Electric Wiring - All.jpeg](Electric%20Wiring%20-%20All.jpeg))

### Other Key Hardware
- **Steering Servo**: Tower Pro **MG90S** (chassis-mounted CMS servo, front crossmember)
- **Tires**: **LEGO `56×26`** balloon tires (`OD = 56.0 mm`, `W = 26.0 mm`)
- **Bearings**:
  - `MR128` (`8 × 12 × 3.5 mm`) — differential, wheel gears `Z=14`, rear combined spring/bearing holders, transfer case shaft
  - `6700` (`10 × 15 × 4 mm`) — rear hubs (`2×` per side) and axle bevel cups (`2×` per axle)
  - `MR85` (`5 × 8 × 2.5 mm`) — inside compound pinion (`2×` per axle, separated by `7.50 mm` printable spacer sleeve)
- **Suspension Springs**: `Ø8.0 × 10.0 mm` coil springs (`4×`, `8.5 mm` static ride height, `M3×16` guide bolts)

## Main Files
- [Car Assembled Model.scad](Car%20Assembled%20Model.scad) — full 4×4 car assembly (axles, chassis, Pololu 37D drivetrain, steering, Porsche Cayenne body)
- [Suspension and Chassis.scad](Suspension%20and%20Chassis.scad) — ladder frame, 4-link suspension, Pololu 37D transfer case, dogbone shafts, upper spring towers, bevel stand print plate (`susp_view = 9`)
- [Upper Deck Support Bracket.scad](Upper%20Deck%20Support%20Bracket.scad) — `2×` clip-on upper deck support brackets (`21 × 7 × 19 mm`, `45°` edge chamfers) fitted over the central rail joiner sleeves (`Y = 0`) and integrated into [Car Assembled Model.scad](Car%20Assembled%20Model.scad)
- [Electricronics Tray.scad](Electricronics%20Tray.scad) — compact `82 × 95 mm` electronics tray (`3 mm` walls, inside-wall engraved labels, `4×` internal `Ø3.2 mm` mounting holes, `5.0 mm` Pico 2 W standoffs, `8.0 mm` USB cutout, and `7` `Ø1.35 mm` support-free snap-in cable channels)
- [Electric Wiring - All.jpeg](Electric%20Wiring%20-%20All.jpeg) — full 2D electronics wiring schematic (3S battery, XT30, fuse, switch, MD13S, BabyBuck 5V, capacitors, Pico 2 W, Pololu 37D, MG90S)
- [Volvo XC90 Body.scad](Volvo%20XC90%20Body.scad) — modular low-slung Volvo XC90 body split across 7 Prusa MINI print plates
- [Top Body With Wing.scad](Top%20Body%20With%20Wing.scad) — elongated (`352 mm`) oval Porsche Cayenne body with lower sculpted front/rear bumpers & diffuser fins, forward-facing headlights, recessed contours, GT racer rear wing (`body_view = 7`), and 4 Prusa MINI print quadrants
- [diferential-small/Rear Axle Stand.scad](diferential-small/Rear%20Axle%20Stand.scad) — rear non-steering axle stand, cupless hubs, straight half-shafts
- [wheel-and-transmission/Rear Spring And Bearing Holder.scad](wheel-and-transmission/Rear%20Spring%20And%20Bearing%20Holder.scad) — combined rear `MR128` bearing & spring bottom holder with captive M3 nut niche (`6.80 mm`)
- [wheel-and-transmission/Suspension Links Print-In-Place.scad](wheel-and-transmission/Suspension%20Links%20Print-In-Place.scad) — standalone print-in-place 4-link suspension rods (short `37.84 mm` & long `51.60 mm`, symmetric `Ø7.00 / Ø5.00 mm` ball joints with `0.30 mm × 45°` inner rim chamfers `Ø6.35 → Ø6.95 mm` and `Ø5.19 mm` flat rear face for M3 bolt head)
- [diferential-small/pinion_bevel_stand.py](diferential-small/pinion_bevel_stand.py) — Build123d source for the 90° bevel pinion stand & clamping cap (`.step`/`.stl` exported to `build/`)
- [diferential-small/compound_bevel_pinion.py](diferential-small/compound_bevel_pinion.py) — Build123d source for the `16T/17T` compound pinion, `17T` mating bevel cup, and `MR85` spacer sleeve
