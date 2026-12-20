
function sync_to_github()
% Synchronize MATLAB project with GitHub through a verified Git bundle.

repo = fullfile(matlabdrive, 'MATLAB-Communication-Systems');

if ~isfolder(repo)
    error('Project folder not found: %s', repo);
end

oldFolder = pwd;
restoreFolder = onCleanup(@() cd(oldFolder));
cd(repo);

fprintf('\n===== 1. UPDATE FROM GITHUB =====\n');
runGit('git fetch origin');
runGit('git merge --ff-only origin/main');

fprintf('\n===== 2. STAGE PROJECT CHANGES =====\n');

q = char(39);
cmd = ['git add -A -- . ' ...
    q ':(exclude)MATLAB-Comm-Updates.bundle' q ' ' ...
    q ':(exclude)git_conflict_check.m' q ' ' ...
    q ':(exclude)git_divergence_inspection.m' q ' ' ...
    q ':(exclude)git_final_verification.m' q ' ' ...
    q ':(exclude)git_safe_merge.m' q];

runGit(cmd);
runGit('git diff --cached --check');

[status, ~] = system('git diff --cached --quiet');

if status == 1

    fprintf('\n===== 3. SAVE CHANGES =====\n');

    commitMessage = strtrim(input( ...
        'Enter commit message: ', 's'));

    if isempty(commitMessage)
        error('Commit message cannot be empty.');
    end

    messageFile = [tempname '.txt'];

    fid = fopen(messageFile, 'w', 'n', 'UTF-8');

    if fid < 0
        error('Could not create commit message file.');
    end

    fwrite(fid, commitMessage, 'char');
    fclose(fid);

    try
        runGit(['git commit -F "' messageFile '"']);
    catch ME
        if isfile(messageFile)
            delete(messageFile);
        end
        rethrow(ME);
    end

    if isfile(messageFile)
        delete(messageFile);
    end

elseif status ~= 0

    error('Could not inspect staged changes.');

else

    fprintf('\nNo new changes to commit.\n');

end

fprintf('\n===== 4. CREATE VERIFIED BUNDLE =====\n');

runGit('git bundle create MATLAB-Comm-Updates.bundle main');
runGit('git bundle verify MATLAB-Comm-Updates.bundle');

[status, localHash] = system('git rev-parse main');

if status ~= 0
    error('Could not read local commit.');
end

localHash = strtrim(localHash);

[status, bundleOutput] = system( ...
    'git bundle list-heads MATLAB-Comm-Updates.bundle refs/heads/main');

if status ~= 0
    error('Could not read bundle commit.');
end

parts = regexp(strtrim(bundleOutput), '\s+', 'split');

if isempty(parts) || ~strcmp(parts{1}, localHash)
    error('Bundle commit does not match local main.');
end

fprintf('\n===== VERIFIED COMMIT =====\n');
fprintf('%s\n', localHash);

fprintf('\n===== COMPLETED =====\n');
fprintf('Download this file:\n%s\n', ...
    fullfile(repo, 'MATLAB-Comm-Updates.bundle'));

end

function runGit(command)

[status, output] = system(command);

if ~isempty(output)
    fprintf('%s', output);
end

if status ~= 0
    error('Git command failed: %s', command);
end

end
