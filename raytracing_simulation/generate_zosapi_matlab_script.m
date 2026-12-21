function scriptFile = generate_zosapi_matlab_script(snapshotFile, scriptFile)
%GENERATE_ZOSAPI_MATLAB_SCRIPT Write an editable NSC builder from a snapshot.
%   The snapshot is produced by parse_zos_to_mat. The resulting script uses
%   ZOS-API directly and does not load the source .zos file.

    source = load(snapshotFile, 'snapshot');
    snapshot = source.snapshot;
    if nargin < 2
        [folder, name] = fileparts(snapshotFile);
        scriptFile = fullfile(folder, ['build_' name '.m']);
    end
    scriptFile = char(scriptFile);
    [~, functionName] = fileparts(scriptFile);
    functionName = matlab.lang.makeValidName(functionName);
    fid = fopen(scriptFile, 'w', 'n', 'UTF-8');
    cleanupFile = onCleanup(@() fclose(fid));

    line(fid, 'function modelPath = %s(modelPath)', functionName);
    line(fid, '%%%s Rebuild the inspected non-sequential system.', upper(functionName));
    [~, sourceName, sourceExtension] = fileparts(snapshot.sourceFile);
    line(fid, '%% Generated from %s%s', sourceName, sourceExtension);
    line(fid, '%% External CAD files, catalogs, coatings, and DLLs must be installed.');
    line(fid, '    if nargin < 1');
    [~, lensName] = fileparts(snapshot.sourceFile);
    line(fid, '        modelPath = fullfile(fileparts(mfilename(''fullpath'')), %s);', ...
        literal([lensName '_generated.zos']));
    line(fid, '    end');
    line(fid, '    zemaxRoot = fullfile(getenv(''USERPROFILE''), ''Documents'', ''Zemax'');');
    line(fid, '    NET.addAssembly(fullfile(zemaxRoot, ''ZOS-API'', ''Libraries'', ''ZOSAPI_NetHelper.dll''));');
    line(fid, '    ZOSAPI_NetHelper.ZOSAPI_Initializer.Initialize();');
    line(fid, '    NET.addAssembly(System.Reflection.AssemblyName(''ZOSAPI_Interfaces''));');
    line(fid, '    NET.addAssembly(System.Reflection.AssemblyName(''ZOSAPI''));');
    line(fid, '    connection = ZOSAPI.ZOSAPI_Connection();');
    line(fid, '    app = connection.CreateNewApplication();');
    line(fid, '    cleanupApp = onCleanup(@() app.CloseApplication());');
    line(fid, '    system = app.CreateNewSystem(ZOSAPI.SystemType.NonSequential);');
    line(fid, '    data = system.SystemData;');

    line(fid, '');
    line(fid, '    %%%% System Explorer');
    groups = {'Units', 'Environment', 'Polarization', ...
        'NonSequentialData', 'Files', 'Advanced', 'TitleNotes', ...
        'Aperture', 'Fields', 'RayAiming', 'NamedFiltersData'};
    for k = 1:numel(groups)
        name = groups{k};
        line(fid, '    %%%% %s', name);
        excluded = {};
        if strcmp(name, 'Fields')
            % This sequential-only limit reports writable in .NET but its
            % setter is inaccessible in a non-sequential system.
            excluded = {'MaxFields'};
        end
        writeProperties(fid, ['data.' name], snapshot.systemData.(name), ...
            excluded);
    end
    line(fid, '    %%%% Material catalogs');
    for k = 1:numel(snapshot.materialCatalogs)
        line(fid, '    data.MaterialCatalogs.AddCatalog(%s);', ...
            literal(snapshot.materialCatalogs{k}));
    end
    line(fid, '    %%%% Wavelengths');
    for k = 1:numel(snapshot.wavelengths)
        if k > 1
            line(fid, '    data.Wavelengths.AddWavelength(0.55, 1);');
        end
        writeProperties(fid, sprintf('data.Wavelengths.GetWavelength(%d)', k), ...
            snapshot.wavelengths{k}, {});
    end

    line(fid, '');
    line(fid, '    %%%% Non-sequential component editor');
    line(fid, '    nce = system.NCE;');
    line(fid, '    for k = 2:%d', numel(snapshot.objects));
    line(fid, '        nce.InsertNewObjectAt(k);');
    line(fid, '    end');
    for k = 1:numel(snapshot.objects)
        object = snapshot.objects{k};
        if propertyValue(object.typeSettings, 'RequiresFile1', false) && ...
                isempty(object.externalFile)
            error('Object %d needs an external file name in its Comment.', k);
        end
        line(fid, '');
        line(fid, '    %%%% Object %d: %s — %s', k, object.type, ...
            strrep(object.comment, '%', '%%'));
        line(fid, '    obj = nce.GetObjectAt(%d);', k);
        line(fid, '    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.%s);', ...
            object.type);
        if ~isempty(object.externalFile)
            line(fid, '    typeSettings.FileName1 = %s;', ...
                literal(object.externalFile));
        end
        line(fid, '    obj.ChangeType(typeSettings);');
        line(fid, '    obj.Comment = %s;', literal(object.comment));
        line(fid, '    obj.Material = %s;', literal(object.material));
        placementNames = fieldnames(object.placement);
        for j = 1:numel(placementNames)
            name = placementNames{j};
            line(fid, '    obj.%s = %s;', name, ...
                literal(object.placement.(name)));
        end

        line(fid, '    %%%% Object parameters (headers copied from the NCE)');
        for j = 1:numel(object.parameters)
            parameter = object.parameters{j};
            column = sprintf('ZOSAPI.Editors.NCE.ObjectColumn.Par%d', ...
                parameter.number);
            comment = strrep(parameter.header, '%', '%%');
            switch parameter.dataType
                case 'Double'
                    line(fid, '    obj.GetObjectCell(%s).DoubleValue = %s; %% %s', ...
                        column, literal(parameter.value), comment);
                case 'Integer'
                    line(fid, '    obj.GetObjectCell(%s).IntegerValue = %s; %% %s', ...
                        column, literal(parameter.value), comment);
                otherwise
                    line(fid, '    obj.GetObjectCell(%s).Value = %s; %% %s', ...
                        column, literal(parameter.text), comment);
            end
        end
        writeSolve(fid, 'obj.MaterialCell', object.materialSolve);
        line(fid, '    %%%% Ray rules');
        writeProperties(fid, 'obj.TypeData', object.typeData, {});
        line(fid, '    %%%% Drawing');
        writeProperties(fid, 'obj.DrawData', object.drawData, {});
        if any(strcmp({object.cadData.name}, 'IsCADAvailable')) && ...
                propertyValue(object.cadData, 'IsCADAvailable', false)
            line(fid, '    %%%% CAD');
            writeProperties(fid, 'obj.CADData', object.cadData, {});
        end
        if any(strcmp({object.volumePhysicsData.name}, ...
                'IsVolumePhysicsAvailable')) && ...
                propertyValue(object.volumePhysicsData, ...
                'IsVolumePhysicsAvailable', false)
            line(fid, '    %%%% Volume physics');
            writeProperties(fid, 'obj.VolumePhysicsData', ...
                object.volumePhysicsData, {});
        end
        if any(strcmp({object.indexData.name}, 'IsIndexAvailable')) && ...
                propertyValue(object.indexData, 'IsIndexAvailable', false)
            line(fid, '    %%%% Index');
            writeProperties(fid, 'obj.IndexData', object.indexData, {});
        end
        if any(strcmp({object.scatterToData.name}, ...
                'IsScatterToAvailable')) && ...
                propertyValue(object.scatterToData, ...
                'IsScatterToAvailable', false)
            line(fid, '    %%%% Scatter-to');
            writeProperties(fid, 'obj.ScatterToData', ...
                object.scatterToData, {});
        end
        if any(strcmp({object.sourcesData.name}, 'IsSourcesAvailable')) && ...
                propertyValue(object.sourcesData, 'IsSourcesAvailable', false)
            line(fid, '    %%%% Source and spectrum');
            writeProperties(fid, 'obj.SourcesData', object.sourcesData, ...
                {'SourceColor'});
            sourceColor = propertyValue(object.sourcesData, ...
                'SourceColor', []);
            if ~isempty(sourceColor)
                entry = object.sourcesData( ...
                    strcmp({object.sourcesData.name}, 'SourceColor'));
                line(fid, '    obj.SourcesData.SourceColor = %s;', literalEntry(entry));
                colorNames = sourceColorFields(char(sourceColor));
                writeProperties(fid, 'obj.SourcesData.SourceColorSettings', ...
                    object.sourceColorSettings, setdiff( ...
                    {object.sourceColorSettings.name}, colorNames));
            end
        end
        if ~isempty(object.diffractionData)
            line(fid, '    %%%% Diffraction');
            writeProperties(fid, 'obj.DiffractionData', ...
                object.diffractionData, {});
            count = propertyValue(object.diffractionData, ...
                'NumberOfParameters', 0);
            for p = 0:min(count, numel(object.diffractionReflect))-1
                line(fid, ...
                    '    obj.DiffractionData.SetReflectParameterValue(%d, %s);', ...
                    p, literal(object.diffractionReflect(p+1)));
                line(fid, ...
                    '    obj.DiffractionData.SetTransmitParameterValue(%d, %s);', ...
                    p, literal(object.diffractionTransmit(p+1)));
            end
        end
        if ~isempty(object.faces)
            line(fid, '    %%%% Optical faces');
            for j = 1:numel(object.faces)
                facePrefix = sprintf('obj.CoatScatterData.GetFaceData(%d)', j-1);
                writeProperties(fid, facePrefix, object.faces{j}, ...
                    {'Object', 'FaceNumber', 'FaceName', 'CurrentScatterModel'});
            end
        end
    end
    if isfield(snapshot, 'rayTraceSettings') && ...
            ~isempty(snapshot.rayTraceSettings)
        line(fid, '');
        line(fid, '    %%%% Ray trace control settings');
        line(fid, '    rayTrace = system.Tools.OpenNSCRayTrace();');
        writeProperties(fid, 'rayTrace', snapshot.rayTraceSettings, {});
        line(fid, '    rayTrace.Close();');
    end
    line(fid, '');
    line(fid, '    system.SaveAs(modelPath);');
    line(fid, 'end');
    fprintf('Generated %s\n', scriptFile);
