function outputFile = raytrace_pgbio(measureSensitivity)
%RAYTRACE_PGBIO Run the recorded PGBIO index sweep with standalone ZOS-API.
% Loads the canonical PGBIO.zos and saves detector irradiance arrays and
% all inputs needed by generate_figures.
    %% Sweep option and paths
    if nargin == 0
        measureSensitivity = false;
    end

    modelDir = fileparts(mfilename('fullpath'));
    modelPath = fullfile(modelDir, 'PGBIO.zos');
    outputDir = fullfile(modelDir, 'outputs');
    if ~isfolder(outputDir)
        mkdir(outputDir);
    end
    outputFile = fullfile(outputDir, 'results_pgbio.mat');

    %% Open the optical model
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
        if ~logical(system.LoadFile(modelPath, false))
            error('raytrace_pgbio:load', 'Could not load %s.', modelPath);
        end
        prism = system.NCE.GetObjectAt(14);
        source = system.NCE.GetObjectAt(1);
        polarizerWindow = system.NCE.GetObjectAt(4);
        coatingFile = char(system.SystemData.Files.CoatingFile);
        prismMaterial = char(prism.Material);
        prismCoating = char(prism.CoatScatterData.GetFaceData(0).Coating);

        %% Configure non-sequential ray tracing
        nce = system.NCE;
        analyte1 = nce.GetObjectAt(12);
        analyte2 = nce.GetObjectAt(13);
        detectorNumber = 15;
        rayTrace = system.Tools.OpenNSCRayTrace();
        rayTrace.SplitNSCRays = false;
        rayTrace.ScatterNSCRays = false;
        rayTrace.UsePolarization = true;
        rayTrace.IgnoreErrors = true;
        rayTrace.SaveRays = false;
        rayTrace.SavePaths = false; % Do not create a PAF path-analysis file.

        %% Sweep points and saved settings
        % Six central sweep points; optional +/- sensitivityOffset traces.
        NdOffsetList = linspace(0, 0.005, 6);
        sensitivityOffset = 1e-4;
        traceSettings = struct('SplitNSCRays', false, 'ScatterNSCRays', false, ...
            'UsePolarization', true, 'IgnoreErrors', true, ...
            'SaveRays', false, 'SavePaths', false, ...
            'DetectorNumber', detectorNumber, 'DetectorDataType', 1);
        modelSettings = struct('ModelFile', char(modelPath), 'CoatingFile', coatingFile, ...
            'PrismMaterial', prismMaterial, 'SensingCoating', prismCoating, ...
            'SourceType', char(source.CurrentTypeSettings.Type), ...
            'SourcePowerW', double(source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue), ...
            'SourceAlphaXDeg', double(source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue), ...
            'SourceAlphaYDeg', double(source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue), ...
            'PolarizerModel', 'Ideal Jones Y-axis', ...
            'PolarizerCatalogModel', 'LPVISE050-A', ...
            'PolarizerWindowMaterial', char(polarizerWindow.Material), ...
            'PolarizerDiameterMm', 12.7, 'PolarizerOverallThicknessMm', 2.4, ...
            'ApertureInnerDiameterMm', 7.5, 'ApertureOuterDiameterMm', 25, ...
            'WavelengthUm', double(system.SystemData.Wavelengths.GetWavelength(1).Wavelength));

        %% Trace the air reference and analyte sweep
        analytes = {analyte1, analyte2};
        detectorSize = double(nce.GetDetectorSize(detectorNumber));
        [~, rows, columns] = nce.GetDetectorDimensions(detectorNumber);
        for analyteNumber = 1:numel(analytes)
            analytes{analyteNumber}.Material = '';
        end
        rayTrace.ClearDetectors(0);
        rayTrace.RunAndWaitForCompletion();
        raw = NET.createArray('System.Double', detectorSize);
        nce.GetAllDetectorData(detectorNumber, 1, detectorSize, raw);
        airReferenceDetectorData = flipud(rot90(reshape(raw.double, double(columns), double(rows))));
        for analyteNumber = 1:numel(analytes)
            analytes{analyteNumber}.Material = 'H2O';
        end

        detectorData = cell(size(NdOffsetList));
        detectorDataMinus = cell(size(NdOffsetList));
        detectorDataPlus = cell(size(NdOffsetList));
        for offsetNumber = 1:numel(NdOffsetList)
            variants = 2;
            if measureSensitivity
                variants = 1:3;
            end
            for variant = variants
                tic;
                offset = NdOffsetList(offsetNumber) + (variant - 2) * sensitivityOffset;
                for analyteNumber = 1:numel(analytes)
                    materialSolve = analytes{analyteNumber}.MaterialCell.CreateSolveType( ...
                        ZOSAPI.Editors.SolveType.MaterialOffset);
                    materialSolve.NdOffset = offset;
                    analytes{analyteNumber}.MaterialCell.SetSolveData(materialSolve);
                end
                rayTrace.ClearDetectors(0);
                fprintf('Tracing PGBIO point %d/%d, offset %.6g\n', ...
                    offsetNumber, numel(NdOffsetList), offset);
                rayTrace.RunAndWaitForCompletion();
                raw = NET.createArray('System.Double', detectorSize);
                nce.GetAllDetectorData(detectorNumber, 1, detectorSize, raw);
                image = flipud(rot90(reshape(raw.double, double(columns), double(rows))));
                if variant == 1
                    detectorDataMinus{offsetNumber} = image;
                elseif variant == 2
                    detectorData{offsetNumber} = image;
                else
                    detectorDataPlus{offsetNumber} = image;
                end
                toc;
            end
        end

        %% Save detector arrays and close OpticStudio
        save(outputFile, 'NdOffsetList', 'sensitivityOffset', 'measureSensitivity', ...
            'airReferenceDetectorData', 'detectorData', 'detectorDataMinus', 'detectorDataPlus', ...
            'traceSettings', 'modelSettings', '-v7.3');
        rayTrace.Close();
        app.CloseApplication();
    %% Close OpticStudio if the trace fails
    catch exception
        if ~isempty(rayTrace)
            try
                rayTrace.Close();
            catch
            end
        end
        try
            app.CloseApplication();
        catch
        end
        rethrow(exception);
    end
    fprintf('PGBIO results: %s\n', outputFile);
end
