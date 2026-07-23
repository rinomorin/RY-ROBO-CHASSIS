# RY-ROBO Conversion: Full Conversation Log

> **Project:** RY401011VNM → Autonomous Robotic Mower  
> **Platform:** Raspberry Pi Zero W · Bambu Lab A1 (256 × 256 × 256 mm)  
> **Repository:** `RY-ROBO-CHASSIS`

---

## Table of Contents

1. [Initial Concept](#1-initial-concept)
2. [Concept Design & Visual](#2-concept-design--visual)
3. [Modular Body Breakdown for Bambu Lab A1](#3-modular-body-breakdown-for-bambu-lab-a1)
4. [Blueprint Sheet 1 — Structural Skeleton](#4-blueprint-sheet-1--structural-skeleton)
5. [Blueprint Sheet 2 — Aesthetic Shell & Interface](#5-blueprint-sheet-2--aesthetic-shell--interface)
6. [A1 Print Compliance — Correcting Oversized Parts](#6-a1-print-compliance--correcting-oversized-parts)
7. [Part 01A: Nose Left — Sub-Assembly Breakdown](#7-part-01a-nose-left--sub-assembly-breakdown)
8. [Skeleton Spine — Steel Rod Reinforced Assembly](#8-skeleton-spine--steel-rod-reinforced-assembly)
9. [Part 02A-2: Motor Deck — Blueprint](#9-part-02a-2-motor-deck--blueprint)
10. [Part 02B-1: Pi Bay](#10-part-02b-1-pi-bay)
11. [Part 02A-1: Front Frame — Blueprint](#11-part-02a-1-front-frame--blueprint)
12. [Full System Assembly & Bill of Materials](#12-full-system-assembly--bill-of-materials)
13. [Bare Chassis & Wheel Attachment Explained](#13-bare-chassis--wheel-attachment-explained)
14. [Repository Setup — GitHub Migration](#14-repository-setup--github-migration)

---

## 1. Initial Concept

**Planninh:**

Let's design something. I want to take an old lawn mower, a **RY401011VNM**, take parts like the motor, power system and battery, and 3D print a body to convert it into a **Robotic Mower** using a **Pi Zero** with sensors, to:

- **1.** Find its location, scan its environment then cut the grass.
- **2.** Determine if it needs a charge — if it does, drive itself to the home base and sit on the charging plate.
- **3.** It can use all the parts from the current lawn mower including the battery.

---

## 2. Concept Design & Visual

**AI:** *<img width="1408" height="768" alt="image" src="https://github.com/user-attachments/assets/deb8483c-7589-49e9-a3db-9e99e5423c6a" />

Key design features:

- **Chassis and Body (3D Printed):** Smooth, sloped surfaces to deflect debris and rain. Modular interlocking panels using the Ryobi green/grey/orange colour scheme.
- **Main 40V Motor (Centre):** Silver motor from the RY401011VNM mounted centrally, driving original cutting blades directly beneath.
- **The Brain (Centre Back):** Raspberry Pi Zero W on a custom PCB, visible through a transparent panel.
- **Power System:** Original Ryobi 40V battery (OP4060) in a dedicated enclosed rear slot.

**Sensor Suite:**

| Sensor | Location | Purpose |
|---|---|---|
| LIDAR | Top Dome | 2D environment mapping |
| Camera | Front (orange housing) | Object recognition (pets, toys) |
| Ultrasonic (HC-SR04) | Front Bumper | Low-latency obstacle avoidance |
| GNSS/RTK GPS | Rear Fins | High-precision positioning |

- **Drive System:** Freewheeling front casters. Rear drive assembly using original Ryobi drive motor and wheels.
- **Docking System:** Copper contact plate on underside, docking onto low-profile charging base station.

---

## 3. Modular Body Breakdown for Bambu Lab A1
<img width="1408" height="768" alt="image" src="https://github.com/user-attachments/assets/c4ca15ea-2b26-4fe9-9433-14d288728f3f" />

**User:** Break it down to small, printable parts for the Bambu Lab A1 — no splicing, no welding. All parts should **snap or screw together**.

**AI:** Shifting from a monolithic body to two concepts:

### Internal Backbone (Skeleton)
Hidden frame connecting drive motors, cutting deck, and battery bay. **Recommended material: PETG or PA-CF (Carbon Fiber Nylon)** for rigidity.

### Enclosure Shell — 5-Zone Split
Every part capped at **≤ 240 mm** to stay within the A1 build volume with edge safety margin.

**Assembly Method:** M3 and M4 machine screws with **heated thread inserts** (press-fit with soldering iron).

---

## 4. Blueprint Sheet 1 — Structural Skeleton

<img width="1408" height="768" alt="image" src="https://github.com/user-attachments/assets/b7627264-dcaf-4384-8c58-894acfab1c45" />

**FreeCAD Import Steps:**
1. Save the image to your project folder.
2. Open FreeCAD → Sketcher Workbench → New Sketch (XY plane for chassis base).
3. Use "Insert Image" to load the blueprint.
4. **Calibrate scale:** Draw a reference line over a known dimension (e.g., M4 screw hole pitch of 42 mm) and scale the image until it matches.

### Module 2: Main Chassis Backbone

| Feature | Detail |
|---|---|
| Motor Mount Pattern (A) | 4× M5 through-holes on 70 mm BCD |
| Raspberry Pi Zero W Mount (B) | 58 mm × 23 mm hole pattern (M2.5) |
| M4 Nut Boss (C) | Press-fit M4 hex nut cavity |

### Module 5: Rear Section & Battery Bay

| Feature | Detail |
|---|---|
| OP4060 Battery Cavity (D) | 135 mm W × 72 mm H |
| Main M6 Assembly Axis (E) | Primary bolt locking Rear Section to Backbone |
| RTK Fin Anchor (F) | 3-hole M3 pattern at 15 mm pitch |

### Module 6: Drive Wheel Hub

- Spline Pitch Diameter: **22 mm**
- Number of Teeth: **18**
- Acts as adapter between OEM Ryobi drive wheels and a NEMA 17 gear motor.

---

## 5. Blueprint Sheet 2 — Aesthetic Shell & Interface

<img width="1408" height="768" alt="image" src="https://github.com/user-attachments/assets/6c146fa7-7a29-4ed4-839a-37bbb7e34ebf" />

**Material:** Standard PLA or Tough PLA (better surface finish vs PETG for aesthetic panels).

### Module 1: Front Nose Cone

| Feature | Detail |
|---|---|
| Camera Cavity (A) | 25 × 24 × 18 mm, 0.5 mm shelf for Pi Camera v1/v2/v3 |
| HC-SR04 Ports ×3 (B) | ∅16.5 mm holes, 10.5 mm centre-to-centre pitch |

### Module 3/4: Side Panel Interface

| Feature | Detail |
|---|---|
| Snap-Fit Cantilever Lug (C) | Base 8.0 mm wide, insertion depth 12.0 mm |
| Snap-Fit Tolerance | 0.3 mm – 0.4 mm gap for Bambu Lab A1 |

### LIDAR Turret Dome

| Feature | Detail |
|---|---|
| Mounting Pattern (E) | 12-hole M3 on 100 mm PCD |
| Alignment | Must be square to longitudinal axis |

### General A1 Tolerance Guide

| Feature | Tolerance |
|---|---|
| Holes / Recesses | +0.15 mm diameter |
| Snap Fits / Interfaces | 0.35 mm gap |

---

## 6. A1 Print Compliance — Correcting Oversized Parts

**User:** The sheet shows **395 mm** — the A1 print surface is **max 256 mm** (safe limit **240 mm**). We need to split oversized parts into printable sections that snap or screw together. No part wider than 240 mm.

**AI:** Correct. The solution: split wide parts into **symmetrical Left / Right sub-sections** using interlocking dovetail joins secured by internal M3 cross-bolts.

```
LEFT NOSE HALF (≤ 200mm)         RIGHT NOSE HALF (≤ 200mm)
┌───────────────────────────┬───┐ ┌───┬───────────────────────────┐
│  [Camera / Sensor Bay]    │ M │ │ F │    [Ultrasonic Bay]       │
│  (Fits A1 Bed L-to-R)     │ A │ │ E │    (Fits A1 Bed L-to-R)   │
│                           │ L │ │ M │                           │
│                           │ E │ │ A │                           │
└───────────────────────────┴───┴ └───┴───────────────────────────┘
                               │     │
                               └──┬──┘
                                  ▼
                       [Interlocking Dovetail
                        + Dual M3 Pin Fasteners]
```

**Central Joint Details:**
- **Dovetail fit tolerance:** 0.20 mm clearance — friction-fit slide without force.
- **Mechanical lock:** 2× M3 × 25 mm socket head cap screws through horizontal holes.
- **FreeCAD workflow:** Model as one body → apply Datum Plane → sketch dovetail → Boolean Split → drill pin holes.

---

## 7. Part 01A: Nose Left — Sub-Assembly Breakdown

**User:** Part 01A shows as **275 mm** — too large for the A1 (256 mm bed). Can we split it into 2–3 printable parts that snap/screw together?

**AI:** Splitting 01A into **three sub-modules**, all connected via sliding tongue-and-groove joints locked with M3 screws and heat-set inserts.

```
[01A-3: BUMPER PANEL]  ───┐
                           │ (Sliding Vertical Joint)
[01A-1: CAMERA MOUNT] ──┬─┘
                         │ (Internal Brace-Plate)
[01A-2: FRAME BRACKET] ──┘
```

### Sub-Module Dimensions

| Part | Dimensions | Max Span | Orientation | Hardware |
|---|---|---|---|---|
| **01A-1** Camera/Sensor Mount | 110 × 125 × 95 mm | 110 mm | Flat on base | 1× HC-SR04, half camera bay |
| **01A-2** Internal Frame Bracket | 85 × 60 × 40 mm | 85 mm | Standing (L-profile flat) | 4× M3 heat-set, 1× M4 boss |
| **01A-3** Outer Bumper Panel | 195 × 110 × 90 mm | 195 mm | Face up (flat) | Groove for 01A-1 tongue |

### Key Features

**01A-1:**
- Ultrasonic sensor port: ∅16.5 mm
- Half camera bay: 25 × 24 × 18 mm pocket
- 10 mm male sliding tongue on right edge

**01A-2 (PETG — structural):**
- 4× M3 clearance holes (∅3.2 mm) on 30 × 40 mm pitch — locks 01A-1 + 01A-3
- 1× M4 chassis mounting hole (∅4.3 mm) to anchor sub-assembly to skeleton

**01A-3:**
- 10.4 mm female groove slot, 0.20 mm tolerance gap
- Keeps exterior profile and Ryobi styling intact

### Assembly Sequence

1. **Press heat-set inserts** (M3) into pilot holes on 01A-1 and 01A-3 using a soldering iron.
2. **Slide joint:** Align male tongue (01A-1) into female groove (01A-3). Slide vertically until bottom edges are flush.
3. **Install brace (01A-2):** Place underneath the seam. Drive 4× M3 × 12 mm screws up through 01A-2 into the heat-set inserts.
4. **Mount to chassis:** M4 bolt through 01A-2 into Module 2 (Skeleton Spine).

---

## 8. Skeleton Spine — Steel Rod Reinforced Assembly

**User:** Can we also add steel rods from Home Depot to make the skeleton more sturdy? Still needs to print in parts on the Bambu Lab A1.

**AI:** Using **2× 5/16" (M8) zinc-plated threaded rods** running end-to-end to take all tension and bending forces off the plastic.

### Steel Rod Hardware (Home Depot)

| Item | Spec |
|---|---|
| Threaded Rods | 2× 5/16" (M8) zinc-plated, cut to **450 mm** |
| Hex Nuts | 4× 5/16" (M8) |
| Flat Washers | 4× 5/16" (M8) |

### 4-Module Skeleton Breakdown

```
[ FRONT BUMPER FRAME (02A-1) ]  ◄── Rods Pass Through
             │ (Tongue Joint)
[ MOTOR DECK MOUNT  (02A-2) ]  ◄── 40V Motor Mounts Here (70mm BCD)
             │ (Centre Overlap)
[ BATTERY BAY FRONT (02B-1) ]  ◄── Pi Zero Board Mounts Here
             │ (Groove Joint)
[ BATTERY BAY REAR  (02B-2) ]  ◄── OP4060 Battery Cavity & Rod Nuts
```

| Part | Function | Max Dimension | Material |
|---|---|---|---|
| **02A-1** Front Frame | Front bumper + dual steel rod entry ports | 180 mm | PETG |
| **02A-2** Motor Deck | Ryobi 40V motor (70 mm BCD) + rod channels | 215 mm | PETG / PA-CF |
| **02B-1** Battery Bay Front | Pi Zero W housing (58 × 23 mm) + battery front wall | 190 mm | PETG |
| **02B-2** Battery Bay Rear | OP4060 tray (135 × 72 mm) + rod nut traps | 205 mm | PETG |

### Assembly Steps

1. **Cut rods:** Cut 2× threaded rods to 450 mm. Deburr ends.
2. **Interlock modules:** Slide 02A-1 → 02A-2 → 02B-1 → 02B-2 using tongue-and-groove joints, aligning internal rod channels.
3. **Insert steel rods:** Slide rods through the full left and right internal channels front to back.
4. **Tension & lock:** Slip washers on both ends. Thread hex nuts front and rear. Torque evenly to compress all four modules into a single rigid chassis beam.

---

## 9. Part 02A-2: Motor Deck — Blueprint

### Bounding Box (A1 Compliant)

| Axis | Dimension |
|---|---|
| Length (X) | 215.0 mm |
| Width (Y) | 160.0 mm |
| Height (Z) | 115.0 mm |

### Top View (XY Plane)

```
◄───────────────────────────────── 215.0mm ─────────────────────────────────►

┌───────────────────────────────────────────────────────────────────────────┐ ▲
│  (Ø8.5mm Rod Slot)                                     (Ø8.5mm Rod Slot)  │ │
│   (○)                                                   (○)               │ │
│    │                         ┌──────────────────────────────────┐  │      │ │
│    │                         │     Ø70.0mm BCD MOUNTING         │  │      │ │
│    │                         │     4× Ø5.5mm Clearance          │  │      │ │
│    │                         │           (○)        (○)         │  │      │ 160.0mm
│───┼─────────────────────────┼──────────── (┼) ─────────────────┼──┼──────┼── Centreline
│    │                         │           (○)        (○)         │  │      │ │
│    │                         │      Shaft Opening: Ø45.0mm      │  │      │ │
│    │                         └──────────────────────────────────┘  │      │ │
│   (○)                                                   (○)               │ │
└───────────────────────────────────────────────────────────────────────────┘ ▼

◄─ 20mm ─►│◄──────────────────── 175.0mm ─────────────────────►│◄─ 20mm ─►
```

### Side Elevation (XZ Plane)

```
◄───────────────────────────────── 215.0mm ─────────────────────────────────►

┌───────────────────────────────────────────────────────────────────────────┐ ▲
│                        Motor Shaft Flange Deck                            │ 115.0mm
│                     ┌──────────────────────────┐                          │ │
│                     │                          │                          │ ▼
│ ────────────────────┴──────────────────────────┴─────────────────────── │ ▲
│ [ Upper Steel Rod Passage Ø8.5mm ] ──────────► (  ) (Centre Z = 50mm)   │ │ 50.0mm
│                                                                           │ ▼
│ [ Lower Steel Rod Passage Ø8.5mm ] ──────────► (  ) (Centre Z = 20mm)   │ ▲ 20.0mm
└───────────────────────────────────────────────────────────────────────────┘ ┴ Base Z=0.0mm
```

### FreeCAD Modelling Steps

1. **Base block:** Sketch on XY Plane — rectangle 215.0 × 160.0 mm. Pad upward 115.0 mm.
2. **Steel rod channels:** Sketch on front face (YZ Plane). Two circles ∅8.5 mm at Z=20.0 mm and Z=50.0 mm, spaced 140.0 mm apart. Subtractive Pocket through full 215.0 mm.
3. **Motor mount (top face, Z=115.0 mm):** Central ∅45.0 mm shaft clearance circle. Construction circle ∅70.0 mm (BCD). Place 4× ∅5.5 mm clearance holes at 90° intervals. Pocket 15.0 mm deep.

### Complete Skeleton Coordinate Map (Side Elevation — XZ Plane)

```
Z-Axis (Height)
  ▲
120│              [02A-2: Motor Deck]              [02B-2: Battery Tray]
   │           ┌──────────────────────┐         ┌──────────────────────┐
 90│ [02A-1]  ┌┘                      └┐[02B-1] ┌┘                      └┐
   │ ┌──────┐ │                        │┌─────┐ │                        │
 50│─┼──────┼─┼────────────────────────┼┼─────┼─┼────────────────────────┼─ (Top Rod Z=50)
   │ │      │ │  [Ø70mm BCD Motor]     ││[Pi] │ │  [OP4060 Cavity]       │
 20│─┼──────┼─┼────────────────────────┼┼─────┼─┼────────────────────────┼─ (Bot Rod Z=20)
  0└─┴──────┴─┴────────────────────────┴┴─────┴─┴────────────────────────┴──► X-Axis
     0      180                       395     585                       790
     │◄─180─►││◄────── 215mm ─────────►││◄190─►││◄────── 205mm ─────────►│
```

---

## 10. Part 02B-1: Pi Bay

**02B-1** bridges the Motor Deck (02A-2) and Battery Tray (02B-2).

### Bounding Box

| Axis | Dimension |
|---|---|
| Length | 190.0 mm |
| Width | 140.0 mm |
| Height | 90.0 mm |

### Key Features

- **Raspberry Pi Zero W mount:** 4× M2.5 standoffs on 58.0 × 23.0 mm pitch, centred at X=490.0 mm.
- **Steel rod passages:** Continuous ∅8.5 mm channels aligned with all other modules.
- **Battery front wall:** Forms the forward wall of the OP4060 battery cavity.

### How 02B-1 Connects to 02B-2

- Rods pass through: 02A-1 → 02A-2 → **02B-1** → 02B-2.
- 02B-2 contains the full 135.0 × 72.0 mm battery pocket and hex nut traps on the rear face.
- Torquing the rear nuts clamps all four modules into a single rigid unit.

---

## 11. Part 02A-1: Front Frame — Blueprint

**Note:** This is **one single solid 3D-printed block**. Its footprint is 180 × 110 mm — well within the Bambu Lab A1's 256 mm bed. The "hollow parts" seen in drawings are internal features (tunnels, counterbores, slots) subtracted from the solid.

### Bounding Box

| Axis | Dimension |
|---|---|
| Width (Y) | 180.0 mm |
| Length (X) | 110.0 mm |
| Height (Z) | 90.0 mm |

### Top View (XY Plane)

```
◄───────────────────────────── 180.0mm ──────────────────────────────►

┌───────────────────────────────────────────────────────────────────┐ ▲
│  (Ø16.0mm Counterbore/Ø8.5mm Pass)   (Ø16.0mm Counterbore/Ø8.5mm)│ │
│   ( O )                                    ( O )                  │ │
│    │                                         │                    │ │
│    │                                         │                    │ 110.0mm
│───┼─────────────────────────────────────────┼────────────────────┼── Centreline
│    │                                         │                    │ │
│   ( O )                                    ( O )                  │ │
└────┬──────────────────────────────────────────────────────────┬───┘ ▼
     └─────────────────── Male Alignment Tongue ────────────────┘
                         (10.0mm Extrusion → Part 02A-2)
```

### Front Elevation (YZ Plane)

```
◄───────────────────────────── 180.0mm ──────────────────────────────►

┌───────────────────────────────────────────────────────────────────┐ ▲
│   [M4 Vertical Slots]                           [M4 Vertical Slots]│ │ 90.0mm
│     ┌───┐                                           ┌───┐         │ │
│     │ | │  ( O ) Upper Rod Entry (Z=50.0mm)  ( O )  │ | │         │ ▼
│     └───┘                                           └───┘         │ ▲
│     ┌───┐                                           ┌───┐         │ │ 50.0mm
│     │ | │  ( O ) Lower Rod Entry (Z=20.0mm)  ( O )  │ | │         │ ▼
│     └───┘                                           └───┘         │ ▲ 20.0mm
└───────────────────────────────────────────────────────────────────┘ ┴ Base Z=0.0mm
```

### Wheel Attachment (Top-Down + Side View)

```
================================================================================
PART 02A-1: FRONT FRAME & WHEEL ATTACHMENT
================================================================================

                          THE SINGLE SOLID BLOCK (PART 02A-1)
                          ┌──────────────────────────┐
  LEFT WHEEL ASSEMBLY     │                          │     RIGHT WHEEL ASSEMBLY
  (bolts to left side)    │   [ ]  Vertical  [ ]     │     (bolts to right side)
                          │   [ ]  Slots     [ ]     │
  [ DRIVE WHEEL ]         │   [ ]            [ ]     │         [ DRIVE WHEEL ]
       │                  │   [O]◄──────────►[O]     │               │
  ┌────┴────┐  Bolts into │   (O) Rod Tubes  (O)     │ Bolts into  ┌─┴───────┐
  │ BRACKET ├── side slots┤                          ├─ side slots ─┤ BRACKET │
  │  "L"    │  (M4 Fasten)│                          │  (M4 Fasten) │  "L"    │
  └─────────┘             └────────────┬─────────────┘              └─────────┘
                                       │
                               Interlock Tongue
                              (Fits into Motor Deck 02A-2)
```

**Height Adjustment:** M4 vertical slots on each side allow up to **15.0 mm** of travel, setting the cutting blade ground clearance.

### FreeCAD Modelling Steps

1. **Base block:** Sketch on XY Plane — rectangle 110.0 × 180.0 mm. Pad upward 90.0 mm.
2. **Steel rod channels + counterbores:** Sketch on front face (YZ). Two ∅8.5 mm circles at Z=20.0 and Z=50.0 mm, 140.0 mm apart. Concentric ∅16.0 mm circles. Pocket ∅16.0 mm circles 6.0 mm deep (bolt head seat). Pocket ∅8.5 mm circles through full 110.0 mm.
3. **Male tongue:** Sketch on rear face (X=110.0 mm). Inner rectangle offset 5.0 mm from edges. Pad outward 10.0 mm.
4. **Wheel slots:** Sketch on left/right side faces (XZ). Two vertical M4-width slots, 20.0 mm travel height. Pocket 10.0 mm into side walls.

---

## 12. Full System Assembly & Bill of Materials

*(AI-generated complete system assembly drawing provided)*

### Complete Bill of Materials

| Item | Part Name | Qty | Description / Source | Material |
|---|---|---|---|---|
| 1 | **FRONT FRAME (02A-1)** | 1 | 3D Printed — 180×110×90 mm | PETG / PA-CF |
| 2 | **MOTOR DECK (02A-2)** | 1 | 3D Printed — 215×160×115 mm | PETG / PA-CF |
| 3 | **PI BAY (02B-1)** | 1 | 3D Printed Electronics Bay | PETG / PA-CF |
| 4 | **BATTERY TRAY (02B-2)** | 1 | 3D Printed Rear Enclosure + Nut Traps | PETG / PA-CF |
| 5 | **RYOBI 40V MOTOR** | 1 | OEM Brushless Motor (from RY401011VNM) | Ryobi |
| 6 | **M8 THREADED ROD** | 2 | Home Depot — cut to 450 mm | Steel |
| 7 | **M8 NUT** | 4 | Home Depot Structural Hex Nut | Steel |
| 8 | **M8 WASHER** | 4 | Home Depot — Ø30 mm O.D. | Steel |
| 9 | **RYOBI OP4060 BATTERY** | 1 | OEM 40V Li-Ion Pack | Ryobi |
| 10 | **RASPBERRY PI ZERO W** | 1 | Single Board Computer | PCB |
| 11 | **DRIVE WHEEL Ø120 mm** | 2 | Height-Adjustable Front Drive | Hybrid |
| 12 | **REAR WHEEL Ø80 mm** | 2 | Rear Caster / Axle Support | Hybrid |
| 13 | **M4 FASTENER KIT** | 1 | Various lengths — internal/wheel screws | Steel |

> **Material Note:** Use PETG for general construction. Use **PA-CF** specifically for 02A-1 (Front Frame) and 02A-2 (Motor Deck) where motor heat and wheel stress concentrate.

---

## 13. Bare Chassis & Wheel Attachment Explained

**User:** I don't understand how the front wheels are attached and what the robot looks like with no shell. Is the bumper part the chassis or the shell?

**AI:**

### Is the Front Bumper Part of the Chassis or Shell?

**100% chassis.** Part 02A-1 (Front Frame) is the front structural anchor — not a decorative cover. The two M8 steel rods insert directly into its front face. Torquing the rear nuts pulls 02A-1 backward, sandwiching all four modules into one rigid spine.

### Wheel Attachment

```
================================================================================
BARE CHASSIS (NO SHELL): FRONT WHEEL ATTACHMENT — SIDE VIEW
================================================================================

      Part 02A-1: Front Frame Hub
      ┌───────────────────────────────┐
      │                               │
      │   ┌───┐ Vertical Adjustment   │      Custom Wheel Mount Bracket
      │   │ │ │ Slots (M4 Screws)     │       ┌──────────────┐
      │   │ │ │ ◄─────────────────────┼───────┤ M4 Bolt      │
      │   └───┘                       │       │              │
      │   ┌───┐ (Allows 15mm          │       │   [ Axle ]───┼───► Drive Wheel (Ø120mm)
      │   │ │ │  height adjustment)   │       │              │
      │   └───┘                       │       └──────────────┘
      └───────────────────────────────┘
```

### What the Bare Robot Looks Like (No Shell)

| Location | What You See |
|---|---|
| **Front** | Blocky 02A-1 hub, two wheels on side brackets, recessed rod bolt heads |
| **Centre-Front** | 02A-2 with exposed Ryobi 40V motor on top, shaft pointing down through Ø45 mm opening |
| **Centre-Rear** | 02B-1 with exposed Raspberry Pi Zero on four M2.5 standoffs |
| **Rear** | 02B-2 with 40V battery slid in from the rear, 4× M8 hex nuts exposed |
| **Sides** | Two steel rods running left and right internal channels, clamping all modules |

> This open skeleton is fully functional on its own — no cosmetic shell is required for the robot to drive or cut grass.

---

## 14. Repository Setup — GitHub Migration

**User:** I need to save this conversation and migrate it to a repository. Can you give me the full detail to set up the repository on GitHub?

### Repository Structure

```
RY-ROBO-CHASSIS/
├── README.md                        # Full project overview, specs, and parts list
├── docs/
│   ├── 02A-1_Front_Frame.md
│   ├── 02A-2_Motor_Deck.md
│   ├── 02B-1_Pi_Bay.md
│   └── 02B-2_Battery_Tray.md
├── cad/                             # FreeCAD source files (.FCStd)
├── conversations/                   # Chat session logs
└── scripts/                         # Setup and utility scripts
```

### Automated Setup Script (Bash)

```bash
#!/bin/bash
set -e

REPO_NAME="RY-ROBO-CHASSIS"
echo "Creating repository structure for $REPO_NAME..."
mkdir -p "$REPO_NAME/docs"
mkdir -p "$REPO_NAME/cad"
mkdir -p "$REPO_NAME/scripts"
mkdir -p "$REPO_NAME/conversations"

cd "$REPO_NAME"
git init
git add .
git commit -m "Initial commit: RY-ROBO complete chassis specs, BOM, and assembly documentation"
echo "Repository initialized successfully locally!"
```

### Push to GitHub

```bash
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/RY-ROBO-CHASSIS.git
git branch -M main
git push -u origin main
```

### Save This Conversation

```bash
# Add conversation log
git add conversations/
git commit -m "Add full chat history and session log for chassis and front frame design"
git push origin main
```

---

*End of conversation log.*
