function [outputFile, sensitivity, widths, widthFile, sensitivityFile, fomFile] = generate_doce_figures()
%GENERATE_DOCE_FIGURES Export DOCE SPR figures from saved detector data.
    %% Results and shared plotting functions
    modelDir = fileparts(mfilename('fullpath'));
    addpath(fullfile(fileparts(modelDir), 'matlab_utils'));
    resultFile = fullfile(modelDir, 'outputs', 'results_doce.mat');

    %% Figure ROIs: normalized [start end] fractions of detector dimensions
    % Two rows select the two separate bands used for the response curves.
    roi.imageRows = [0.2203 0.7772];
    roi.imageColumns = [0.1617 0.6568];
    roi.responseRows = [0.2574 0.4183; 0.5792 0.7401];
    roi.responseColumns = [0.2277 0.6073];
    roi.fwhmRows = roi.responseRows;
    roi.fwhmColumns = roi.responseColumns;
    roi.sensitivityRows = roi.responseRows;
    roi.sensitivityColumns = roi.responseColumns;
    roi.fomRows = roi.responseRows;
    roi.fomColumns = roi.responseColumns;
    skipFirstOffsetInResponsePlot = false;

    %% Generate figures
    [outputFile, sensitivity, widths, widthFile, sensitivityFile, fomFile] = ...
        generate_spr_figures(resultFile, 'DOCE', 670, roi, skipFirstOffsetInResponsePlot);
end
