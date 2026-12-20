
function y = sin_signal(A,f,phi,t)
% SIN_SIGNAL توليد إشارة جيبية
%
% الوصف:
%   تولد الدالة إشارة جيبية اعتماداً على السعة
%   والتردد وزاوية الطور ومتجه الزمن.
%
% العلاقة الرياضية:
%   y(t) = A*sin(2*pi*f*t+phi)
%
% المدخلات:
%   A   : سعة الإشارة.
%   f   : التردد بوحدة Hz.
%   phi : زاوية الطور بوحدة rad.
%   t   : متجه الزمن.
%
% المخرجات:
%   y : عينات الإشارة الجيبية.
%
% مثال:
%   t = 0:0.001:1;
%   y = sin_signal(2,5,0,t);
%   plot(t,y);
%
% ملاحظات:
%   - يجب إدخال زاوية الطور بالراديان.
%   - التردد f يقاس بالهرتز.
%
% انظر أيضاً:
%   cos_signal, plot

    % التحقق من المعاملات العددية.
    if ~isnumeric(A) || ~isscalar(A) || ~isfinite(A)
        error('يجب أن تكون A قيمة عددية مفردة وصالحة.');
    end

    if ~isnumeric(f) || ~isscalar(f) || ...
            ~isreal(f) || ~isfinite(f)
        error('يجب أن يكون f قيمة عددية حقيقية وصالحة.');
    end

    if ~isnumeric(phi) || ~isscalar(phi) || ...
            ~isreal(phi) || ~isfinite(phi)
        error('يجب أن تكون phi قيمة عددية حقيقية وصالحة.');
    end

    % التحقق من الزمن.
    if ~isnumeric(t) || ~isvector(t) || isempty(t) || ...
            ~isreal(t) || any(~isfinite(t))
        error('يجب أن يكون t متجه زمن حقيقياً وصالحاً.');
    end

    % توليد الإشارة الجيبية.
    y = A.*sin(2*pi*f.*t+phi);

end
