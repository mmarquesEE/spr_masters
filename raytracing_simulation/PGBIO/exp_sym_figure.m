function outputFile = exp_sym_figure()
%EXP_SYM_FIGURE Compare simulated and experimental PGBIO water images.
    %% Load the zero-offset detector image and experimental capture
    modelDir = fileparts(mfilename('fullpath'));
    data = load(fullfile(modelDir, 'outputs', 'results_pgbio.mat'), 'detectorData');
    simulated = data.detectorData{1};
    experimental = imread(fullfile(modelDir, 'experimental', 'PGBIO_H2O.jpg'));

    %%

    detectorRows = size(data.detectorData{1}, 1);
    detectorColumns = size(data.detectorData{1}, 2);
    imageRows = roi_from_fraction([0.2203 0.7772], detectorRows);
    imageColumns = roi_from_fraction([0.3267 0.8218], detectorColumns);

    %% Display the two images at their native pixel aspect ratios
    fig = figure('Color', 'w', 'Position', [100 100 1300 850]);
    tiles = tiledlayout(fig, 1, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    axSim = nexttile(tiles);
    imshow(simulated(imageRows, imageColumns), [], 'Parent', axSim);
    styleImageAxes(axSim, 'Simulation');
    axExp = nexttile(tiles);
    imshow(experimental( ...
        floor(0.15*size(experimental,1)):floor(0.95*size(experimental,1)), ...
        floor(0.1*size(experimental,2)):floor(0.9*size(experimental,2))...
        ), 'Parent', axExp);
    styleImageAxes(axExp, 'Experiment');
    title(tiles, 'PGBIO: pure water', 'Interpreter', 'latex', 'FontSize', 28);

    %% Export
    outputFile = fullfile(modelDir, 'outputs', 'Experimental_vs_Simulation_PGBIO_H2O.png');
    exportgraphics(fig, outputFile, 'Resolution', 300);
end

function styleImageAxes(ax, caption)
    axis(ax, 'image');
    axis(ax, 'on');
    ax.TickLabelInterpreter = 'latex';
    ax.FontSize = 20;
    xlabel(ax, 'Column (pixel)', 'Interpreter', 'latex', 'FontSize', 28);
    if caption == "Simulation"
        ylabel(ax, 'Row (pixel)', 'Interpreter', 'latex', 'FontSize', 28);
    end
    title(ax, caption, 'Interpreter', 'latex', 'FontSize', 30);
end
