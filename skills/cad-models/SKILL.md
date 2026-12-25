---
name: cad-models
description: >-
  Design 3D CAD parts and enclosures (boxes, cases, brackets, mounts) as code with CadQuery, and export STEP for Fusion 360 or SolidWorks plus STL for 3D printing.
  Use when the user asks for a 3D model, an enclosure or box for a PCB, a part to open in Fusion or SolidWorks, or a STEP or STL file.
---
# CAD models with CadQuery
- Run models with `cad-python` (CadQuery 2.8 in its own Python 3.12 venv). Work in millimetres. Look CadQuery API details up in Context7.
- Put every dimension in named variables at the top (inner size, wall, fillet, clearances), so a change is one line.
- Before modelling, get the inner size or the PCB (outline, mounting holes, connector positions), how it closes, and how it is made.
- Print-friendly defaults: FDM wall 2 mm, lid clearance 0.3 mm, M3 boss 7 mm outside with a 2.5 mm pilot (self-tapping) or 4.2 mm (heat-set insert).
- From KiCad, `kicad-cli pcb export step` gives the board as STEP to fit the enclosure around, when KiCad is installed.
- Check before sending: `shape.val().isValid()`, the bounding box, and that mating parts do not intersect.
- Export with `cq.exporters.export`: `.step` for Fusion or SolidWorks (opens as solid bodies, without the feature history), `.stl` for printing, `.svg` for a preview.
- Preview: export SVG with `opt={"projectionDir": (1, -1, 1), "showHidden": False}`, screenshot it to PNG with Playwright (`require('playwright')`, Chromium), look at it,
  then send the STEP, STL and PNG with SendUserFile.
