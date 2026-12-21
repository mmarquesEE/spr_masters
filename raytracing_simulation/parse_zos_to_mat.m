function snapshotFile = parse_zos_to_mat(lensFile, snapshotFile)
%PARSE_ZOS_TO_MAT Capture a non-sequential OpticStudio model through ZOS-API.
%   parse_zos_to_mat("path/to/LENS.zos") writes LENS_snapshot.mat beside it.
%   The .zos is loaded read-only; no ray trace or analysis is run.

    lensFile = char(lensFile);
    if nargin < 2
        [folder, name] = fileparts(lensFile);
        snapshotFile = fullfile(folder, [name '_snapshot.mat']);
    end
    snapshotFile = char(snapshotFile);

    zemaxRoot = fullfile(getenv('USERPROFILE'), 'Documents', 'Zemax');
    NET.addAssembly(fullfile(zemaxRoot, 'ZOS-API', 'Libraries', ...
        'ZOSAPI_NetHelper.dll'));
    ZOSAPI_NetHelper.ZOSAPI_Initializer.Initialize();
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI_Interfaces'));
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI'));
    connection = ZOSAPI.ZOSAPI_Connection();
    app = connection.CreateNewApplication();
    cleanupApp = onCleanup(@() app.CloseApplication());
    system = app.PrimarySystem;
    system.LoadFile(lensFile, false);

    snapshot.schemaVersion = 1;
    snapshot.sourceFile = lensFile;
    snapshot.opticStudioVersion = char(string(app.OpticStudioVersion));
    rayTrace = system.Tools.OpenNSCRayTrace();
    rayTraceNames = {'AutoUpdate', 'NumberOfCores', ...
        'UsePolarization', 'IgnoreErrors', 'SplitNSCRays', ...
        'ScatterNSCRays', 'SaveRays', 'SaveRaysFile', ...
        'SavePaths', 'SavePathsFile', 'ZRDFormat', ...
        'RayMultiplier'};
    rayTraceProperties = scalarProperties(rayTrace);
    snapshot.rayTraceSettings = rayTraceProperties( ...
        ismember({rayTraceProperties.name}, rayTraceNames) & ...
        [rayTraceProperties.writable]);
    rayTraceNamesSaved = {snapshot.rayTraceSettings.name};
    if ~logical(rayTrace.SaveRays)
        snapshot.rayTraceSettings(strcmp(rayTraceNamesSaved, 'SaveRaysFile')) = [];
    end
    rayTraceNamesSaved = {snapshot.rayTraceSettings.name};
    if ~logical(rayTrace.SavePaths)
        snapshot.rayTraceSettings(strcmp(rayTraceNamesSaved, 'SavePathsFile')) = [];
    end
    rayTrace.Close();
    data = system.SystemData;
    snapshot.systemData = struct();
    groupNames = {'Units', 'Environment', 'Polarization', ...
        'NonSequentialData', 'Files', 'Advanced', 'TitleNotes', ...
        'Aperture', 'Fields', 'RayAiming', 'NamedFiltersData'};
    for k = 1:numel(groupNames)
        name = groupNames{k};
        try
            snapshot.systemData.(name) = scalarProperties(data.(name));
        catch
            snapshot.systemData.(name) = emptyProperties();
        end
    end
    try
        catalogs = data.MaterialCatalogs.GetCatalogsInUse();
        snapshot.materialCatalogs = cellstr(string(catalogs));
        snapshot.materialCatalogs = cellfun( ...
            @(name) strrep(name, char(0), ''), snapshot.materialCatalogs, ...
            'UniformOutput', false);
        snapshot.materialCatalogs = snapshot.materialCatalogs( ...
            ~cellfun(@isempty, snapshot.materialCatalogs));
    catch
        snapshot.materialCatalogs = {};
    end
    wavelengths = data.Wavelengths;
    snapshot.wavelengthSettings = scalarProperties(wavelengths);
    snapshot.wavelengths = cell(1, double(wavelengths.NumberOfWavelengths));
    for k = 1:numel(snapshot.wavelengths)
        snapshot.wavelengths{k} = scalarProperties(wavelengths.GetWavelength(k));
    end

    nce = system.NCE;
    snapshot.objects = cell(1, double(nce.NumberOfObjects));
    for k = 1:numel(snapshot.objects)
        row = nce.GetObjectAt(k);
        object = struct();
        object.number = k;
        object.type = char(row.Type.ToString());
        object.typeName = char(string(row.TypeName));
        object.comment = char(string(row.Comment));
        object.material = char(string(row.Material));
        object.placement = struct('RefObject', double(row.RefObject), ...
            'InsideOf', double(row.InsideOf), ...
            'XPosition', double(row.XPosition), ...
            'YPosition', double(row.YPosition), ...
            'ZPosition', double(row.ZPosition), ...
            'TiltAboutX', double(row.TiltAboutX), ...
            'TiltAboutY', double(row.TiltAboutY), ...
            'TiltAboutZ', double(row.TiltAboutZ));
        object.typeData = scalarProperties(row.TypeData);
        object.drawData = scalarProperties(row.DrawData);
        object.objectData = scalarProperties(row.ObjectData);
        object.parameters = readParameters(row);
        object.materialSolve = readSolve(row.MaterialCell);
        try
            typeSettings = row.GetObjectTypeSettings(row.Type);
            object.typeSettings = scalarProperties(typeSettings);
        catch
            object.typeSettings = emptyProperties();
        end
        % GetObjectTypeSettings creates fresh settings. Its FileName1 is a
        % default, not the file currently used by an existing object.
        object.externalFile = '';
        object.externalFileSource = '';
        if hasPropertyValue(object.typeSettings, 'RequiresFile1', true)
            candidate = regexp(object.comment, ...
                '[^;\s]+\.(dll|step|stp|iges|igs|sat|dat)$', ...
                'match', 'once', 'ignorecase');
            if ~isempty(candidate)
                object.externalFile = candidate;
                object.externalFileSource = 'object comment';
            end
        end
        try
            object.sourcesData = scalarProperties(row.SourcesData);
            sourceColor = row.SourcesData.SourceColorSettings;
            object.sourceColorSettings = scalarProperties(sourceColor);
        catch
            object.sourcesData = emptyProperties();
            object.sourceColorSettings = emptyProperties();
        end
        try
            object.volumePhysicsData = scalarProperties(row.VolumePhysicsData);
        catch
            object.volumePhysicsData = emptyProperties();
        end
        try
            object.indexData = scalarProperties(row.IndexData);
        catch
            object.indexData = emptyProperties();
        end
        try
            object.cadData = scalarProperties(row.CADData);
        catch
            object.cadData = emptyProperties();
        end
        try
            object.scatterToData = scalarProperties(row.ScatterToData);
        catch
            object.scatterToData = emptyProperties();
        end
        object.diffractionData = emptyProperties();
        object.diffractionReflect = [];
        object.diffractionTransmit = [];
        try
            diffraction = row.DiffractionData;
            if logical(diffraction.IsDiffractionAvailable)
                object.diffractionData = scalarProperties(diffraction);
                for p = 0:19
                    try
                        object.diffractionReflect(p+1) = ...
                            double(diffraction.GetReflectParameterValue(p));
                        object.diffractionTransmit(p+1) = ...
                            double(diffraction.GetTransmitParameterValue(p));
                    catch
                        break
                    end
                end
            end
        catch
        end
        object.faces = {};
        try
            faces = row.CoatScatterData;
            if logical(faces.IsCoatScatterAvailable)
                object.faces = cell(1, double(faces.NumberOfFaces));
                for faceNumber = 0:numel(object.faces)-1
                    object.faces{faceNumber+1} = ...
                        scalarProperties(faces.GetFaceData(faceNumber));
                end
            end
        catch
        end
        snapshot.objects{k} = object;
    end
    save(snapshotFile, 'snapshot', '-v7');
    fprintf('Saved %d objects to %s\n', numel(snapshot.objects), snapshotFile);
