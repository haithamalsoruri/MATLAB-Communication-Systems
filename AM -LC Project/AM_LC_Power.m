function [P_C,P_USB,P_LSB,P_Total] = AM_LC_Power(Am,Ac,R)

% AM_LC_POWER
% Calculate power of AM-LC signal

% Carrier Power
P_C = Ac^2/(2*R);

% Sideband Amplitude
A_SB = Am/2;

% Upper Sideband Power
P_USB = A_SB^2/(2*R);

% Lower Sideband Power
P_LSB = A_SB^2/(2*R);

% Total Power
P_Total = P_C + P_USB + P_LSB;

% Display Results
fprintf('\n===== AM-LC Power Analysis =====\n');

fprintf('Carrier Power = %.4f W\n',P_C);
fprintf('USB Power = %.4f W\n',P_USB);
fprintf('LSB Power = %.4f W\n',P_LSB);
fprintf('Total Power = %.4f W\n',P_Total);

end