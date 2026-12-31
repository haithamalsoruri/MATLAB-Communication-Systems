function AM_LC_Analysis(Fm,Fc,Am,Ac)

% AM_LC_ANALYSIS
% Analyze AM-LC frequency components

% Upper and Lower Sidebands
USB = Fc + Fm;
LSB = Fc - Fm;

% Sideband Amplitude
A_SB = Am/2;

% Modulation Index
MU = Am/Ac;

% Bandwidth
BW = USB - LSB;

% Display Results
fprintf('\n===== AM-LC Analysis =====\n');

fprintf('Message Amplitude = %.2f V\n',Am);
fprintf('Carrier Amplitude = %.2f V\n',Ac);

fprintf('Modulation Index = %.2f\n',MU);

fprintf('Carrier Frequency = %.2f Hz\n',Fc);
fprintf('Upper Sideband = %.2f Hz\n',USB);
fprintf('Lower Sideband = %.2f Hz\n',LSB);

fprintf('Carrier Amplitude = %.2f V\n',Ac);
fprintf('Upper Sideband Amplitude = %.2f V\n',A_SB);
fprintf('Lower Sideband Amplitude = %.2f V\n',A_SB);

fprintf('Bandwidth = %.2f Hz\n',BW);

end