end

function parameters = readParameters(row)
    parameters = {};
    for p = 1:80
        try
            cellObject = row.GetObjectCell( ...
                ZOSAPI.Editors.NCE.ObjectColumn.(sprintf('Par%d', p)));
            if ~logical(cellObject.IsActive)
                continue
            end
            parameter = struct('number', p, ...
                'header', char(string(cellObject.Header)), ...
                'dataType', char(cellObject.DataType.ToString()), ...
                'text', char(string(cellObject.Value)), ...
                'solve', readSolve(cellObject));
            switch parameter.dataType
                case 'Double'
                    parameter.value = double(cellObject.DoubleValue);
                case 'Integer'
                    parameter.value = double(cellObject.IntegerValue);
                otherwise
                    parameter.value = parameter.text;
            end
            parameters{end+1} = parameter; %#ok<AGROW>
        catch
        end
    end
end

function solve = readSolve(cellObject)
    solve = struct('type', '', 'properties', emptyProperties());
    try
        solve.type = char(cellObject.Solve.ToString());
        if ~strcmp(solve.type, 'Fixed')
            solve.properties = scalarProperties(cellObject.GetSolveData());
        end
    catch
    end
end

function entries = emptyProperties()
    entries = struct('name', {}, 'kind', {}, 'value', {}, ...
        'enumType', {}, 'writable', {});
end

function entries = scalarProperties(object)
    entries = emptyProperties();
    names = properties(object);
    for k = 1:numel(names)
        name = names{k};
        try
            value = subsref(object, substruct('.', name));
            propertyInfo = object.GetType().GetProperty(name);
            entry = struct('name', name, 'kind', '', 'value', [], ...
                'enumType', '', 'writable', logical(propertyInfo.CanWrite));
            if isa(value, 'System.Enum')
                entry.kind = 'enum';
                entry.value = char(value.ToString());
                entry.enumType = char(value.GetType().FullName);
            elseif islogical(value) && isscalar(value)
                entry.kind = 'logical';
                entry.value = logical(value);
            elseif isnumeric(value) && isscalar(value)
                entry.kind = 'number';
                entry.value = double(value);
            elseif ischar(value) || isstring(value) || isa(value, 'System.String')
                entry.kind = 'string';
                entry.value = char(string(value));
            else
                continue
            end
            entries(end+1) = entry; %#ok<AGROW>
        catch
        end
    end
end

function found = hasPropertyValue(entries, name, value)
    found = false;
    for k = 1:numel(entries)
        if strcmp(entries(k).name, name) && isequal(entries(k).value, value)
            found = true;
            return
        end
    end
end
