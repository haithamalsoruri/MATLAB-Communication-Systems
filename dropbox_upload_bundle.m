
function dropbox_upload_bundle()

% 1. Load Dropbox configuration
cfg = load('/MATLAB Drive/dropbox_config.mat');

assert(isfield(cfg,'appKey') && isfield(cfg,'refreshToken'), ...
    'Dropbox configuration is incomplete.');

% 2. Locate bundle
bundle = '/MATLAB Drive/MATLAB-Communication-Systems/MATLAB-Comm-Updates.bundle';

assert(isfile(bundle), 'Bundle file not found.');

% 3. Prepare OAuth refresh request
import matlab.net.*
import matlab.net.http.*

body = sprintf( ...
    'grant_type=refresh_token&refresh_token=%s&client_id=%s', ...
    urlencode(cfg.refreshToken), ...
    urlencode(cfg.appKey));

headers = HeaderField( ...
    'Content-Type','application/x-www-form-urlencoded');

request = RequestMessage('post',headers,MessageBody(body));

response = request.send( ...
    URI('https://api.dropboxapi.com/oauth2/token'));

auth = response.Body.Data;

assert(response.StatusCode == StatusCode.OK, ...
    'Dropbox authentication failed.');

assert(isfield(auth,'access_token'), ...
    'Access token was not returned.');

% 4. Read bundle
fid = fopen(bundle,'rb');
assert(fid ~= -1,'Cannot open bundle.');

bytes = fread(fid,Inf,'*uint8');
fclose(fid);

% 5. Upload bundle to Dropbox
args = struct( ...
    'path','/MATLAB-Comm-Updates.bundle', ...
    'mode','overwrite', ...
    'autorename',false);

uploadHeaders = HeaderField( ...
    'Authorization',['Bearer ' auth.access_token]);

uploadHeaders(2) = HeaderField( ...
    'Dropbox-API-Arg',jsonencode(args));

uploadHeaders(3) = HeaderField( ...
    'Content-Type','application/octet-stream');
uploadRequest = RequestMessage( ...
    'post',uploadHeaders,MessageBody(bytes));

uploadResponse = uploadRequest.send( ...
    URI('https://content.dropboxapi.com/2/files/upload'));

assert(uploadResponse.StatusCode == StatusCode.OK, ...
    'Dropbox upload failed.');

result = uploadResponse.Body.Data;

fprintf('Dropbox upload successful.\n');
fprintf('Uploaded file: %s\n',result.path_display);

end