end

function writeProperties(fid, prefix, entries, excluded)
    for k = 1:numel(entries)
        entry = entries(k);
        if ~entry.writable || ismember(entry.name, excluded)
            continue
        end
        line(fid, '    %s.%s = %s;', prefix, entry.name, literalEntry(entry));
    end
end

function writeSolve(fid, cellPath, solve)
    if isempty(solve.type) || strcmp(solve.type, 'Fixed')
        return
    end
    line(fid, '    solve = %s.CreateSolveType(ZOSAPI.Editors.SolveType.%s);', ...
        cellPath, solve.type);
    writeProperties(fid, 'solve', solve.properties, {});
    line(fid, '    %s.SetSolveData(solve);', cellPath);
end

function names = sourceColorFields(mode)
    switch mode
        case 'CIE1931RGB'
            names = {'R','G','B','SpectrumCount','WavelengthFrom','WavelengthTo'};
        case 'UniformPowerSpectrum'
            names = {'SpectrumCount','WavelengthFrom','WavelengthTo'};
        case 'SpectrumFile'
            names = {'SpectrumFile'};
        otherwise
            names = {};
    end
end

function value = propertyValue(entries, name, default)
    value = default;
    index = find(strcmp({entries.name}, name), 1);
    if ~isempty(index)
        value = entries(index).value;
    end
end

function rendered = literalEntry(entry)
    if strcmp(entry.kind, 'enum')
        rendered = [entry.enumType '.' char(entry.value)];
    else
        rendered = literal(entry.value);
    end
end

function rendered = literal(value)
    if islogical(value)
        if value, rendered = 'true'; else, rendered = 'false'; end
    elseif isnumeric(value)
        rendered = sprintf('%.17g', value);
    else
        rendered = ['''' strrep(char(value), '''', '''''') ''''];
    end
end

function line(fid, format, varargin)
    fprintf(fid, [format '\n'], varargin{:});
end
