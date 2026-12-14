function y = uimpulse(t)
%UIMPULSE Approximate Continuous-Time Unit Impulse
%
% Mathematical definition:
%
%             {∞ , t = 0
% δ(t) =
%             {0 , t ≠ 0
%
% Note:
% This function provides a numerical approximation suitable
% for plotting and simulation. It is NOT the ideal Dirac delta.
%
% Input:
%   t : Time vector
%
% Output:
%   y : Approximate unit impulse

    y = zeros(size(t));

    [~, index] = min(abs(t));

    y(index) = 1;

end