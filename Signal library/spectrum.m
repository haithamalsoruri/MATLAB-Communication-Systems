function spectrum(f,X)

% SPECTRUM رسم طيف الإشارة.
%
% INPUT:
%   f : متجه الترددات
%   X : قيم تحويل فورييه
%
% OUTPUT:
%   رسم مقدار طيف الإشارة مقابل التردد.

plot(f,abs(X));

grid on;

xlabel('Frequency (Hz)');
ylabel('|X(f)|');

title('Frequency Spectrum');

end