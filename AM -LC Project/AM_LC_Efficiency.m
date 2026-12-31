function AM_LC_Efficiency(P_C,P_USB,P_LSB,P_Total)

% AM_LC_EFFICIENCY
% Calculate AM-LC Power Efficiency

% Useful Power
P_Useful = P_USB + P_LSB;

% Power Efficiency
Efficiency = (P_Useful/P_Total)*100;

% Carrier Power Percentage
Carrier_Percentage = (P_C/P_Total)*100;

% Display Results
fprintf('\n===== AM-LC Efficiency Analysis =====\n');

fprintf('Useful Power = %.4f W\n',P_Useful);

fprintf('Carrier Power = %.4f W\n',P_C);

fprintf('Total Power = %.4f W\n',P_Total);

fprintf('Power Efficiency = %.2f %%\n',Efficiency);

fprintf('Carrier Power Percentage = %.2f %%\n',...
        Carrier_Percentage);

end