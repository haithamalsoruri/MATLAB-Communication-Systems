
function spectrum(f,X)
% SPECTRUM رسم مقدار طيف الإشارة
%
% الوصف:
%   ترسم الدالة مقدار تحويل فورييه مقابل التردد.
%
% العلاقة:
%   Magnitude Spectrum = abs(X(f))
%
% المدخلات:
%   f : متجه الترددات.
%   X : قيم تحويل فورييه المقابلة للترددات.
%
% المخرجات:
%   رسم مقدار الطيف.
%
% مثال:
%   t = 0:0.001:1;
%   x = sin(2*pi*10*t);
%   f = -50:0.1:50;
%   X = my_fourier(x,t,f,0.001);
%   spectrum(f,X);
%
% ملاحظة:
%   تعرض الدالة مقدار الطيف ولا تعرض زاوية الطور.
%
% انظر أيضاً:
%   my_fourier, angle, abs

    % التحقق من متجه الترددات.
    if ~isnumeric(f) || ~isvector(f) || isempty(f) || ...
            ~isreal(f) || any(~isfinite(f))
        error('يجب أن يكون f متجه ترددات حقيقياً وصالحاً.');
    end

    % التحقق من قيم التحويل.
    if ~isnumeric(X) || ~isvector(X) || isempty(X) || ...
            any(~isfinite(X))
        error('يجب أن يكون X متجهاً رقمياً صالحاً.');
    end

    % التأكد من تطابق عدد العناصر.
    if numel(f) ~= numel(X)
        error('يجب أن يتساوى عدد عناصر f و X.');
    end

    % رسم مقدار الطيف.
    plot(f,abs(X),'LineWidth',1.5);

    grid on;
    xlabel('Frequency (Hz)');
    ylabel('|X(f)|');
    title('Magnitude Spectrum');

end
