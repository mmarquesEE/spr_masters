# Biosense DOCE OpticStudio model

`DOCE.zos` is the current saved non-sequential model. Its 24 objects include
the HL6748MG source, collimator, LPVISE050-A window and ideal Jones polarizer,
apertures, fold mirror, water volumes, TOPAS COC Boolean geometry, holographic
surface using `viir_grating.dll`, coated sensing region, detector, and a dummy
coating surface for visualization. The sensing face uses gold-only `AU_50NM`.

`generate_doce_lens_file.m` reads `DOCE.zos` through the shared parser in
`../`, writes `../agent/snapshots/DOCE_snapshot.mat`, and exports the
standalone `../agent/generated/build_doce_from_snapshot.m`. It does not
change the saved model. The exported builder creates `DOCE_generated.zos` by
default and accepts a different output path. It requires the catalog, coating
file, and diffractive DLL in `dependencies/` to be installed in OpticStudio.

`raytrace_doce.m` loads `DOCE.zos` and traces an air reference and six
water-index offsets from 0 to 0.005. Optional sensitivity traces use positive
and negative perturbations of 1e-4 RIU. The detector arrays are saved in
`outputs/results_doce.mat`. `generate_doce_figures.m` reads those results and
exports response and detector figures. The raytrace script sets its own trace
controls and does not save changes to the lens file.
