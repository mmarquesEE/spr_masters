function [outputFile, sensitivity, widths, widthFile, sensitivityFile, fomFile] = generate_spr_figures(resultFile, platform, wavelengthNm, roi, skipFirstOffsetInResponsePlot)
%GENERATE_SPR_FIGURES Plot a detector sweep saved by either optical model.
% The caller supplies a separate ROI for each figure.

    %% Load simulation results
    outputDir = fileparts(resultFile);
    data = load(resultFile, ...
        'airReferenceDetectorData', 'detectorData', 'detectorDataMinus', ...
        'detectorDataPlus', 'NdOffsetList', 'sensitivityOffset');

    %% Figure properties
    curvesTitlesFontSize = 30;
    curvesLabelsFontSize = 28;
    curvesTicksFontSize = 24;
    curvesLegendsFontSize = 20;

    detectorImageFigureSize = [700 2400];
    detectorImageTitleFontSize = 22;
    detectorImagePanelTitlesFontSize = 20;
    detectorImageLabelsFontSize = 18;
    detectorImageTicksFontSize = 16;

    %% Resolve each normalized ROI against the saved detector dimensions
    detectorRows = size(data.detectorData{1}, 1);
    detectorColumns = size(data.detectorData{1}, 2);
    roi.imageRows = roi_from_fraction(roi.imageRows, detectorRows);
    roi.imageColumns = roi_from_fraction(roi.imageColumns, detectorColumns);
    roi.responseRows = roi_from_fraction(roi.responseRows, detectorRows);
    roi.responseColumns = roi_from_fraction(roi.responseColumns, detectorColumns);
    roi.fwhmRows = roi_from_fraction(roi.fwhmRows, detectorRows);
    roi.fwhmColumns = roi_from_fraction(roi.fwhmColumns, detectorColumns);
    roi.sensitivityRows = roi_from_fraction(roi.sensitivityRows, detectorRows);
    roi.sensitivityColumns = roi_from_fraction(roi.sensitivityColumns, detectorColumns);
    roi.fomRows = roi_from_fraction(roi.fomRows, detectorRows);
    roi.fomColumns = roi_from_fraction(roi.fomColumns, detectorColumns);

    hasSensitivity = all(~cellfun(@isempty, data.detectorDataMinus)) && ...
        all(~cellfun(@isempty, data.detectorDataPlus));

    %% Detector images
    imageFig = figure('Position', [100 100 detectorImageFigureSize]);
    cleanupImageFigure = onCleanup(@() close(imageFig));
    tiles = tiledlayout(imageFig, ceil(numel(data.NdOffsetList)/2),2, ...
        'TileSpacing', 'compact', 'Padding', 'compact');
    for index = 1:numel(data.NdOffsetList)
        imageAx = nexttile(tiles);
        imagesc(imageAx, roi.imageColumns, roi.imageRows, ...
            data.detectorData{index}(roi.imageRows, roi.imageColumns));
        colormap("gray");
        axis(imageAx, 'image');
        imageAx.TickLabelInterpreter = 'latex';
        imageAx.FontSize = detectorImageTicksFontSize;
        if (index == numel(data.NdOffsetList)) || (index == numel(data.NdOffsetList) - 1)
            xlabel(imageAx, 'Column (pixel)', 'Interpreter', 'latex', 'FontSize', detectorImageLabelsFontSize);
        end
        if mod(index,2)
            ylabel(imageAx, 'Row (pixel)', 'Interpreter', 'latex', 'FontSize', detectorImageLabelsFontSize);
        end
        title(imageAx, "$ \Delta n_{\mathrm{H2O}} = " + num2str(data.NdOffsetList(index),"%.3f" + "$"), ...
            'Interpreter', 'latex', 'FontSize', detectorImagePanelTitlesFontSize);
    end
    title(tiles, sprintf('Detector irradiance -- %s (%d nm)', platform, wavelengthNm), ...
        'Interpreter', 'latex', 'FontSize', detectorImageTitleFontSize);
    imageFile = fullfile(outputDir, sprintf('Detector_Images_%s_%dnm.png', platform, wavelengthNm));
    exportgraphics(imageFig, imageFile, 'Resolution', 300);

    %% Angular interrogation response and derived measurements
    fig = figure;
    cleanupFigure = onCleanup(@() close(fig));
    hold on;
    firstIndex = 1 + double(skipFirstOffsetInResponsePlot);
    widths = nan(size(data.NdOffsetList));
    sensitivity = nan(size(data.NdOffsetList));
    filterObj = fspecial("gaussian",10,0.85);
    fom = nan(size(data.NdOffsetList));
    for index = 1:numel(data.NdOffsetList)
        profile = normalizedProfile(data.detectorData{index}, ...
            data.airReferenceDetectorData, roi.responseRows, roi.responseColumns, filterObj);
        widthProfile = normalizedProfile(data.detectorData{index}, ...
            data.airReferenceDetectorData, roi.fwhmRows, roi.fwhmColumns, filterObj);
        widths(index) = fwhm(widthProfile);

        if hasSensitivity
            sensitivity(index) = pixelSensitivity(data.detectorDataMinus{index}, ...
                data.detectorDataPlus{index}, data.airReferenceDetectorData, ...
                roi.sensitivityRows, roi.sensitivityColumns, filterObj, data.sensitivityOffset);
            fomProfile = normalizedProfile(data.detectorData{index}, ...
                data.airReferenceDetectorData, roi.fomRows, roi.fomColumns, filterObj);
            fomSensitivity = pixelSensitivity(data.detectorDataMinus{index}, ...
                data.detectorDataPlus{index}, data.airReferenceDetectorData, ...
                roi.fomRows, roi.fomColumns, filterObj, data.sensitivityOffset);
            fom(index) = abs(fomSensitivity) / fwhm(fomProfile);
        end

        fprintf('N_d = %.4g: FWHM = %.4g pixels\n', data.NdOffsetList(index), widths(index));
        if index < firstIndex
            continue;
        end
        plot(profile, 'LineWidth', 1.5, 'DisplayName', ...
            sprintf("$ \\Delta n_{ \\mathrm{H2O}} = %.4g$", data.NdOffsetList(index)));
    end
    hold off;
    grid on;

    ax = gca;
    ax.TickLabelInterpreter = 'latex';
    ax.FontSize = curvesTicksFontSize;

    ylim([0 1]);
    xlabel('Pixel', 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
    ylabel('Normalized water/air response', 'Interpreter', 'latex',FontSize=curvesLabelsFontSize);
    title(sprintf('Angular Interrogation Response - %s (%d nm)', platform, wavelengthNm), 'Interpreter', 'latex', FontSize=curvesTitlesFontSize);
    legend('Location', 'best', 'Interpreter', 'latex', FontSize=curvesLegendsFontSize);
    outputFile = fullfile(outputDir, sprintf('Angular_Interrogation_Response_%s_%dnm.png', platform, wavelengthNm));
    exportgraphics(fig, outputFile, 'Resolution', 300);

    %% FWHM figure from its own ROI
    widthFig = figure;
    cleanupWidthFigure = onCleanup(@() close(widthFig));
    plot(data.NdOffsetList, widths, 'o-', 'LineWidth', 1.5);
    grid on;
    widthAx = gca;
    widthAx.TickLabelInterpreter = 'latex';
    widthAx.FontSize = curvesTicksFontSize;
    xlabel("$\Delta n_{\mathrm{H2O}}$", 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
    ylabel('FWHM (pixels)', 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
    title(sprintf('SPR Dip Width - %s (%d nm)', platform, wavelengthNm), 'Interpreter', 'latex', FontSize=curvesTitlesFontSize);
    widthFile = fullfile(outputDir, sprintf('SPR_FWHM_%s_%dnm.png', platform, wavelengthNm));
    exportgraphics(widthFig, widthFile, 'Resolution', 300);

    %% Optional sensitivity and figure-of-merit figures
    sensitivityFile = '';
    fomFile = '';
    if hasSensitivity
        sensitivityFig = figure('Visible', 'off');
        cleanupSensitivityFigure = onCleanup(@() close(sensitivityFig));
        plot(data.NdOffsetList, sensitivity, 'o-', 'LineWidth', 1.5);
        grid on;
        sensitivityAx = gca;
        sensitivityAx.TickLabelInterpreter = 'latex';
        sensitivityAx.FontSize = curvesTicksFontSize;
        xlabel("$\Delta n_{\mathrm{H2O}}$", 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
        ylabel('Sensitivity (pixels/RIU)', 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
        title(sprintf('SPR Pixel Sensitivity - %s (%d nm)', platform, wavelengthNm), 'Interpreter', 'latex', FontSize=curvesTitlesFontSize);
        sensitivityFile = fullfile(outputDir, sprintf('SPR_Sensitivity_%s_%dnm.png', platform, wavelengthNm));
        exportgraphics(sensitivityFig, sensitivityFile, 'Resolution', 300);

        fomFig = figure('Visible', 'off');
        cleanupFomFigure = onCleanup(@() close(fomFig));
        plot(data.NdOffsetList, fom, 'o-', 'LineWidth', 1.5);
        grid on;
        fomAx = gca;
        fomAx.TickLabelInterpreter = 'latex';
        fomAx.FontSize = curvesTicksFontSize;
        xlabel("$\Delta n_{\mathrm{H2O}}$", 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
        ylabel('FOM (RIU$^{-1}$)', 'Interpreter', 'latex', FontSize=curvesLabelsFontSize);
        title(sprintf('SPR Figure of Merit - %s (%d nm)', platform, wavelengthNm), 'Interpreter', 'latex', FontSize=curvesTitlesFontSize);
        fomFile = fullfile(outputDir, sprintf('SPR_FOM_%s_%dnm.png', platform, wavelengthNm));
        exportgraphics(fomFig, fomFile, 'Resolution', 300);
    end
end

%% Build a normalized one-dimensional response from a detector ROI
function profile = normalizedProfile(detectorData, airData, rows, columns, filterObj)
    relative = relativeProfile(detectorData, airData, rows, columns, filterObj);
    profile = movmean(relative ./ max(relative, [], 'omitnan'), 10);
end

%% Measure dip displacement from the two sensitivity traces
function sensitivity = pixelSensitivity(minusData, plusData, airData, rows, columns, filterObj, offset)
    minusProfile = relativeProfile(minusData, airData, rows, columns, filterObj);
    plusProfile = relativeProfile(plusData, airData, rows, columns, filterObj);
    minusPixel = dipPixel(movmean(minusProfile, 10));
    plusPixel = dipPixel(movmean(plusProfile, 10));
    sensitivity = (plusPixel - minusPixel) / (2 * offset);
end

function profile = relativeProfile(detectorData, airData, rows, columns, filterObj)
    airProfile = mean(airData(rows, columns), 1);
    airProfile(airProfile == 0) = NaN;
    filtered = imfilter(detectorData(rows, columns), filterObj, "replicate");
    profile = mean(filtered, 1) ./ airProfile;
end

%% Locate the SPR dip
function pixel = dipPixel(profile)
% Locate the smoothed dip minimum with three-point parabolic interpolation.
    [~, index] = min(profile, [], 'omitnan');
    if index <= 1 || index >= numel(profile) || ...
            any(~isfinite(profile(index-1:index+1)))
        pixel = NaN;
        return;
    end
    neighbors = profile(index-1:index+1);
    curvature = neighbors(1) - 2*neighbors(2) + neighbors(3);
    if curvature <= 0
        pixel = index;
    else
        pixel = index + 0.5 * (neighbors(1) - neighbors(3)) / curvature;
    end
end
