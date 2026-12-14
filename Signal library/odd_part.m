function xo = odd_part(x,t)
% ODDPART
% Compute the odd component of a continuous-time signal.
%
% Syntax:
%   xo = oddPart(x,t)
%
% Inputs:
%   x : Signal samples
%   t : Time vector
%
% Output:
%   xo : Odd component of x(t)

% Generate x(-t)
xr = interp1(t, x, -t, 'linear', 0);

% Odd component
xo = (x - xr)/2;

end
