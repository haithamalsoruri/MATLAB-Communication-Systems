function Xm = FT_massage(massage,t,F,Ts)
% FT_MASSAGE حساب تحويل فورييه لإشارة المعلومات
%
% Inputs:
%   massage : إشارة المعلومات في المجال الزمني
%   t       : محور الزمن
%   F       : محور التردد
%   Ts      : فترة أخذ العينات
%
% Output:
%   Xm      : تحويل فورييه لإشارة المعلومات

    Xm = my_fourier(massage,t,F,Ts);

end