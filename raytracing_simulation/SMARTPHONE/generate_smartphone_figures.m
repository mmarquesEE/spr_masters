function [channelFile, ratioFile, imageFile, widthFile, airImageFile] = generate_smartphone_figures()
%GENERATE_SMARTPHONE_FIGURES Plot detector images and CIE XYZ responses.
    %% Load results
    modelDir = fileparts(mfilename('fullpath'));
    outputDir = fullfile(modelDir, 'outputs');
    data = load(fullfile(outputDir, 'results_smartphone.mat'), ...
        'airReferenceDetectorData', 'airFullFOVRgb', 'waterFullFOVRgb', ...
        'detectorData', 'NdOffsetList');
    addpath(fullfile(fileparts(modelDir), 'matlab_utils'));

    %% Figures properties

    titlesFontSize = 22;
    labelsFontSize = 18;
    ticksFontSize = 16;
    legendsFontSize = 14;

    curvesFiguresSizes = [650 3100];
    detectorImageFigureSize = [600 600];
    detectorImageTitlesFontSize = 22;
    detectorImageLabelsFontSize = 18;
    detectorImageTicksFontSize = 20;


    %% Figure ROIs: normalized [start end] fractions, independently editable
    channelRoi = [0.28 0.5];
    ratioRoi = [0.28 0.5];
    fwhmRoi = [0.28 0.5];
    airImageRowRoi = [0 1];
    airImageColumnRoi = [0 1];
    waterImageRowRoi = [0 1];
    waterImageColumnRoi = [0 1];

    channelRoiPixels = roi_from_fraction(channelRoi, size(data.detectorData{1}, 1));
    ratioRoiPixels = roi_from_fraction(ratioRoi, size(data.detectorData{1}, 1));
    fwhmRoiPixels = roi_from_fraction(fwhmRoi, size(data.detectorData{1}, 1));
    airImageRows = roi_from_fraction(airImageRowRoi, size(data.airFullFOVRgb, 1));
    airImageColumns = roi_from_fraction(airImageColumnRoi, size(data.airFullFOVRgb, 2));
    waterImageRows = roi_from_fraction(waterImageRowRoi, size(data.waterFullFOVRgb, 1));
    waterImageColumns = roi_from_fraction(waterImageColumnRoi, size(data.waterFullFOVRgb, 2));
    
    %% Average the detector's angular CIE XYZ data across X
    airXyz = reshape(mean(data.airReferenceDetectorData, 2), [], 3);
    waterXyz = cellfun(@(detectorImage) reshape(mean(detectorImage, 2), [], 3), ...
        data.detectorData, 'UniformOutput', false);

    names = {'X', 'Y', 'Z'};
    colors = {'r', 	"#00CC00", 'b'};
    markers = {'+', 'o', 's', '^', 'v', 'd', 'x'};
    
    markerSize = 12;
    
    %% CIE XYZ and water/air response figures
    channelFig = figure( 'Position', [10 10 curvesFiguresSizes]);
    ratioFig = figure( 'Position', [10 10 curvesFiguresSizes]);
    cleanup = onCleanup(@() close([channelFig ratioFig]));
    channelTiles = tiledlayout(channelFig, 3, 1);
    ratioTiles = tiledlayout(ratioFig, 3, 1);
    widths = nan(3, numel(data.NdOffsetList));

    movMeanWindow = 25;

    for channel = 1:3
        airChannel = movmean(airXyz(channelRoiPixels, channel), movMeanWindow);
        airRatio = movmean(airXyz(ratioRoiPixels, channel), movMeanWindow);
        airWidth = movmean(airXyz(fwhmRoiPixels, channel), movMeanWindow);
        ax = nexttile(channelTiles);
        plot(ax, channelRoiPixels, airChannel, 'Color', colors{channel}, 'Marker', markers{1}, ...
            'MarkerIndices', 1:30:numel(channelRoiPixels), 'MarkerSize', markerSize, ...
            'MarkerFaceColor', 'auto', 'LineWidth', 1.2, 'DisplayName', 'Air');
        hold(ax, 'on');
        ratioAx = nexttile(ratioTiles);
        hold(ratioAx, 'on');
        for index = 1:numel(data.NdOffsetList)
            waterChannel = movmean(waterXyz{index}(channelRoiPixels, channel), movMeanWindow);
            waterRatio = movmean(waterXyz{index}(ratioRoiPixels, channel), movMeanWindow);
            waterWidth = movmean(waterXyz{index}(fwhmRoiPixels, channel), movMeanWindow);
            label = sprintf("$\\Delta n=%.3f$", data.NdOffsetList(index));
            plot(ax, channelRoiPixels, waterChannel, 'Color', colors{channel}, ...
                'Marker', markers{index + 1}, 'MarkerIndices', 1:50:numel(channelRoiPixels), ...
                'MarkerSize', markerSize, 'MarkerFaceColor', 'auto', ...
                'LineWidth', 1.2, 'DisplayName', label);
            ratio = waterRatio ./ airRatio;
            ratio(airRatio == 0) = NaN;
            widthRatio = waterWidth ./ airWidth;
            usableWidth = isfinite(widthRatio) & airWidth > 0.01 * max(airWidth);
            firstPixel = find(usableWidth, 1, 'first');
            lastPixel = find(usableWidth, 1, 'last');
            if ~isempty(firstPixel) && lastPixel - firstPixel >= 2 && ...
                    all(usableWidth(firstPixel:lastPixel))
                widths(channel,index) = fwhm(widthRatio(firstPixel:lastPixel));
            end
            plot(ratioAx, ratioRoiPixels, ratio, 'Color', colors{channel}, ...
                'Marker', markers{index + 1}, 'MarkerIndices', 1:30:numel(ratioRoiPixels), ...
                'MarkerSize', markerSize, 'MarkerFaceColor', 'auto', ...
                'LineWidth', 1.2, 'DisplayName', label);
        end
        
        for plotAx = [ax ratioAx]
            grid(plotAx, 'on');
            plotAx.TickLabelInterpreter = 'latex';
            plotAx.FontSize = ticksFontSize;
            xlabel(plotAx, 'Detector pixel', 'Interpreter', 'latex', 'FontSize', labelsFontSize);
            title(plotAx, ['CIE ' names{channel}], 'Interpreter', 'latex', 'FontSize', titlesFontSize);
        end

        xlim(ax, channelRoiPixels([1 end]));
        xlim(ratioAx, ratioRoiPixels([1 end]));

        ylabel(ax, 'Response (lm/sr)', 'Interpreter', 'latex', 'FontSize', labelsFontSize);
        ylabel(ratioAx, 'Water/air', 'Interpreter', 'latex', 'FontSize', labelsFontSize);

        legend(ax,  Location='best', Interpreter='latex',FontSize=legendsFontSize);
        legend(ratioAx,  Location='best', Interpreter='latex',FontSize=legendsFontSize);

    end
    title(channelTiles, 'CIE XYZ response', 'Interpreter', 'latex', 'FontSize', titlesFontSize);
    title(ratioTiles, 'Water/air response', 'Interpreter', 'latex', 'FontSize', titlesFontSize);
    channelFile = fullfile(outputDir, 'Smartphone_CIE_XYZ_Channels.png');
    ratioFile = fullfile(outputDir, 'Smartphone_Water_Air_Response.png');
    exportgraphics(channelFig, channelFile, 'Resolution', 300);
    exportgraphics(ratioFig, ratioFile, 'Resolution', 300);

    %% Air and water detector images
    imageFile = fullfile(outputDir, 'Smartphone_Water_Full_FOV_Detector.png');
    airImageFile = fullfile(outputDir, 'Smartphone_Air_Full_FOV_Detector.png');
    imageData = {data.airFullFOVRgb, data.waterFullFOVRgb};
    imageRows = {airImageRows, waterImageRows};
    imageColumns = {airImageColumns, waterImageColumns};
    imageTitles = {'Air', 'Water'};
    imageFiles = {airImageFile, imageFile};
    for index = 1:2
        imageFig = figure('Position', [10 10 detectorImageFigureSize]);
        imageAx = axes(imageFig);
        rows = imageRows{index};
        columns = imageColumns{index};
        image(imageAx, [columns(1) columns(end)], [rows(1) rows(end)], ...
            imageData{index}(rows, columns, :));
        imageAx.YDir = 'normal';
        axis(imageAx, 'equal');
        imageAx.TickLabelInterpreter = 'latex';
        imageAx.FontSize = detectorImageTicksFontSize;
        xlabel(imageAx, 'Column (pixel)', 'Interpreter', 'latex', 'FontSize', detectorImageLabelsFontSize);
        ylabel(imageAx, 'Row (pixel)', 'Interpreter', 'latex', 'FontSize', detectorImageLabelsFontSize);
        title(imageAx, imageTitles{index}, ...
            'Interpreter', 'latex', 'FontSize', detectorImageTitlesFontSize);
        exportgraphics(imageFig, imageFiles{index}, 'Resolution', 300);
        close(imageFig);
    end

    %% FWHM figure from its own pixel ROI
    widthFig = figure('Position', [100 100 800 600]);
    widthAx = axes(widthFig);
    hold(widthAx, 'on');
    for channel = 1:3
        plot(widthAx, data.NdOffsetList, widths(channel,:), 'o-', ...
            'Color', colors{channel}, 'MarkerFaceColor', 'auto', ...
            'LineWidth', 1.5, 'DisplayName', names{channel});
    end
    grid(widthAx, 'on');
    xlim(widthAx, data.NdOffsetList([1 end]));
    widthAx.TickLabelInterpreter = 'latex';
    widthAx.FontSize = 20;
    xlabel(widthAx, '$\Delta n_{\mathrm{H2O}}$', 'Interpreter', 'latex', 'FontSize', labelsFontSize);
    ylabel(widthAx, 'FWHM (pixels)', 'Interpreter', 'latex', 'FontSize', labelsFontSize);
    title(widthAx, 'SPR dip width', 'Interpreter', 'latex', 'FontSize', titlesFontSize);
    legend(widthAx, Location='best', Interpreter='latex',FontSize=legendsFontSize);
    undefinedChannels = names(all(isnan(widths), 2));
    if ~isempty(undefinedChannels)
        text(widthAx, 0.02, 0.06, ...
            ['FWHM undefined: ' strjoin(undefinedChannels, ', ')], ...
            'Units', 'normalized', 'Interpreter', 'latex', 'FontSize', 16);
    end
    widthFile = fullfile(outputDir, 'Smartphone_SPR_FWHM.png');
    exportgraphics(widthFig, widthFile, 'Resolution', 300);
    close(widthFig);
end
