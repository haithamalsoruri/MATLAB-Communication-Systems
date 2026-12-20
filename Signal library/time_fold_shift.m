
function tNew = time_fold_shift(t,t0)
% TIME_FOLD_SHIFT عكس الزمن وإزاحته
%
% الوصف:
%   تقوم الدالة بعكس متجه الزمن حول الصفر ثم إزاحته
%   باستخدام القيمة t0.
%
% العلاقة الرياضية:
%   tNew = t0 - t
%
% المدخلات:
%   t  : متجه الزمن الأصلي.
%   t0 : مقدار الإزاحة الزمنية.
%
% المخرجات:
%   tNew : متجه الزمن بعد العكس والإزاحة.
%
% مثال:
%   t = -5:0.01:5;
%   x = rect(time_fold_shift(t,2),1);
%   plot(t,x);
%
% ملاحظة:
%   هذه الدالة تعادل تطبيق timeReverse ثم إزاحة الزمن.
%
% انظر أيضاً:
%   timeReverse, timeShift

    % التحقق من صلاحية متجه الزمن.
    if ~isnumeric(t) || ~isvector(t) || isempty(t) || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجه زمن رقمياً وحقيقياً وصالحاً.');
    end

    % التحقق من مقدار الإزاحة.
    if ~isnumeric(t0) || ~isscalar(t0) || ...
            ~isreal(t0) || ~isfinite(t0)
        error('يجب أن تكون t0 قيمة عددية حقيقية.');
    end

    % تطبيق العكس والإزاحة الزمنية.
    tNew = t0 - t;

end
