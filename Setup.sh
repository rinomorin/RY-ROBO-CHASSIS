#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# 1. Initialize local repository directory
REPO_NAME="RY-ROBO-CHASSIS"
echo "Creating repository structure for $REPO_NAME..."
mkdir -p "$REPO_NAME/docs"
mkdir -p "$REPO_NAME/cad"
mkdir -p "$REPO_NAME/scripts"

cd "$REPO_NAME"

# 2. Create the Master README.md file
cat << 'EOF' > README.md
# RY-ROBO Conversion: Complete Chassis & Spine Assembly

## Overview
This repository contains the complete structural design, FreeCAD modeling parameters, and assembly specifications for our modular robotic chassis conversion. The entire system is engineered around a modular "Skeleton Spine" locked together with continuous Home Depot steel threaded rods, fully optimized to fit within the Bambu Lab A1 print bed limits ($256\text{mm} \times 256\text{mm}$).

---

## Complete Bill of Materials (BOM) & Hardware Schedule

| Item | Part Name | Qty | Description / Source | Material |
| :--- | :--- | :--- | :--- | :--- |
| 1 | **FRONT FRAME (02A-1)** | 1 | 3D Printed Structural Hub (180x110x90mm) | PETG / PA-CF |
| 2 | **MOTOR DECK (02A-2)** | 1 | 3D Printed Motor Mount Skeleton | PETG / PA-CF |
| 3 | **PI BAY (02B-1)** | 1 | 3D Printed Electronics Bay (Pi Zero Standoffs) | PETG / PA-CF |
| 4 | **BATTERY TRAY (02B-2)** | 1 | 3D Printed Rear Enclosure & Nut Traps | PETG / PA-CF |
| 5 | **RYOBI 40V MOTOR** | 1 | OEM Brushless Motor | Ryobi |
| 6 | **M8 THREADED ROD** | 2 | Home Depot ($450\text{ mm}$ length) | Steel |
| 7 | **M8 NUT** | 4 | Home Depot Structural Hex Nut | Steel |
| 8 | **M8 WASHER** | 4 | Home Depot ($\varnothing 30\text{ mm}$ O.D.) | Steel |
| 9 | **RYOBI OP4060 BATTERY** | 1 | OEM 40V Li-Ion Power Pack | Ryobi |
| 10 | **RASPBERRY PI ZERO** | 1 | Single Board Computer Controller | PCB |
| 11 | **DRIVE WHEEL ($\varnothing 120\text{ mm}$)** | 2 | Height-Adjustable Front Wheels | Hybrid |
| 12 | **REAR WHEEL ($\varnothing 80\text{ mm}$)** | 2 | Rear Caster/Axle Support | Hybrid |
| 13 | **M4 FASTENER KIT** | 1 | Various lengths for brackets and slots | Steel |

---

## Assembly Architecture
1. **The Spine System:** Two continuous $450\text{ mm}$ M8 steel threaded rods slide through internal passages ($\varnothing 8.5\text{ mm}$ clear holes) running from the front bumper through all modules.
2. **Locking Mechanism:** Hex nuts and washers are torqued down into integrated nut traps at the rear face of the battery tray (02B-2), clamping the entire assembly into a rigid framework.
3. **Front Wheel Integration:** Part 02A-1 features vertical M4 slots on its left and right outer walls, allowing adjustable $L$-shaped brackets to mount the drive wheels with up to $15.0\text{ mm}$ of vertical height adjustment for ground clearance.
EOF

# 3. Create module documentation in docs/
cat << 'EOF' > docs/02A-1_Front_Frame.md
# Part 02A-1: Front Frame

- **Dimensions:** $180.0\text{ mm}$ (Width Y) $\times 110.0\text{ mm}$ (Length X) $\times 90.0\text{ mm}$ (Height Z).
- **Features:**
  - Dual $\varnothing 8.5\text{ mm}$ through-channels with front $\varnothing 16.0\text{ mm} \times 6.0\text{ mm}$ deep counterbores to hide bolt heads flush.
  - Rear $10.0\text{ mm}$ male interlock tongue matching Part 02A-2.
  - Side vertical M4 slots ($20.0\text{ mm}$ travel) for height-adjustable wheel brackets.
EOF

# 4. Initialize Git and make the first commit
git init
git add .
git commit -m "Initial commit: RY-ROBO complete chassis specs, BOM, and assembly documentation"

echo "Repository initialized successfully locally!"
EOF