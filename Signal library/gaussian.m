
function y = gaussian(A,sigma,t)
% GAUSSIAN توليد إشارة غاوسية
%
% الوصف:
%   تقوم الدالة بتوليد إشارة غاوسية مستمرة.
%
% العلاقة الرياضية:
%   y(t) = A*exp(-t^2/(2*sigma^2))
%
% المدخلات:
%   A     : قيمة قمة الإشارة.
%   sigma : معامل عرض الإشارة، ويجب أن يكون موجباً.
%   t     : متجه الزمن.
%
% المخرجات:
%   y : عينات الإشارة الغاوسية.
%
% مثال:
%   t = -5:0.01:5;
%   y = gaussian(1,1,t);
%   plot(t,y);
%
% ملاحظات:
%   - تبلغ الإشارة قيمتها العظمى A عند t=0.
%   - زيادة sigma تؤدي إلى زيادة عرض الإشارة.
%   - يجب أن تكون sigma موجبة وحقيقية.
%
% انظر أيضاً:
%   exp_signal, plot

    % التحقق من قيمة القمة.
    if ~isnumeric(A) || ~isscalar(A) || ~isfinite(A)
        error('يجب أن تكون A قيمة عددية مفردة وصالحة.');
    end

    % التحقق من معامل العرض.
    if ~isnumeric(sigma) || ~isscalar(sigma) || ...
            ~isreal(sigma) || ~isfinite(sigma) || sigma <= 0
        error('يجب أن تكون sigma قيمة حقيقية موجبة.');
    end

    % التحقق من متجه الزمن.
    if ~isnumeric(t) || ~isvector(t) || isempty(t) || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجه زمن حقيقياً وصالحاً.');
    end

    % توليد الإشارة الغاوسية.
    y = A .* exp(-(t.^2)./(2*sigma^2));

end
