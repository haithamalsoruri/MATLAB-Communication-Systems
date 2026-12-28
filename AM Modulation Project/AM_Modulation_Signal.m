function AM_Signal=AM_Modulation_Signal(message , carrier ,MU,Am);

%inputs
% massage signal : Massage_Signal
% carrier signal :Carrier_Signal
%μ : Modulation sensitive
% Am : Amplitude of messages signal
A=message/Am;
A=(A.*MU)+1;
AM_Signal =A.*carrier ;
end