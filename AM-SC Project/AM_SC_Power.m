function [P_USB,P_LSB,P_Total] = AM_SC_Power(Am,Ac,R)
% AM_SC_POWER
% Calculate power of AM-SC signal

% Calculate sideband amplitude
A_SB = (Am * Ac) / 2;

% Calculate USB Power
P_USB = (A_SB^2) / (2*R);

% Calculate LSB Power
P_LSB = (A_SB^2) / (2*R);

% Calculate Total Power
P_Total = P_USB + P_LSB;

% Display Results
fprintf('\n===== AM-SC Power Analysis =====\n');

fprintf('USB Amplitude = %.2f V\n',A_SB);
fprintf('LSB Amplitude = %.2f V\n',A_SB);

fprintf('USB Power = %.4f W\n',P_USB);
fprintf('LSB Power = %.4f W\n',P_LSB);

fprintf('Total Power = %.4f W\n',P_Total);

end