function y = ustep(t)
%USTEP Continuous-time Unit Step Signal
%
% Mathematical definition:
%
%          {0 , t < 0
% u(t) =
%          {1 , t >= 0
%
% Input:
%   t : Time vector or scalar
%
% Output:
%   y : Unit Step Signal
%
    y = double(t >= 0);

end