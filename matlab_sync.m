function matlab_sync()

fprintf('\n===== MATLAB TO GITHUB SYNC =====\n');

repo = fullfile(matlabdrive, 'MATLAB-Communication-Systems');

assert(isfolder(repo), 'Project folder not found.');

oldPath = path;
restorePath = onCleanup(@() path(oldPath));

addpath(repo);

fprintf('\n===== 1. CREATE VERIFIED BUNDLE =====\n');
sync_to_github();

bundle = fullfile(repo, 'MATLAB-Comm-Updates.bundle');

assert(isfile(bundle), 'Verified bundle was not created.');

fprintf('\n===== 2. UPLOAD BUNDLE TO DROPBOX =====\n');
dropbox_upload_bundle();

fprintf('\n===== MATLAB SYNC COMPLETED =====\n');

end