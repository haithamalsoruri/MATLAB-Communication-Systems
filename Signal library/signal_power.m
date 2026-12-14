function P = signal_power(x,t)

% SIGNALPOWER
% Calculate the average power of a continuous-time signal.
%
% Syntax:
%   P = signalPower(x,t)
%
% Inputs:
%   x : Signal samples
%   t : Time vector
%
% Output:
%   P : Average signal power

duration = t(end) - t(1);

P = trapz(t, abs(x).^2) / duration;

end