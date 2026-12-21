function scriptFile = update_doce_zos_build()
%GENERATE_DOCE_LENS_FILE Export the saved DOCE.zos as standalone ZOS-API code.
    modelDir = fileparts(mfilename('fullpath'));
    zemaxDir = fileparts(modelDir);
    addpath(zemaxDir);

    lensFile = fullfile(modelDir, 'DOCE.zos');
    snapshotFile = fullfile(modelDir, 'DOCE_system.mat');
    scriptFile = fullfile(modelDir, 'build_doce_zos.m');

    parse_zos_to_mat(lensFile, snapshotFile);
    generate_zosapi_matlab_script(snapshotFile, scriptFile);
end
