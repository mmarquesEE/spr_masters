# Biosense PGBIO OpticStudio model

`PGBIO.zos` is the current saved non-sequential model. It has 19 objects,
including the HL7002MG diode source, collimator, LPVISE050-A window and ideal
Jones polarizer, two apertures, cylindrical lens, fold mirror, H2O analyte,
N-BK7 STEP prism, detector, and dummy coating surfaces for visualization. The
selected wavelength is 710 nm. The prism sensing face uses `Cr_2_AU_50`.

`generate_pgbio_lens_file.m` reads `PGBIO.zos` through the shared parser in
`../`, writes `../agent/snapshots/PGBIO_snapshot.mat`, and exports the
standalone `../agent/generated/build_pgbio_from_snapshot.m`. It does not
change the saved model. Run the exported builder to create a new `.zos` without
the original lens file. Its default output is `PGBIO_generated.zos` beside
the exported script; pass an explicit output path to place it elsewhere.

The exported builder requires `PPBIO.step`, `VIIR_MATERIALS.AGF`, and
`MYCOATING.DAT` from `dependencies/` to be installed in the corresponding
OpticStudio user directories. `LJ1960L1.zmx` documents the cylindrical lens
but is not loaded by the builder. The diode's 40 mW source power comes from
a catalog test condition; its 0.001 mm emitting half widths and zero
astigmatism are model assumptions.

`raytrace_pgbio.m` loads `PGBIO.zos` without saving changes. It traces an air
reference and six water-index offsets from 0 to 0.005. Optional sensitivity
traces use positive and negative perturbations of 1e-4 RIU. It saves detector
arrays in `outputs/results_pgbio.mat`. `generate_pgbio_figures.m` reads that
file and exports figures under `outputs/`. The raytrace script sets its own
trace controls and disables ray and path file saving.
