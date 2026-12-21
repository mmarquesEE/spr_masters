function scriptFile = update_smartphone_zos_build()
%GENERATE_SMARTPHONE_LENS_FILE Export the saved LENS.zos as standalone ZOS-API code.
    modelDir = fileparts(mfilename('fullpath'));
    zemaxDir = fileparts(modelDir);
    addpath(zemaxDir);

    lensFile = fullfile(modelDir, 'LENS.zos');
    snapshotFile = fullfile(modelDir,'SMARTPHONE_system.mat');
    scriptFile = fullfile(modelDir, 'build_smartphone_zos.m');

    parse_zos_to_mat(lensFile, snapshotFile);
    generate_zosapi_matlab_script(snapshotFile, scriptFile);
end
