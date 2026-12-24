
function carrier = Carrier(t,A,fc,phi)
% CARRIER توليد إشارة الحامل
%
% الوصف:
%   تولد إشارة جيب التمام باستخدام دالة cos_signal.
%
% العلاقة الرياضية:
%   carrier(t) = A*cos(2*pi*fc*t + phi)
%
% المدخلات:
%   t   : متجه الزمن.
%   A   : سعة الحامل.
%   fc  : تردد الحامل بوحدة Hz.
%   phi : زاوية الطور بوحدة rad.
%
% المخرجات:
%   carrier : عينات إشارة الحامل.
%
% مثال:
%   t = -10:0.01:10;
%   carrier = Carrier(t,2,2,0);
%   plot(t,carrier);
%
% انظر أيضاً:
%   cos_signal

    carrier = cos_signal(A,fc,phi,t);

end
