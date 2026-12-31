
function AM_SC = AM_SC_Signal(message,carrier)

% AM_SC_SIGNAL
% Generate DSB-SC modulated signal.

AM_SC = message .* carrier;

end
