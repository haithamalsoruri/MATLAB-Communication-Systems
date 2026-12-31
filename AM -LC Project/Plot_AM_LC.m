function Plot_AM_LC(t,message,carrier,AM_LC,...
                    F,FT_message,FT_carrier,FT_AM_LC,Ac)

figure('Name','AM-LC Modulation Analysis',...
       'NumberTitle','off');

%% Time Domain

subplot(2,3,1);

plot(t,message,'b','LineWidth',1.5);
grid on;
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');

subplot(2,3,2);

plot(t,carrier,'r','LineWidth',1);
grid on;
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude (V)');

subplot(2,3,3);

plot(t,AM_LC,'k','LineWidth',1);
hold on;
Envelope = Ac + message;

plot(t,Envelope,'m','LineWidth',1.5);
plot(t,-Envelope,'m','LineWidth',1.5);


grid on;
title('AM-LC Signal with Envelope');
xlabel('Time (s)');
ylabel('Amplitude (V)');
legend('AM-LC','Upper Envelope','Lower Envelope');

%% Frequency Domain

subplot(2,3,4);

plot(F,abs(FT_message),'b','LineWidth',1.5);
grid on;
title('Message Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

subplot(2,3,5);

plot(F,abs(FT_carrier),'r','LineWidth',1.5);
grid on;
title('Carrier Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

subplot(2,3,6);

plot(F,abs(FT_AM_LC),'k','LineWidth',1.5);
grid on;
title('AM-LC Spectrum');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

end