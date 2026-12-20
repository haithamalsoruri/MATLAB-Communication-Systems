function X=my_fourier(x,t,f,Ts)
 %%function X = my_fourier(x,t,f,Ts)

% MY_FOURIER حساب تحويل فورييه للإشارة باستخدام التكامل العددي.
%
% INPUT:
%   x  : عينات الإشارة
%   t  : الأزمنة المقابلة للعينات
%   f  : الترددات المطلوب تحليلها
%   Ts : الفترة الزمنية بين العينات
%
% ALGORITHM:
%   FOR k = 1 TO length(f)
%       Sum = 0
%       FOR n = 1 TO length(x)
%           theta = 2*pi*f(k)*t(n)
%           W = cos(theta) - 1i*sin(theta)
%           Sum = Sum + x(n)*W
%       END FOR
%       X(k) = Sum*Ts
%   END FOR
%
% OUTPUT:
%   X : قيم تحويل فورييه عند الترددات المحددة
for k = 1:length(f)
    Sum = 0;

    for n = 1:length(x)

        theta = 2*pi*f(k)*t(n);

        W = cos(theta) - 1i*sin(theta);

        P = x(n)*W;

        Sum = Sum + P;

    end

    X(k) = Sum*Ts;

end

end