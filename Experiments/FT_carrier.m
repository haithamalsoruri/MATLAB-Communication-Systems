function Xc = FT_carrier(carrier,t,F,Ts)
% FT_CARRIER حساب تحويل فورييه لإشارة الحامل
%
% Inputs:
%   carrier : إشارة الحامل في المجال الزمني
%   t       : محور الزمن
%   F       : محور التردد
%   Ts      : فترة أخذ العينات
%
% Output:
%   Xc      : تحويل فورييه لإشارة الحامل

    Xc = my_fourier(carrier,t,F,Ts);

end
