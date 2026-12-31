
function AM_SC_Analysis(Fm,Fc,Am,Ac)

% AM_SC_ANALYSIS
% Analyze AM-SC frequency components and bandwidth.

% Calculate Sideband Frequencies
USB = Fc + Fm;
LSB = Fc - Fm;

% Calculate Bandwidth
BW = USB - LSB;
fprintf('Received Ac = %.2f\n',Ac);
% Display Results
fprintf('\n===== AM-SC Analysis =====\n');

fprintf('Message Amplitude = %.2f V\n',Am);
fprintf('Carrier Amplitude = %.2f V\n',Ac);

fprintf('Upper Sideband = %.2f Hz\n',USB);
fprintf('Lower Sideband = %.2f Hz\n',LSB);
fprintf('Bandwidth = %.2f Hz\n',BW);

end
