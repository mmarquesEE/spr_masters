function outputFile = raytrace_doce(measureSensitivity)
%RAYTRACE_DOCE Trace the Biosense--DOCE sweep with standalone ZOS-API.
% Loads the saved DOCE.zos model.
    %% Sweep option and paths
    if nargin == 0
        measureSensitivity = false;
    end

    modelDir = fileparts(mfilename('fullpath'));
    modelPath = fullfile(modelDir, 'DOCE.zos');
    outputDir = fullfile(modelDir, 'outputs');
    if ~isfolder(outputDir)
        mkdir(outputDir);
    end
    outputFile = fullfile(outputDir, 'results_doce.mat');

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
            error('raytrace_doce:load', 'Could not load %s.', modelPath);
        end
        %% Configure non-sequential ray tracing
        nce = system.NCE;
        source = nce.GetObjectAt(1);
        analytes = {nce.GetObjectAt(9), nce.GetObjectAt(10)};
        detectorNumber = 19;
        rayTrace = system.Tools.OpenNSCRayTrace();
        rayTrace.SplitNSCRays = true;
        rayTrace.ScatterNSCRays = false;
        rayTrace.UsePolarization = true;
        rayTrace.IgnoreErrors = true;
        rayTrace.SaveRays = false;
        rayTrace.SavePaths = false;

        %% Sweep points and saved settings
        NdOffsetList = linspace(0, 0.005, 6);
        sensitivityOffset = 1e-4;
        traceSettings = struct('SplitNSCRays', true, 'ScatterNSCRays', false, ...
            'UsePolarization', true, 'IgnoreErrors', true, ...
            'SaveRays', false, 'SavePaths', false, ...
            'DetectorNumber', detectorNumber, 'DetectorDataType', 1);
        modelSettings = struct('ModelFile', char(modelPath), ...
            'CoatingFile', char(system.SystemData.Files.CoatingFile), ...
            'DOCEPolymerMaterial', char(nce.GetObjectAt(14).Material), ...
            'SourceType', char(source.CurrentTypeSettings.Type), ...
            'SourcePowerW', double(source.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue), ...
            'PolarizerCatalogModel', 'LPVISE050-A', ...
            'WavelengthUm', double(system.SystemData.Wavelengths.GetWavelength(1).Wavelength));

        %% Trace the air reference and analyte sweep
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
                offset = NdOffsetList(offsetNumber) + (variant - 2) * sensitivityOffset;
                for analyteNumber = 1:numel(analytes)
                    materialSolve = analytes{analyteNumber}.MaterialCell.CreateSolveType( ...
                        ZOSAPI.Editors.SolveType.MaterialOffset);
                    materialSolve.NdOffset = offset;
                    analytes{analyteNumber}.MaterialCell.SetSolveData(materialSolve);
                end
                rayTrace.ClearDetectors(0);
                fprintf('Tracing DOCE point %d/%d, offset %.6g\n', ...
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
            end
        end
        %% Save detector arrays and close OpticStudio
        save(outputFile, 'NdOffsetList', 'sensitivityOffset', 'measureSensitivity', ...
            'airReferenceDetectorData', 'detectorData', 'detectorDataMinus', ...
            'detectorDataPlus', 'traceSettings', 'modelSettings', ...
            '-v7.3');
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
    fprintf('DOCE results: %s\n', outputFile);
end
