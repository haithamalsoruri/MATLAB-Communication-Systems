function tf = even_cheack(x,t)
% ISEVEN
% Check if a signal is even.
%
% Syntax:
%   tf = isEven(x,t)

xr = interp1(t,x,-t,'linear',0);

tol = 1e-10;

tf = max(abs(x-xr)) < tol;

end
