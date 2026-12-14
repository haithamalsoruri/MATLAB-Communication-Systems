function xe = even_part(x,t)
% EVENPART
% Compute the even component of a continuous-time signal.
%
% Syntax:
%   xe = evenPart(x,t)
%
% Inputs:
%   x : Signal samples
%   t : Time vector
%
% Output:
%   xe : Even component of x(t)

% Generate x(-t)
xr = interp1(t, x, -t, 'linear', 0);

% Even component
xe = (x + xr)/2;

end

