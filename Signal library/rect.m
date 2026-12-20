
function y = rect(t,T)
% RECT توليد نبضة مستطيلة
%
% العلاقة:
%   rect(t,T) = 1  عندما abs(t)<=T/2
%   rect(t,T) = 0  خلاف ذلك
%
% المدخلات:
%   t : الزمن.
%   T : عرض النبضة الموجب.
%
% المخرجات:
%   y : النبضة المستطيلة.
%
% مثال:
%   t = -5:0.01:5;
%   y = rect(t,2);
%   plot(t,y);
%
% انظر أيضاً:
%   ustep, periodic

    if ~isnumeric(t) || ~isvector(t) || isempty(t) || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجهاً رقمياً حقيقياً وصالحاً.');
    end

    if ~isnumeric(T) || ~isscalar(T) || ...
            ~isreal(T) || ~isfinite(T) || T<=0
        error('يجب أن يكون عرض النبضة T موجباً.');
    end

    % تحديد العينات الواقعة داخل عرض النبضة.
    y = double(abs(t)<=T/2);

end
