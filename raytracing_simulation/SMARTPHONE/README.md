# Smartphone DOCE OpticStudio model

`LENS.zos` is the current saved non-sequential model. Its 17 objects include
one `viir_cam_pupil.dll` source for full-field images, three native Source Two
Angle sources for red, green, and blue sweep data, the DOCE geometry, analyte,
and angular Detector Color object.

`generate_smartphone_lens_file.m` reads `LENS.zos` through the shared parser
in `../`, writes `../agent/snapshots/SMARTPHONE_snapshot.mat`, and exports
the standalone `../agent/generated/build_smartphone_from_snapshot.m`. It does
not change the saved model. The exported builder creates `LENS_generated.zos`
by default and accepts a different output path. The source and diffraction
DLLs, material catalog, and coating file in `dependencies/` must be installed
in OpticStudio before running the exported builder.

`raytrace_smartphone.m` loads `LENS.zos` without saving changes. It uses the
DLL source for air and water full-field images, then the three native sources
for an air reference and six water-index offsets from 0 to 0.005. It saves
angular detector data in `outputs/results_smartphone.mat`.
`generate_smartphone_figures.m` reads those results and exports the figures.
