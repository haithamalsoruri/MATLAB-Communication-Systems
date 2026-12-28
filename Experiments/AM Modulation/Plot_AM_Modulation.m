
% =========================================
% AM MODULATION - PLOT
% =========================================

figure('Name','AM Modulation Analysis');

% 1. Message Signal - Time Domain
subplot(3,2,1);
plot(t,message_signal,'b','LineWidth',1.2);
grid on;
title('Message Signal - Time Domain');
xlabel('Time (s)');
ylabel('Amplitude');

% 2. Message Signal - Frequency Domain
subplot(3,2,2);
plot(F,abs(Xm),'b','LineWidth',1.2);
grid on;
title('Message Signal - Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

% 3. Carrier Signal - Time Domain
subplot(3,2,3);
plot(t,carrier_signal,'r','LineWidth',1.2);
grid on;
title('Carrier Signal - Time Domain');
xlabel('Time (s)');
ylabel('Amplitude');

% 4. Carrier Signal - Frequency Domain
subplot(3,2,4);
plot(F,abs(Xc),'r','LineWidth',1.2);
grid on;
title('Carrier Signal - Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

% Plot Modulated Signal
subplot(3,2,5);
plot(t,AM_signal,'Color',[0.10 0.35 0.85], ...
    'LineWidth',1.2);
grid on;
title('AM Signal with Envelope');
xlabel('Time (s)');
ylabel('Amplitude');

% 6. AM Modulated Signal - Frequency Domain
subplot(3,2,6);
plot(F,abs(FT_modulated),'k','LineWidth',1.2);
grid on;
title('AM Modulated Signal - Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

sgtitle('Amplitude Modulation (AM) Analysis');
figure
% 5. AM Modulated Signal - Time Domain
subplot(2,1,1);

% Calculate AM Envelope
upper_envelope = Ac*(1 + mu*message_signal/Am);
lower_envelope = -upper_envelope;

% Plot Modulated Signal
plot(t,AM_signal,'Color',[0.10 0.35 0.85], ...
    'LineWidth',1.2);
hold on;

% Plot Upper and Lower Envelopes
plot(t,upper_envelope,'Color',[0.95 0.35 0.15], ...
    'LineWidth',1.8);

plot(t,lower_envelope,'Color',[0.10 0.65 0.40], ...
    'LineWidth',1.8);

grid on;
title('AM Signal with Envelope');
xlabel('Time (s)');
ylabel('Amplitude');

legend('AM Signal','Upper Envelope', ...
    'Lower Envelope','Location','best');

hold off;


% 6. AM Modulated Signal - Frequency Domain
subplot(2,1,2);
plot(F,abs(FT_modulated),'k','LineWidth',1.2);
grid on;
title('AM Modulated Signal - Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('Magnitude');

sgtitle('Amplitude Modulation (AM) Analysis');
