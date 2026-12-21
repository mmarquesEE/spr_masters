# OpticStudio simulation code

`PGBIO/`, `DOCE/`, and `SMARTPHONE/` contain the saved optical models,
dependencies, MATLAB raytrace scripts, figure scripts, and separate `outputs/`
directories for detector data and plots.

`parse_zos_to_mat.m` reads a saved `.zos` through ZOS-API and writes a snapshot.
`generate_zosapi_matlab_script.m` turns that snapshot into standalone MATLAB
code that builds the model. Each system's `update_*_zos_build.m` runs both
steps. The snapshots and exported builders are kept with their systems.

Each `raytrace_*.m` loads its saved model, sets the trace controls and analyte
cases through ZOS-API, and saves detector arrays without saving changes to the
model. `matlab_utils/` contains only the MATLAB functions shared by the figure
generation scripts.
