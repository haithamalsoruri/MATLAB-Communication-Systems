function AM_SC_Efficiency(P_USB,P_LSB,P_Total)

% AM_SC_EFFICIENCY
% Calculate AM-SC power efficiency

% Useful Power
P_Useful = P_USB + P_LSB;

% Power Efficiency
Efficiency = (P_Useful / P_Total) * 100;

% Display Results
fprintf('\n===== AM-SC Efficiency Analysis =====\n');

fprintf('Useful Power = %.4f W\n',P_Useful);

fprintf('Total Power = %.4f W\n',P_Total);

fprintf('Power Efficiency = %.2f %%\n',Efficiency);

end