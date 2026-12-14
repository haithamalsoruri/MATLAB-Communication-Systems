function y = ramp(t)
%RAMP Continuous-Time Ramp Signal
%
% Mathematical definition:
%
%          {0 , t < 0
% r(t) =
%          {t , t >= 0
%
% Equivalent form:
%
%   r(t) = t*u(t)
%
% Input:
%   t : Time vector or scalar
%
% Output:
%   y : Ramp signal

    y = t .* ustep(t); 

end