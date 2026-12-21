function scriptFile = update_pgbio_zos_build()
%GENERATE_PGBIO_LENS_FILE Export the saved PGBIO.zos as standalone ZOS-API code.
    modelDir = fileparts(mfilename('fullpath'));
    zemaxDir = fileparts(modelDir);
    addpath(zemaxDir);

    lensFile = fullfile(modelDir, 'PGBIO.zos');
    snapshotFile = fullfile(modelDir, 'PGBIO_system.mat');
    scriptFile = fullfile(modelDir, 'build_pgbio_zos.m');

    parse_zos_to_mat(lensFile, snapshotFile);
    generate_zosapi_matlab_script(snapshotFile, scriptFile);
end
