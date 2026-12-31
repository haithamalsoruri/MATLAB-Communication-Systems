
function Plot_AM_SC(t,message,carrier,AM_SC,...
                    F,FT_message,FT_carrier,FT_AM_SC)

% PLOT_AM_SC
% Plot AM-SC signals in time and frequency domains.

figure('Name','AM-SC Modulation',...
       'NumberTitle','off');

% First Row: Time Domain

subplot(2,3,1);

plot(t,message,'b','LineWidth',1.2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Message Signal');


subplot(2,3,2);

plot(t,carrier,'r','LineWidth',1.2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('Carrier Signal');


subplot(2,3,3);

plot(t,AM_SC,'k','LineWidth',1.2);
grid on;
xlabel('Time (s)');
ylabel('Amplitude (V)');
title('AM-SC Signal');


% Second Row: Frequency Domain

subplot(2,3,4);

plot(F,abs(FT_message),'b','LineWidth',1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Message Spectrum');


subplot(2,3,5);

plot(F,abs(FT_carrier),'r','LineWidth',1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Carrier Spectrum');


subplot(2,3,6);

plot(F,abs(FT_AM_SC),'k','LineWidth',1.2);
grid on;
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('AM-SC Spectrum');

end
