
function y = tri(t,T)
% TRI توليد إشارة مثلثية
%
% الوصف:
%   تولد الدالة نبضة مثلثية متماثلة حول الصفر.
%
% العلاقة:
%   y(t) = max(1-abs(t)/T,0)
%
% المدخلات:
%   t : متجه الزمن.
%   T : نصف عرض النبضة المثلثية.
%
% المخرجات:
%   y : الإشارة المثلثية.
%
% مثال:
%   t = -5:0.01:5;
%   y = tri(t,2);
%   plot(t,y);
%
% انظر أيضاً:
%   rect, ramp

    if ~isnumeric(t) || ~isvector(t) || isempty(t) || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجهاً رقمياً حقيقياً وصالحاً.');
    end

    if ~isnumeric(T) || ~isscalar(T) || ...
            ~isreal(T) || ~isfinite(T) || T<=0
        error('يجب أن يكون T قيمة موجبة.');
    end

    % توليد النبضة المثلثية.
    y = max(1-abs(t)./T,0);

end
