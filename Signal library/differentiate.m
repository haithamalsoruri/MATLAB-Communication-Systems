
function y = differentiate(t,x)
% DIFFERENTIATE حساب المشتقة العددية للإشارة
%
% الوصف:
%   تحسب الدالة المشتقة الأولى للإشارة x بالنسبة للزمن t.
%
% العلاقة الرياضية:
%   y(t) = dx(t)/dt
%
% المدخلات:
%   t : متجه الزمن.
%   x : عينات الإشارة.
%
% المخرجات:
%   y : عينات المشتقة الأولى للإشارة.
%
% مثال:
%   t = 0:0.01:2*pi;
%   x = sin(t);
%   y = differentiate(t,x);
%   plot(t,y);
%
% ملاحظة:
%   تستخدم الدالة gradient للتفاضل العددي.
%   تكون الدقة مرتبطة بدقة أخذ العينات.
%
% انظر أيضاً:
%   gradient, integrate_signal

    % التحقق من متجه الزمن.
    if ~isnumeric(t) || ~isvector(t) || numel(t)<2 || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجه زمن حقيقياً وصالحاً.');
    end

    % التحقق من الإشارة.
    if ~isnumeric(x) || ~isvector(x) || isempty(x) || ...
            any(~isfinite(x))
        error('يجب أن يكون x متجهاً رقمياً صالحاً.');
    end

    % التأكد من تساوي عدد العينات.
    if numel(t) ~= numel(x)
        error('يجب أن يتساوى عدد عناصر t و x.');
    end

    % حفظ اتجاه الإشارة الأصلي.
    wasColumn = iscolumn(x);

    % توحيد اتجاه المتجهات.
    t = t(:);
    x = x(:);

    % التأكد من أن الزمن متزايد.
    if any(diff(t)<=0)
        error('يجب أن يكون متجه الزمن متزايداً.');
    end

    % حساب المشتقة العددية.
    y = gradient(x,t);

    % إعادة اتجاه الناتج الأصلي.
    if ~wasColumn
        y = y.';
    end

end
