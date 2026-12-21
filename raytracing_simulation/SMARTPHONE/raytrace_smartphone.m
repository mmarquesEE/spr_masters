function outputFile = raytrace_smartphone()
%RAYTRACE_SMARTPHONE Trace air and six water-index cases with standalone ZOS-API.
    %% Paths and OpticStudio connection
    modelDir = fileparts(mfilename('fullpath'));
    outputDir = fullfile(modelDir, 'outputs');
    if ~isfolder(outputDir), mkdir(outputDir); end
    outputFile = fullfile(outputDir, 'results_smartphone.mat');
    imageAnalysisRays = 30e6;
    sweepAnalysisRays = 10e6;
    zemaxDir = fullfile(getenv('USERPROFILE'), 'Documents', 'Zemax');
    NET.addAssembly(fullfile(zemaxDir, 'ZOS-API', 'Libraries', 'ZOSAPI_NetHelper.dll'));
    ZOSAPI_NetHelper.ZOSAPI_Initializer.Initialize();
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI_Interfaces'));
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI'));
    connection = ZOSAPI.ZOSAPI_Connection();
    app = connection.CreateNewApplication();
    rayTrace = [];
    try
        system = app.PrimarySystem;
        system.LoadFile(fullfile(modelDir, 'LENS.zos'), false);
        nce = system.NCE;

        %% Optical model objects and detector resolution

        detectorNumber = 1;
        detector = nce.GetObjectAt(detectorNumber);
        analyte = nce.GetObjectAt(11);
        imageSource = nce.GetObjectAt(2);
        sweepSources = arrayfun(@(number) nce.GetObjectAt(number), 3:5, 'UniformOutput', false);

        % The saved lens uses 1 x 1400 pixels; use 100 x 100 for the images.
        nx = double(detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue)
        ny = double(detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue)
        
        %% Sweep points and non-sequential ray-trace settings
        NdOffsetList = linspace(0, 0.005, 6);
        
        rayTrace = system.Tools.OpenNSCRayTrace();
        rayTrace.NumberOfCores = 32;
        rayTrace.UsePolarization = true;
        rayTrace.IgnoreErrors = true;
        rayTrace.SplitNSCRays = true;
        rayTrace.ScatterNSCRays = false;
        rayTrace.SaveRays = false;
        rayTrace.SavePaths = false;
        rayTrace.Filter = 'H17';
        rayTrace.SetRandomSeed(42);

        %% Full-FOV images from the virtual-rectangle DLL source
        imageSource.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = imageAnalysisRays;
        for sourceIndex = 1:numel(sweepSources)
            sweepSources{sourceIndex}.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 0;
        end

        tic
        analyte.Material = '';
        rayTrace.ClearDetectors(0);
        rayTrace.RunAndWaitForCompletion();
        airFullFOVDetectorData = readColorDetector(nce, detectorNumber, nx, ny);
        airFullFOVRgb = readViewerRgb(system, detectorNumber, nx, ny);
        toc

        tic
        analyte.Material = 'H2O';
        rayTrace.ClearDetectors(0);
        rayTrace.RunAndWaitForCompletion();
        waterFullFOVDetectorData = readColorDetector(nce, detectorNumber, nx, ny);
        waterFullFOVRgb = readViewerRgb(system, detectorNumber, nx, ny);
        toc

        %% Sweep detector resolution
        % Use one angular X pixel
        detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue = 1;
        detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 1400;
        imageSource.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 0;
        for sourceIndex = 1:numel(sweepSources)
            source = sweepSources{sourceIndex};
            source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = sweepAnalysisRays;
            % Native Source Two Angle parameters: X and Y half angles.
            source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0;
            source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 30;
        end

        nx = double(detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue);
        ny = double(detector.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue);

        %% Air reference and six water-index traces
        tic
        analyte.Material = '';
        rayTrace.ClearDetectors(0);
        rayTrace.RunAndWaitForCompletion();
        airReferenceDetectorData = readColorDetector(nce, detectorNumber, nx, ny);
        toc

        analyte.Material = 'H2O';

        detectorData = cell(size(NdOffsetList));
        for index = 1:numel(NdOffsetList)
            tic
            solve = analyte.MaterialCell.CreateSolveType(ZOSAPI.Editors.SolveType.MaterialOffset);
            solve.NdOffset = NdOffsetList(index);
            solve.VdOffset = 0;
            analyte.MaterialCell.SetSolveData(solve);
            rayTrace.ClearDetectors(0);
            fprintf('Tracing smartphone offset %.4f (%d/%d)\n', NdOffsetList(index), index, numel(NdOffsetList));
            rayTrace.RunAndWaitForCompletion();
            detectorData{index} = readColorDetector(nce, detectorNumber, nx, ny);
            toc
        end
        %% Save detector data and close OpticStudio
        traceSettings = struct('SplitNSCRays', true, 'ScatterNSCRays', false, ...
            'UsePolarization', true, 'IgnoreErrors', true, 'SaveRays', false, ...
            'SavePaths', false, 'DetectorNumber', detectorNumber, ...
            'DetectorDataTypes', [9 10 11], 'AngularData', true, ...
            'ImageSource', 1, 'SweepSources', 2:4, ...
            'ImageAnalysisRays', imageAnalysisRays, ...
            'SweepAnalysisRaysPerSource', sweepAnalysisRays);
        save(outputFile, 'NdOffsetList', 'airFullFOVDetectorData', ...
            'waterFullFOVDetectorData', 'airFullFOVRgb', 'waterFullFOVRgb', ...
            'airReferenceDetectorData', 'detectorData', ...
            'nx', 'ny', 'traceSettings', '-v7.3');
        rayTrace.Close();
        app.CloseApplication();
    %% Close OpticStudio if the trace fails
    catch exception
        if ~isempty(rayTrace), rayTrace.Close(); end
        app.CloseApplication();
        rethrow(exception);
    end
end

%% Read the Detector Viewer's angular true-color image
function rgb = readViewerRgb(system, detectorNumber, nx, ny)
    viewer = system.Analyses.New_Analysis(ZOSAPI.Analysis.AnalysisIDM.DetectorViewer);
    settings = viewer.GetSettings();
    settings.Detector.SetDetectorNumber(detectorNumber);
    settings.ShowAs = ZOSAPI.Analysis.DetectorViewerShowAsTypes.TrueColor;
    settings.DataType = ZOSAPI.Analysis.DetectorViewerShowDataTypes.AngleSpace;
    settings.Smoothing = 0;
    viewer.ApplyAndWaitForCompletion();

    grid = viewer.GetResults().DataGridsRgb.Get(0);
    pixelCount = nx * ny;
    red = NET.createArray('System.Single', pixelCount);
    green = NET.createArray('System.Single', pixelCount);
    blue = NET.createArray('System.Single', pixelCount);
    grid.FillValues(pixelCount, red, green, blue);
    rgb = zeros(ny, nx, 3);
    rgb(:,:,1) = flipud(rot90(reshape(double(red) / 255, nx, ny)));
    rgb(:,:,2) = flipud(rot90(reshape(double(green) / 255, nx, ny)));
    rgb(:,:,3) = flipud(rot90(reshape(double(blue) / 255, nx, ny)));
    viewer.Close();
end

%% Read angular CIE XYZ arrays for quantitative analysis
function image = readColorDetector(nce, detectorNumber, nx, ny)
    image = zeros(ny, nx, 3);
    for channel = 1:3
        raw = nce.GetAllColorDetectorDataSafe(detectorNumber, true, channel + 8);
        image(:,:,channel) = flipud(rot90(reshape(raw.double, nx, [])));
    end
end
