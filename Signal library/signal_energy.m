function E = signal_energy(t,x)

% SIGNALENERGY
% Calculate the energy of a continuous-time signal.
%
% Syntax:
%   E = signalEnergy(x,t)
%
% Inputs:
%   x : Signal samples
%   t : Time vector
%
% Output:
%   E : Signal energy
% calculate integral  using tow methodds  
% using numerical method 
%dt = t(2)-t(1);
%E = sum(abs(x).^2)*dt;

%using bulletin function 
E = trapz(t, abs(x).^2);


end