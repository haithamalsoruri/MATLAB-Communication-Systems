function tNew = timeShift(t,t0)
%TIMESHIFT Continuous-Time Time Shift
%
% Mathematical definition:
%
% x(t) ---> x(t-t0)
%
% Input:
%   t  : Time vector
%   t0 : Shift amount
%
% Output:
%   tNew : Shifted time vector

    tNew = t - t0;

end
%{
t = -5:0.01:5;

subplot(2,1,1)
plot(t,rect(t,2))
grid on
title('Original')

subplot(2,1,2)
plot(t,rect(timeShift(t,2),2))
grid on
title('Delayed')
%}