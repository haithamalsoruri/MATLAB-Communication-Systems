
function [t, Fs, N] = signal_parameters(first, last, dt)
% SIGNAL_PARAMETERS تهيئة المتغيرات الزمنية الأساسية للإشارات
%
% المدخلات:
%   first : بداية المجال الزمني
%   last  : نهاية المجال الزمني
%   dt    : الفترة الزمنية بين العينات
%
% المخرجات:
%   t  : متجه الزمن
%   Fs : تردد أخذ العينات
%   N  : عدد العينات
%
% مثال:
%   [t, Fs, N] = signal_parameters(-1, 1, 0.001);

    % التحقق من صحة المدخلات
    if ~isnumeric(first) || ~isscalar(first) || ~isfinite(first)
        error('first must be a finite numeric scalar.');
    end

    if ~isnumeric(last) || ~isscalar(last) || ~isfinite(last)
        error('last must be a finite numeric scalar.');
    end

    if ~isnumeric(dt) || ~isscalar(dt) || ~isfinite(dt) || dt <= 0
        error('dt must be a positive finite numeric scalar.');
    end

    if first >= last
        error('last must be greater than first.');
    end

    % إنشاء متجه الزمن
    t = first:dt:last;

    % حساب تردد أخذ العينات
    Fs = 1 / dt;

    % حساب عدد العينات
    N = length(t);

    % عرض معلومات المجال الزمني
    fprintf('Sampling Frequency = %.2f Hz\n', Fs);
    fprintf('Number of Samples = %d\n', N);

end
