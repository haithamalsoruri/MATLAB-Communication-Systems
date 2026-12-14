function y = tri(t,T)
%TRI Continuous-Time Triangular Pulse
%
% Mathematical definition:
%
% tri(t,T)=1-|t|/T    for |t|<=T
%          =0         otherwise
%
% Equivalent form:
%
% tri(t,T)=
% (r(t+T)-2r(t)+r(t-T))/T
%
% Inputs:
%   t : Time vector
%   T : Half-width of the triangle
%
% Output:
%   y : Triangular pulse

    y = ( ramp(t + T) ...
        - 2*ramp(t) ...
        + ramp(t - T) ) / T;

end