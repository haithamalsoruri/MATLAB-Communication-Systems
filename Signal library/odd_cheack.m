
function tf = odd_cheack(x,t)
% ISODD
% Check if a signal is odd.
%
% Syntax:
%   tf = isOdd(x,t)

xr = interp1(t,x,-t,'linear',0);

tol = 1e-10;

tf = max(abs(x+xr)) < tol;

end