# Biosense DOCE simulation outputs

`results_doce.mat` contains an air reference and central/minus/plus detector images, and the PNGs were generated from it. To refresh the results from the current `DOCE.zos`, run `../raytrace_doce.m` and then `../generate_doce_figures.m`. The lens export wrapper `../generate_doce_lens_file.m` generates MATLAB source code; it does not rerun the ray tracing.

The user asked to keep the images in `legacy_images/`. The older DOCE sweep MAT file and its single response plot were removed with their superseded scripts.
