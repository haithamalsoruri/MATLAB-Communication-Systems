function AM_LC = AM_LC_Signal(message,carrier,Ac)

% AM_LC_SIGNAL
% Generate conventional AM signal

AM_LC = (1 + message/Ac) .* carrier;

end