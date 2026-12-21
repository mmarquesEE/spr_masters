function modelPath = build_smartphone_zos(modelPath)
%BUILD_SMARTPHONE_ZOS Rebuild the inspected non-sequential system.
% Generated from LENS.zos
% External CAD files, catalogs, coatings, and DLLs must be installed.
    if nargin < 1
        modelPath = fullfile(fileparts(mfilename('fullpath')), 'LENS_generated.zos');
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
    data.Units.AnalysisUnits = ZOSAPI.SystemData.ZemaxAnalysisUnits.WattsPerMMSq;
    data.Units.AfocalModeUnits = ZOSAPI.SystemData.ZemaxAfocalModeUnits.Milliradians;
    data.Units.MTFUnits = ZOSAPI.SystemData.ZemaxMTFUnits.CyclesPerMillimeter;
    %% Environment
    data.Environment.AdjustIndexToEnvironment = true;
    data.Environment.Temperature = 24;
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
    data.NonSequentialData.MaximumSegmentsPerRay = 1000;
    data.NonSequentialData.MaximumNestedTouchingObjects = 10;
    data.NonSequentialData.MaximumSourceFileRaysInMemory = 1000000;
    data.NonSequentialData.MinimumRelativeRayIntensity = 0.001;
    data.NonSequentialData.MinimumAbsoluteRayIntensity = 0;
    data.NonSequentialData.GlueDistanceInLensUnits = 9.9999999999999995e-07;
    data.NonSequentialData.MissedRayDrawDistanceInLensUnits = 0;
    data.NonSequentialData.SimpleRaySplitting = true;
    data.NonSequentialData.RetraceSourceRaysUponFileOpen = false;
    %% Files
    data.Files.CoatingFile = 'VIIR_COATINGS.DAT';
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
    data.Wavelengths.GetWavelength(1).Wavelength = 0.63;
    data.Wavelengths.GetWavelength(1).Weight = 1;

    %% Non-sequential component editor
    nce = system.NCE;
    for k = 2:15
        nce.InsertNewObjectAt(k);
    end

    %% Object 1: DetectorColor — Pupil detector
    obj = nce.GetObjectAt(1);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.DetectorColor);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Pupil detector';
    obj.Material = 'ABSORB';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -1;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 180;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 1.5; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 1.5; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue = 256; % # X Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 256; % # Y Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 1; % Data Type
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).IntegerValue = 4; % Color
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).IntegerValue = 0; % Smoothing
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).IntegerValue = 0; % Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Plot Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Front Only
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % 
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).DoubleValue = -25; % X Angle Min
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par13).DoubleValue = 25; % X Angle Max
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par14).DoubleValue = -25; % Y Angle Min
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par15).DoubleValue = 25; % Y Angle Max
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par16).IntegerValue = 6; % Polarization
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
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
    obj.TypeData.FastRayTrace = true;
    obj.TypeData.UseFastApproximateRayTrace = false;
    obj.TypeData.ObjectIsADetector = false;
    obj.TypeData.DetectorShowAs = ZOSAPI.Editors.NCE.DetectorShowAsType.FalseColorIrradiance;
    obj.TypeData.UsePixelInterpolation = true;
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
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P50;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Default;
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

    %% Object 2: SourceDLL — viir_cam_pupil.dll
    obj = nce.GetObjectAt(2);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.SourceDLL);
    typeSettings.FileName1 = 'viir_cam_pupil.dll';
    obj.ChangeType(typeSettings);
    obj.Comment = 'viir_cam_pupil.dll';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -1;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 5000; % # Layout Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 15000000; % # Analysis Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Power(Watts)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 0; % Wavenumber
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Color #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Rectangular Pupil?
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 3; % Pupil Diameter
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Offset X
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = -1; % Offset Y
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).DoubleValue = 3; % Distance to Illum. Area
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).DoubleValue = 2; % Illum. Area. X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).DoubleValue = 3; % Illum. Area. Y Half Width
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Color12;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.SourcesData.RandomPolarization = true;
    obj.SourcesData.InitialPhaseDeg = 0;
    obj.SourcesData.CoherenceLength = 0;
    obj.SourcesData.Jx = 0;
    obj.SourcesData.Jy = 0;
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
    obj.SourcesData.SourceColor = ZOSAPI.Editors.NCE.SourceColorMode.CIE1931RGB;
    obj.SourcesData.SourceColorSettings.SpectrumCount = 200;
    obj.SourcesData.SourceColorSettings.WavelengthFrom = 0.40000000000000002;
    obj.SourcesData.SourceColorSettings.WavelengthTo = 0.80000000000000004;
    obj.SourcesData.SourceColorSettings.R = 2;
    obj.SourcesData.SourceColorSettings.G = 0.20000000000000001;
    obj.SourcesData.SourceColorSettings.B = 0.10000000000000001;

    %% Object 3: SourceTwoAngle — Red
    obj = nce.GetObjectAt(3);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.SourceTwoAngle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Red';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -1;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 0; % # Layout Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 5000000; % # Analysis Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Power(Watts)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 0; % Wavenumber
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Color #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 1.5; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 1.5; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 30; % X Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 30; % Y Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Spatial Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % Angular Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).IntegerValue = 1; % Uniform Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Color3;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.SourcesData.SamplingMethod = ZOSAPI.Editors.NCE.SourceSamplingMethod.Sobol;
    obj.SourcesData.ArrayType = ZOSAPI.Editors.NCE.ArrayMode.None;
    obj.SourcesData.ArrayNumberX = 0;
    obj.SourcesData.ArrayNumberY = 0;
    obj.SourcesData.ArraySpacingX = 0;
    obj.SourcesData.ArraySpacingY = 0;
    obj.SourcesData.ArrayNumber = 0;
    obj.SourcesData.ArrayRadius = 0;
    obj.SourcesData.ArrayRings = 0;
    obj.SourcesData.ArraySpacing = 0;
    obj.SourcesData.SourceColor = ZOSAPI.Editors.NCE.SourceColorMode.CIE1931RGB;
    obj.SourcesData.SourceColorSettings.SpectrumCount = 200;
    obj.SourcesData.SourceColorSettings.WavelengthFrom = 0.40000000000000002;
    obj.SourcesData.SourceColorSettings.WavelengthTo = 0.69999999999999996;
    obj.SourcesData.SourceColorSettings.R = 1;
    obj.SourcesData.SourceColorSettings.G = 0;
    obj.SourcesData.SourceColorSettings.B = 0;

    %% Object 4: SourceTwoAngle — Green
    obj = nce.GetObjectAt(4);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.SourceTwoAngle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Green';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -1;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 0; % # Layout Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 5000000; % # Analysis Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Power(Watts)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 0; % Wavenumber
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Color #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 1.5; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 1.5; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 30; % X Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 30; % Y Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Spatial Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % Angular Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).IntegerValue = 1; % Uniform Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Color2;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.SourcesData.SamplingMethod = ZOSAPI.Editors.NCE.SourceSamplingMethod.Sobol;
    obj.SourcesData.ArrayType = ZOSAPI.Editors.NCE.ArrayMode.None;
    obj.SourcesData.ArrayNumberX = 0;
    obj.SourcesData.ArrayNumberY = 0;
    obj.SourcesData.ArraySpacingX = 0;
    obj.SourcesData.ArraySpacingY = 0;
    obj.SourcesData.ArrayNumber = 0;
    obj.SourcesData.ArrayRadius = 0;
    obj.SourcesData.ArrayRings = 0;
    obj.SourcesData.ArraySpacing = 0;
    obj.SourcesData.SourceColor = ZOSAPI.Editors.NCE.SourceColorMode.CIE1931RGB;
    obj.SourcesData.SourceColorSettings.SpectrumCount = 200;
    obj.SourcesData.SourceColorSettings.WavelengthFrom = 0.40000000000000002;
    obj.SourcesData.SourceColorSettings.WavelengthTo = 0.69999999999999996;
    obj.SourcesData.SourceColorSettings.R = 0;
    obj.SourcesData.SourceColorSettings.G = 1;
    obj.SourcesData.SourceColorSettings.B = 0;

    %% Object 5: SourceTwoAngle — Blue
    obj = nce.GetObjectAt(5);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.SourceTwoAngle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Blue';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -1;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).IntegerValue = 0; % # Layout Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).IntegerValue = 5000000; % # Analysis Rays
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1; % Power(Watts)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 0; % Wavenumber
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Color #
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 1.5; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 1.5; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 30; % X Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 30; % Y Half Angle (deg)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Spatial Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par11).IntegerValue = 0; % Angular Shape
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par12).IntegerValue = 1; % Uniform Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Color1;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.SourcesData.SamplingMethod = ZOSAPI.Editors.NCE.SourceSamplingMethod.Sobol;
    obj.SourcesData.ArrayType = ZOSAPI.Editors.NCE.ArrayMode.None;
    obj.SourcesData.ArrayNumberX = 0;
    obj.SourcesData.ArrayNumberY = 0;
    obj.SourcesData.ArraySpacingX = 0;
    obj.SourcesData.ArraySpacingY = 0;
    obj.SourcesData.ArrayNumber = 0;
    obj.SourcesData.ArrayRadius = 0;
    obj.SourcesData.ArrayRings = 0;
    obj.SourcesData.ArraySpacing = 0;
    obj.SourcesData.SourceColor = ZOSAPI.Editors.NCE.SourceColorMode.CIE1931RGB;
    obj.SourcesData.SourceColorSettings.SpectrumCount = 200;
    obj.SourcesData.SourceColorSettings.WavelengthFrom = 0.40000000000000002;
    obj.SourcesData.SourceColorSettings.WavelengthTo = 0.69999999999999996;
    obj.SourcesData.SourceColorSettings.R = 0;
    obj.SourcesData.SourceColorSettings.G = 0;
    obj.SourcesData.SourceColorSettings.B = 1;

    %% Object 6: NullObject — VIIR ORIGIN (LOSSLESS)
    obj = nce.GetObjectAt(6);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'VIIR ORIGIN (LOSSLESS)';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -7.0999999999999996;
    obj.ZPosition = 3;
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

    %% Object 7: HologramLens — GRATING (LOSSLESS)
    obj = nce.GetObjectAt(7);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.HologramLens);
    obj.ChangeType(typeSettings);
    obj.Comment = 'GRATING (LOSSLESS)';
    obj.Material = 'COC';
    obj.RefObject = 6;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 1.2;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 180;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 9.5999999999999996; % Radial Height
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
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8 9 14';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P20;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color4;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Standard;
    obj.DrawData.NumSegments1 = 32;
    obj.DrawData.NumSegments2 = 8;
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
    obj.DiffractionData.SetReflectParameterValue(2, 4.5999999999999996);
    obj.DiffractionData.SetTransmitParameterValue(2, 4.5999999999999996);
    obj.DiffractionData.SetReflectParameterValue(3, 9.5999999999999996);
    obj.DiffractionData.SetTransmitParameterValue(3, 9.5999999999999996);
    obj.DiffractionData.SetReflectParameterValue(4, 0);
    obj.DiffractionData.SetTransmitParameterValue(4, 0);
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'T_OR_TIR';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'T_OR_TIR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 8: RectangularVolume — SENSING AREA (LOSSLESS)
    obj = nce.GetObjectAt(8);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'SENSING AREA (LOSSLESS)';
    obj.Material = 'COC';
    obj.RefObject = 6;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 1.2;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 180;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 10.999000000000001; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 4.5999999999999996; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 10.999000000000001; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 4.5999999999999996; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '7 8 9 14';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color4;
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
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Reflective;
    obj.CoatScatterData.GetFaceData(1).Coating = 'REFLECT';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'T_OR_TIR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 9: RayRotator — Screen
    obj = nce.GetObjectAt(9);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RayRotator);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Screen';
    obj.Material = '';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -14.199999999999999;
    obj.ZPosition = 0;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 6; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 2.5; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 180; % Rotate Z
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 0; % Rotate Y
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '11 12 13';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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

    %% Object 10: NullObject — VIIR ORIGIN
    obj = nce.GetObjectAt(10);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.NullObject);
    obj.ChangeType(typeSettings);
    obj.Comment = 'VIIR ORIGIN';
    obj.Material = '-';
    obj.RefObject = 0;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = -7.0999999999999996;
    obj.ZPosition = -3;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 180;
    obj.TiltAboutZ = 180;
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

    %% Object 11: RectangularVolume — ANALYTE
    obj = nce.GetObjectAt(11);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'ANALYTE';
    obj.Material = '';
    obj.RefObject = 10;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 1.2;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 4; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 0.5; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 0.25; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 4; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 0.5; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Color6;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '1 11 12 13 15';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P70;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color6;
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
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 12: HologramLens — GRATING (LOSSLESS)
    obj = nce.GetObjectAt(12);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.HologramLens);
    obj.ChangeType(typeSettings);
    obj.Comment = 'GRATING (LOSSLESS)';
    obj.Material = 'COC';
    obj.RefObject = 10;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 1.2;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 180;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 9.5999999999999996; % Radial Height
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
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '1 11 12 13 15';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.DrawData.Opacity = ZOSAPI.Common.ZemaxOpacity.P20;
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color4;
    obj.DrawData.DrawingResolution = ZOSAPI.Editors.NCE.DrawingResolutionType.Standard;
    obj.DrawData.NumSegments1 = 32;
    obj.DrawData.NumSegments2 = 8;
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
    obj.DiffractionData.SetReflectParameterValue(2, 4.5999999999999996);
    obj.DiffractionData.SetTransmitParameterValue(2, 4.5999999999999996);
    obj.DiffractionData.SetReflectParameterValue(3, 9.5999999999999996);
    obj.DiffractionData.SetTransmitParameterValue(3, 9.5999999999999996);
    obj.DiffractionData.SetReflectParameterValue(4, 0);
    obj.DiffractionData.SetTransmitParameterValue(4, 0);
    %% Optical faces
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.Absorbing;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(1).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(1).Coating = 'REFLECT';
    obj.CoatScatterData.GetFaceData(1).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(1).NumberOfRays = 1;
    obj.CoatScatterData.GetFaceData(2).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(2).Coating = 'T_OR_TIR';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 13: RectangularVolume — SENSING AREA
    obj = nce.GetObjectAt(13);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.RectangularVolume);
    obj.ChangeType(typeSettings);
    obj.Comment = 'SENSING AREA';
    obj.Material = 'COC';
    obj.RefObject = 10;
    obj.InsideOf = 11;
    obj.XPosition = 0;
    obj.YPosition = 0;
    obj.ZPosition = 1.2;
    obj.TiltAboutX = 0;
    obj.TiltAboutY = 180;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 10.999000000000001; % X1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 4.5999999999999996; % Y1 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).DoubleValue = 1.2; % Z Length
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).DoubleValue = 10.999000000000001; % X2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).DoubleValue = 4.5999999999999996; % Y2 Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).DoubleValue = 0; % Front X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).DoubleValue = 0; % Front Y Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).DoubleValue = 0; % Rear X Angle
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Rear Y Angle
    %% Ray rules
    obj.TypeData.UserDefinedAperture = false;
    obj.TypeData.UDAScale = 1;
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
    obj.TypeData.RowColor = ZOSAPI.Common.ZemaxColor.Default;
    obj.TypeData.UseGlobalXYZRotationOrder = false;
    obj.TypeData.ConvertImportedFilesToZOF = true;
    obj.TypeData.ConsiderObjects = '1 11 12 13 15';
    obj.TypeData.IgnoreObjects = '';
    obj.TypeData.RaysIgnoreObject = ZOSAPI.Editors.NCE.RaysIgnoreObjectType.Never;
    obj.TypeData.UseConsiderIgnoreWhenSplitting = true;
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
    obj.DrawData.ObjectColor = ZOSAPI.Common.ZemaxColor.Color4;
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
    obj.CoatScatterData.GetFaceData(2).Coating = 'None';
    obj.CoatScatterData.GetFaceData(2).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(2).NumberOfRays = 1;

    %% Object 14: DetectorRectangle — Path control
    obj = nce.GetObjectAt(14);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.DetectorRectangle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'Path control';
    obj.Material = 'ABSORB';
    obj.RefObject = 6;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 4.7999999999999998;
    obj.ZPosition = -0.001;
    obj.TiltAboutX = 180;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 11; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 4.7999999999999998; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue = 1; % # X Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 1; % # Y Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Data Type
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).IntegerValue = 0; % Color
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).IntegerValue = 0; % Smoothing
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).IntegerValue = 0; % Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Plot Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Front Only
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
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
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
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Object 15: DetectorRectangle — System End
    obj = nce.GetObjectAt(15);
    typeSettings = obj.GetObjectTypeSettings(ZOSAPI.Editors.NCE.ObjectType.DetectorRectangle);
    obj.ChangeType(typeSettings);
    obj.Comment = 'System End';
    obj.Material = 'ABSORB';
    obj.RefObject = 10;
    obj.InsideOf = 0;
    obj.XPosition = 0;
    obj.YPosition = 4.7999999999999998;
    obj.ZPosition = -0.001;
    obj.TiltAboutX = 180;
    obj.TiltAboutY = 0;
    obj.TiltAboutZ = 0;
    %% Object parameters (headers copied from the NCE)
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par1).DoubleValue = 11; % X Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par2).DoubleValue = 4.7999999999999998; % Y Half Width
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par3).IntegerValue = 1; % # X Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par4).IntegerValue = 1; % # Y Pixels
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par5).IntegerValue = 0; % Data Type
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par6).IntegerValue = 0; % Color
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par7).IntegerValue = 0; % Smoothing
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par8).IntegerValue = 0; % Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par9).DoubleValue = 0; % Plot Scale
    obj.GetObjectCell(ZOSAPI.Editors.NCE.ObjectColumn.Par10).IntegerValue = 1; % Front Only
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
    obj.TypeData.UDAFile = 'COMAR_aperture_10.uda';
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
    obj.CoatScatterData.GetFaceData(0).FaceIs = ZOSAPI.Editors.NCE.FaceIsType.ObjectDefault;
    obj.CoatScatterData.GetFaceData(0).Coating = 'None';
    obj.CoatScatterData.GetFaceData(0).ThinWindowScattering = false;
    obj.CoatScatterData.GetFaceData(0).NumberOfRays = 1;

    %% Ray trace control settings
    rayTrace = system.Tools.OpenNSCRayTrace();
    rayTrace.RayMultiplier = 1;
    rayTrace.AutoUpdate = false;
    rayTrace.NumberOfCores = 32;
    rayTrace.UsePolarization = true;
    rayTrace.IgnoreErrors = true;
    rayTrace.SplitNSCRays = true;
    rayTrace.ScatterNSCRays = false;
    rayTrace.SaveRays = false;
    rayTrace.SavePaths = false;
    rayTrace.ZRDFormat = ZOSAPI.Tools.RayTrace.ZRDFormatType.CompressedFullData;
    rayTrace.Close();

    system.SaveAs(modelPath);
end
