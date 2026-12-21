function [outputFile, sensitivity, widths, widthFile, sensitivityFile, fomFile] = generate_pgbio_figures()
%GENERATE_FIGURES Export PGBIO SPR figures from saved detector data.
    %% Results and shared plotting functions
    modelDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(fileparts(modelDir), 'matlab_utils'));
    resultFile = fullfile(modelDir, 'outputs', 'results_pgbio.mat');

    %% Figure ROIs: normalized [start end] fractions of detector dimensions
    % Two rows select the two separate bands used for the response curves.
    roi.imageRows = [0.2203 0.7772];
    roi.imageColumns = [0.3267 0.8218];
    roi.responseRows = [0.2698 0.4183; 0.5916 0.7401];
    roi.responseColumns = [0.2937 0.7888];
    roi.fwhmRows = roi.responseRows;
    roi.fwhmColumns = roi.responseColumns;
    roi.sensitivityRows = roi.responseRows;
    roi.sensitivityColumns = roi.responseColumns;
    roi.fomRows = roi.responseRows;
    roi.fomColumns = roi.responseColumns;
    skipFirstOffsetInResponsePlot = false;

    %% Generate figures
    [outputFile, sensitivity, widths, widthFile, sensitivityFile, fomFile] = ...
        generate_spr_figures(resultFile, 'PGBIO', 710, roi, skipFirstOffsetInResponsePlot);
end
