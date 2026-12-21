# PGBIO simulation outputs

`results_pgbio.mat` stores the air-reference detector image; the central, minus, and plus detector image arrays; the refractive-index offsets; and the trace, model, and analysis settings. The saved file has six central offsets from 0 to 0.005 in 0.001 steps and uses a ±0.0001 RIU perturbation at each offset. These values match the current `raytrace_pgbio.m` settings.

`generate_figures.m` processes the saved detector images with the shared `../../matlab_utils/generate_spr_figures.m` function. It averages the selected rows, divides each water profile by the air-reference profile, normalizes the result, and exports the response, FWHM, sensitivity, and FOM figures. The response and FWHM plots contain only the central offsets. The ROI and other analysis settings are stored in the MAT file.

Compare PGBIO predictions only with the corresponding PGBIO experimental images.
