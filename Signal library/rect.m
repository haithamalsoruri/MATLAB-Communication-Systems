function y = rect(t,T)
%RECT Continuous-Time Rectangular Pulse
%
% Mathematical definition:
%
% rect(t,T)=1   for |t|<=T/2
%           0   otherwise
%
% Equivalent form:
%
% rect(t,T)=u(t+T/2)-u(t-T/2)
%
% Inputs:
%   t : Time vector
%   T : Pulse width
%
% Output:
%   y : Rectangular pulse

    y = ustep(t + T/2) - ustep(t - T/2);

end