function tNew = timeScale(t,a)
%TIMESCALE Continuous-Time Time Scaling
%
% Mathematical definition:
%
% x(t) ---> x(a*t)
%
% Input:
%   t : Time vector
%   a : Scaling factor
%
% Output:
%   tNew : Scaled time vector

    tNew = a*t;

end