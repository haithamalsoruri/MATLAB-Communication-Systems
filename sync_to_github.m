
function sync_to_github()
% Synchronize MATLAB project with GitHub through a Git bundle.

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
    runGit('git commit -m "Update MATLAB project"');
elseif status ~= 0
    error('Could not inspect staged changes.');
else
    fprintf('\nNo new changes to commit.\n');
end

fprintf('\n===== 4. CREATE UPDATE BUNDLE =====\n');
runGit('git bundle create MATLAB-Comm-Updates.bundle main');
runGit('git bundle verify MATLAB-Comm-Updates.bundle');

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