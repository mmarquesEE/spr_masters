function modelPath = build_doce_zos(modelPath)
%BUILD_DOCE_ZOS Rebuild the inspected non-sequential system.
% Generated from DOCE.zos
% External CAD files, catalogs, coatings, and DLLs must be installed.
    if nargin < 1
        modelPath = fullfile(fileparts(mfilename('fullpath')), 'DOCE_generated.zos');
    end
    zemaxRoot = fullfile(getenv('USERPROFILE'), 'Documents', 'Zemax');
    NET.addAssembly(fullfile(zemaxRoot, 'ZOS-API', 'Libraries', 'ZOSAPI_NetHelper.dll'));
    ZOSAPI_NetHelper.ZOSAPI_Initializer.Initialize();
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI_Interfaces'));
    NET.addAssembly(System.Reflection.AssemblyName('ZOSAPI'));
    connection = ZOSAPI.ZOSAPI_Connection();
    app = connection.CreateNewApplication();
    cleanupApp = onCleanup(@() app.CloseApplication());
    system = app.CreateNewSystem(ZOSAPI.SystemType.NonSequential);
    data = system.SystemData;

    %% System Explorer
    %% Units
    data.Units.LensUnits = ZOSAPI.SystemData.ZemaxSystemUnits.Millimeters;
    data.Units.SourceUnitPrefix = ZOSAPI.SystemData.ZemaxUnitPrefix.None;
    data.Units.SourceUnits = ZOSAPI.SystemData.ZemaxSourceUnits.Watts;
    data.Units.AnalysisUnitPrefix = ZOSAPI.SystemData.ZemaxUnitPrefix.None;
    data.Units.AnalysisUnits = ZOSAPI.SystemData.ZemaxAnalysisUnits.WattsPerCMSq;
    data.Units.AfocalModeUnits = ZOSAPI.SystemData.ZemaxAfocalModeUnits.Milliradians;
    data.Units.MTFUnits = ZOSAPI.SystemData.ZemaxMTFUnits.CyclesPerMillimeter;
    %% Environment
    data.Environment.AdjustIndexToEnvironment = false;
    data.Environment.Temperature = 20;
    data.Environment.Pressure = 1;
    %% Polarization
    data.Polarization.ConvertThinFilmPhaseToRayEquivalent = true;
    data.Polarization.Unpolarized = true;
    data.Polarization.Jx = 0;
    data.Polarization.Jy = 1;
    data.Polarization.XPhase = 0;
    data.Polarization.YPhase = 0;
    data.Polarization.Method = ZOSAPI.SystemData.PolarizationMethod.XAxisMethod;
    %% NonSequentialData
    data.NonSequentialData.MaximumIntersectionsPerRay = 100;
    data.NonSequentialData.MaximumSegmentsPerRay = 500;
    data.NonSequentialData.MaximumNestedTouchingObjects = 10;
    data.NonSequentialData.MaximumSourceFileRaysInMemory = 1000000;
    data.NonSequentialData.MinimumRelativeRayIntensity = 0.001;
    data.NonSequentialData.MinimumAbsoluteRayIntensity = 0;
    data.NonSequentialData.GlueDistanceInLensUnits = 9.9999999999999995e-07;
    data.NonSequentialData.MissedRayDrawDistanceInLensUnits = 0;
    data.NonSequentialData.SimpleRaySplitting = true;
    data.NonSequentialData.RetraceSourceRaysUponFileOpen = false;
    %% Files
    data.Files.CoatingFile = 'MYCOATING.DAT';
    data.Files.ScatterProfile = 'SCATTER_PROFILE.DAT';
    data.Files.ABgDataFile = 'ABG_DATA.DAT';
    data.Files.GradiumProfile = 'PROFILE.GRD';
    %% Advanced
    data.Advanced.ReferenceOPD = ZOSAPI.SystemData.ReferenceOPDSetting.ExitPupil;
    data.Advanced.ParaxialRays = ZOSAPI.SystemData.ParaxialRaysSetting.IgnoreCoordinateBreaks;
    data.Advanced.HuygensIntegralMethod = ZOSAPI.SystemData.HuygensIntegralSettings.Auto;
    data.Advanced.FNumMethod = ZOSAPI.SystemData.FNumberComputationType.TracingRays;
    data.Advanced.DontPrintCoordinateBreakData = false;
    data.Advanced.TurnOffThreading = false;
    data.Advanced.OPDModulo2PI = false;
    data.Advanced.IncludeCalculatedDataInSessionFile = true;
    data.Advanced.IncludeToleranceDataInSessionFile = true;
    %% TitleNotes
    data.TitleNotes.Title = '';
    data.TitleNotes.Notes = '';
    data.TitleNotes.Author = '';
    %% Aperture
    data.Aperture.ApertureType = ZOSAPI.SystemData.ZemaxApertureType.EntrancePupilDiameter;
    data.Aperture.ApertureValue = 0;
    data.Aperture.ApodizationType = ZOSAPI.SystemData.ZemaxApodizationType.Uniform;
    data.Aperture.ApodizationFactor = 0;
    data.Aperture.SemiDiameterMargin = 0;
    data.Aperture.SemiDiameterMarginPct = 0;
    data.Aperture.TelecentricObjectSpace = false;
    data.Aperture.AFocalImageSpace = false;
    data.Aperture.IterateSolvesWhenUpdating = false;
    data.Aperture.FastSemiDiameters = true;
    data.Aperture.CheckGRINApertures = false;
    %% Fields
    data.Fields.Normalization = ZOSAPI.SystemData.FieldNormalizationType.Radial;
    %% RayAiming
    data.RayAiming.RayAiming = ZOSAPI.SystemData.RayAimingMethod.Off;
    data.RayAiming.Method = ZOSAPI.SystemData.RayAimingType.Heuristic;
    data.RayAiming.UseRayAimingCache = true;
    data.RayAiming.UseRobustRayAiming = false;
    data.RayAiming.ScalePupilShiftFactorsByField = false;
    data.RayAiming.AutomaticallyCalculatePupilShiftsIsChecked = true;
    data.RayAiming.PupilShiftX = 0;
    data.RayAiming.PupilShiftY = 0;
    data.RayAiming.PupilShiftZ = 0;
    data.RayAiming.PupilCompressX = 0;
    data.RayAiming.PupilCompressY = 0;
    data.RayAiming.UseEnhancedRayAiming = false;
    data.RayAiming.UseAdvancedConvergence = false;
    data.RayAiming.UseFallBackSearchDuringCacheSetup = false;
    data.RayAiming.NumStepsCacheSetup = 10;
    %% NamedFiltersData
    data.NamedFiltersData.NamedFilters = '';
    %% Material catalogs
    data.MaterialCatalogs.AddCatalog('SCHOTT');
    data.MaterialCatalogs.AddCatalog('VIIR_MATERIALS');
    %% Wavelengths
    data.Wavelengths.GetWavelength(1).Wavelength = 0.67000000000000004;
    data.Wavelengths.GetWavelength(1).Weight = 1;

    %% Non-sequential component editor
    nce = system.NCE;
    for k = 2:24
        nce.InsertNewObjectAt(k);
    end

    %% Object 1: SourceDiode — HL6748MG; Gaussian far-field from catalog FWHM
    obj = nce.GetObjectAt(1);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.SourceDiode);
    obj.ChangeType(typeSettings);
    obj.Comment = 'HL6748MG; Gaussian far-field from catalog FWHM';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 1000; % # Layout Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 10000000; % # Analysis Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 0.01; % Power(Watts)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 0; % Wavenumber
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Color #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Astigmatism
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 21.233045000000001; % X-Divergence
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 1; % X-SuperGauss
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 6.7945744000000001; % Y-Divergence
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).DoubleValue = 1; % Y-SuperGauss
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 1; % Number X'
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).IntegerValue = 1; % Number Y'
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par13).DoubleValue = 0; % Delta X
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par14).DoubleValue = 0; % Delta Y
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par15).DoubleValue = 0.001; % X-Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par16).DoubleValue = 0; % X-Sigma
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par17).DoubleValue = 0.01; % X-Width Hx
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par18).DoubleValue = 0.001; % Y-Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par19).DoubleValue = 0; % Y-Sigma
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par20).DoubleValue = 0.01; % Y-Width Hy
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Source and spectrum
    obj.SourcesData.RandomPolarization = false;
    obj.SourcesData.InitialPhaseDeg = 0;
    obj.SourcesData.CoherenceLength = 0;
    obj.SourcesData.Jx = 0;
    obj.SourcesData.Jy = 1;
    obj.SourcesData.XPhase = 0;
    obj.SourcesData.YPhase = 0;
    obj.SourcesData.ReverseRays = false;
    obj.SourcesData.PrePropagation = 0;
    obj.SourcesData.BulkScatter = ZOSAPI.Editors.NCE.SourceBulkScatterMode.Many;
    obj.SourcesData.SamplingMethod = ZOSAPI.Editors.NCE.SourceSamplingMethod.Random;
    obj.SourcesData.ArrayType = ZOSAPI.Editors.NCE.ArrayMode.None;
    obj.SourcesData.ArrayNumberX = 0;
    obj.SourcesData.ArrayNumberY = 0;
    obj.SourcesData.ArraySpacingX = 0;
    obj.SourcesData.ArraySpacingY = 0;
    obj.SourcesData.ArrayNumber = 0;
    obj.SourcesData.ArrayRadius = 0;
    obj.SourcesData.ArrayRings = 0;
    obj.SourcesData.ArraySpacing = 0;
    obj.SourcesData.SourceColor = ZOSAPI.Editors.NCE.SourceColorMode.SystemWavelengths;

    %% Object 2: NullObject — LA1951.V
    obj = nce.GetObjectAt(2);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'LA1951.V';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 30;
    obj.TiltAboutX = 180;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 3: StandardLens — LA1951.1
    obj = nce.GetObjectAt(3);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.StandardLens);
    obj.ChangeType(typeSettings);
    obj.Comment = 'LA1951.1';
    obj.Material = 'N-BK7';
    obj.RefObject = 2;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 13.08; % Radius 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 0; % Conic 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 12.699999999999999; % Clear 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 12.699999999999999; % Edge 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 11.74; % Thickness
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Radius 2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Conic 2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 12.699999999999999; % Clear 2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 12.699999999999999; % Edge 2
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P40;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 32;
    obj.DrawData.NumSegments2 = 16;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 4: NullObject — Biosense reference
    obj = nce.GetObjectAt(4);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Biosense reference';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 5: NullObject — Fold mirror reference
    obj = nce.GetObjectAt(5);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Fold mirror reference';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 55;
    obj.TiltAboutX = 180;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 6: NullObject — Fold mirror local reference
    obj = nce.GetObjectAt(6);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Fold mirror local reference';
    obj.Material = '-';
    obj.RefObject = 5;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 7: RectangularVolume — 45-degree fold mirror
    obj = nce.GetObjectAt(7);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = '45-degree fold mirror';
    obj.Material = '';
    obj.RefObject = 6;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 1;
    obj.ZPosition = -5.1799999999999997;
    obj.TiltAboutX = 45;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 5; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 5; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 5; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 5; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Reflective;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 8: NullObject — Folded optical-axis reference
    obj = nce.GetObjectAt(8);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Folded optical-axis reference';
    obj.Material = '-';
    obj.RefObject = 5;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = -180;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 9: RectangularVolume — analyte
    obj = nce.GetObjectAt(9);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'analyte';
    obj.Material = 'H2O';
    obj.RefObject = 8;
    obj.InsideOf = 0;
    obj.XPosition = -1;
    obj.YPosition = 10.9;
    obj.ZPosition = 11.25;
    obj.TiltAboutX = 90;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 0.59999999999999998; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 0.59999999999999998; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 1; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 10: RectangularVolume — analyte
    obj = nce.GetObjectAt(10);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'analyte';
    obj.Material = 'H2O';
    obj.RefObject = 8;
    obj.InsideOf = 0;
    obj.XPosition = 1;
    obj.YPosition = 10.9;
    obj.ZPosition = 11.25;
    obj.TiltAboutX = 90;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 0.59999999999999998; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 0.59999999999999998; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 1; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 11: NullObject — DOCE reference
    obj = nce.GetObjectAt(11);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'DOCE reference';
    obj.Material = '-';
    obj.RefObject = 8;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 10;
    obj.ZPosition = 11.25;
    obj.TiltAboutX = 90;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 3;
    obj.TypeData.SpectralDataMinWave = 0.45000000000000001;
    obj.TypeData.SpectralDataMaxWave = 0.65000000000000002;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';

    %% Object 12: CylinderVolume — RIGHT EDGE
    obj = nce.GetObjectAt(12);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.CylinderVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'RIGHT EDGE';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -12;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 12.5; % Front R
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 12.5; % Back R
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Always;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 13: CylinderVolume — LEFT EDGE
    obj = nce.GetObjectAt(13);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.CylinderVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'LEFT EDGE';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 18;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 12.5; % Front R
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 12.5; % Back R
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Always;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 14: RectangularVolume — CENTER
    obj = nce.GetObjectAt(14);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'CENTER';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 3;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 12.5; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 15; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 12.5; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 15; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 15: CylinderVolume — HOLE
    obj = nce.GetObjectAt(15);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.CylinderVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'HOLE';
    obj.Material = '';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 21.5;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 3.5; % Front R
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 3.5; % Back R
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Always;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 16: HologramLens — GRATING
    obj = nce.GetObjectAt(16);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.HologramLens);
    obj.ChangeType(typeSettings);
    obj.Comment = 'GRATING';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 9.5; % Radial Height
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 11; % X Half-Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1.2; % Thickness
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Radius 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Conic 1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Radius 2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Conic 2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Holo type
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).DoubleValue = 0; % Diff Order
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).DoubleValue = 0.55000000000000004; % Cons. Wave
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par13).DoubleValue = 0; % X1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par14).DoubleValue = 0; % Y1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par15).DoubleValue = -1000; % Z1
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par16).DoubleValue = 0; % X2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par17).DoubleValue = 0; % Y2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par18).DoubleValue = 1000; % Z2
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par19).IntegerValue = 0; % Volume Hologram?
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 32;
    obj.DrawData.NumSegments2 = 16;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Diffraction
    obj.DiffractionData.Split = ZOSAPI.Editors.NCE.DiffractionSplitType.SplitByDLL;
    obj.DiffractionData.DLL = 'viir_grating.dll';
    obj.DiffractionData.StartOrder = 1;
    obj.DiffractionData.StopOrder = 1;
    obj.DiffractionData.SetReflectParameterValue(0, 0.67000000000000004);
    obj.DiffractionData.SetTransmitParameterValue(0, 0.67000000000000004);
    obj.DiffractionData.SetReflectParameterValue(1, 1.2);
    obj.DiffractionData.SetTransmitParameterValue(1, 1.2);
    obj.DiffractionData.SetReflectParameterValue(2, 4);
    obj.DiffractionData.SetTransmitParameterValue(2, 4);
    obj.DiffractionData.SetReflectParameterValue(3, 9.5);
    obj.DiffractionData.SetTransmitParameterValue(3, 9.5);
    obj.DiffractionData.SetReflectParameterValue(4, 0);
    obj.DiffractionData.SetTransmitParameterValue(4, 0);
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'AU_150NM';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 17: RectangularVolume — SENSING AREA
    obj = nce.GetObjectAt(17);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'SENSING AREA';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 9;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 11; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 3.5; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 11; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 3.5; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'AU_50NM';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 18: BooleanNative — E+A+B+C-D
    obj = nce.GetObjectAt(18);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.BooleanNative);
    obj.ChangeType(typeSettings);
    obj.Comment = 'E+A+B+C-D';
    obj.Material = 'COC';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 0; % Spline
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 12; % Object A
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).IntegerValue = 13; % Object B
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).IntegerValue = 14; % Object C
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).IntegerValue = 15; % Object D
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).IntegerValue = 17; % Object E
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 0; % Object F
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % Object G
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).IntegerValue = 0; % Object H
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par13).IntegerValue = 0; % Object I
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par14).IntegerValue = 0; % Object J
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Always;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P30;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% CAD
    obj.CADData.ChordTolerance = 0;
    obj.CADData.SurfaceTolerance = 0;
    obj.CADData.FaceAngle = 10;
    obj.CADData.FaceMode = 2;
    obj.CADData.MergeSurfaces = true;
    obj.CADData.CurrentConfiguration = 0;
    obj.CADData.MaxEdgeLength = 0;
    obj.CADData.TraceMode = ZOSAPI.Editors.NCE.RayTraceModes.Standard;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'AU_50NM';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(3).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(3).Coating = 'None';
    obj.CoatScatterData.GetFaceData(3).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(3).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(4).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(4).Coating = 'None';
    obj.CoatScatterData.GetFaceData(4).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(4).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(5).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(5).Coating = 'None';
    obj.CoatScatterData.GetFaceData(5).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(5).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(6).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(6).Coating = 'None';
    obj.CoatScatterData.GetFaceData(6).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(6).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(7).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(7).Coating = 'None';
    obj.CoatScatterData.GetFaceData(7).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(7).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(8).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(8).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(8).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(8).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(9).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(9).Coating = 'None';
    obj.CoatScatterData.GetFaceData(9).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(9).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(10).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(10).Coating = 'None';
    obj.CoatScatterData.GetFaceData(10).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(10).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(11).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(11).Coating = 'None';
    obj.CoatScatterData.GetFaceData(11).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(11).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(12).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(12).Coating = 'None';
    obj.CoatScatterData.GetFaceData(12).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(12).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(13).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(13).Coating = 'AU_50NM';
    obj.CoatScatterData.GetFaceData(13).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(13).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(14).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(14).Coating = 'AR';
    obj.CoatScatterData.GetFaceData(14).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(14).NumberOfRays = 1;

    %% Object 19: DetectorRectangle — Biosense CMOS detector
    obj = nce.GetObjectAt(19);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.DetectorRectangle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Biosense CMOS detector';
    obj.Material = '';
    obj.RefObject = 18;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 6.5;
    obj.ZPosition = 14;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 90;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 2.355; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 3.145; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue = 304; % # X Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 405; % # Y Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Data Type
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).IntegerValue = 0; % Color
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).IntegerValue = 0; % Smoothing
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).IntegerValue = 0; % Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Plot Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 0; % Front Only
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % PSF Wave #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).DoubleValue = -90; % X Angle Min
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par13).DoubleValue = 90; % X Angle Max
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par14).DoubleValue = -90; % Y Angle Min
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par15).DoubleValue = 90; % Y Angle Max
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par16).IntegerValue = 0; % Polarization
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par17).IntegerValue = 0; % Mirroring
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = true;
    obj.TypeData.NormalizeCoherentPower = true;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Object 20: CylinderVolume — LPVISE050-A; equivalent N-BK7 window volume
    obj = nce.GetObjectAt(20);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.CylinderVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'LPVISE050-A; equivalent N-BK7 window volume';
    obj.Material = 'N-BK7';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 15.5;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 6.3499999999999996; % Front R
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 2.3999999999999999; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 6.3499999999999996; % Back R
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P30;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Volume physics
    obj.VolumePhysicsData.Model = ZOSAPI.Editors.NCE.VolumePhysicsModelType.None;
    obj.VolumePhysicsData.WavelengthShift = '';
    %% Index
    obj.IndexData.IndexType = ZOSAPI.Editors.NCE.NCEIndexType.Isotropic;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'None';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 21: JonesMatrix — LPVISE050-A; ideal Y-axis Jones selection
    obj = nce.GetObjectAt(21);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.JonesMatrix);
    obj.ChangeType(typeSettings);
    obj.Comment = 'LPVISE050-A; ideal Y-axis Jones selection';
    obj.Material = '';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 17.07;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 6.3499999999999996; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 6.3499999999999996; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 0; % A real
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 0; % A imag
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 0; % B real
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % B imag
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % C real
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % C imag
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 1; % D real
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).DoubleValue = 0; % D imag
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = true;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Object 22: Annulus — Circular stop
    obj = nce.GetObjectAt(22);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.Annulus);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Circular stop';
    obj.Material = '';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 35;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 12.5; % Maximum X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 12.5; % Maximum Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 2.5; % Minimum X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 2.5; % Minimum Y Half Width
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Object 23: Annulus — Circular stop
    obj = nce.GetObjectAt(23);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.Annulus);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Circular stop';
    obj.Material = '';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 15;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 12.5; % Maximum X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 12.5; % Maximum Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 5; % Minimum X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 5; % Minimum Y Half Width
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 64;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Object 24: Rectangle — Dummy Gold Coating Surface for visualization
    obj = nce.GetObjectAt(24);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.Rectangle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Dummy Gold Coating Surface for visualization';
    obj.Material = '';
    obj.RefObject = 11;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = -0.001;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 11; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 11; % Y Half Width
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = '';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Always;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = false;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = false;
    obj.TypeData.NormalizeCoherentPower = false;
    obj.TypeData.RecordSpectralData = false;
    obj.TypeData.RecordPixelSpectralData = false;
    obj.TypeData.NumberOfSpectralData = 0;
    obj.TypeData.SpectralDataMinWave = 0;
    obj.TypeData.SpectralDataMaxWave = 0;
    %% Drawing
    obj.DrawData.DoNotDrawObject = false;
    obj.DrawData.DrawLocalAxis = false;
    obj.DrawData.ExportAsTriangles = false;
    obj.DrawData.IncreaseResolutionOnShadedModelLayouts = false;
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P100;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color24;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Medium;
    obj.DrawData.NumSegments1 = 0;
    obj.DrawData.NumSegments2 = 0;
    %% Scatter-to
    obj.ScatterToData.ScatterToMethod = ZOSAPI.Editors.NCE.ScatterToType.ScatterToList;
    obj.ScatterToData.ScatterToList = '';
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Ray trace control settings
    rayTrace = system.Tools.OpenNSCRayTrace();
    rayTrace.RayMultiplier = 1;
    rayTrace.AutoUpdate = false;
    rayTrace.NumberOfCores = 32;
    rayTrace.UsePolarization = false;
    rayTrace.IgnoreErrors = false;
    rayTrace.SplitNSCRays = false;
    rayTrace.ScatterNSCRays = false;
    rayTrace.SaveRays = false;
    rayTrace.SavePaths = false;
    rayTrace.ZRDFormat = ZOSAPI.Tools.RayTrace.ZRDFormatType.CompressedFullData;
    rayTrace.Close();

    system.SaveAs(modelPath);
end
