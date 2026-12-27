
%% Test Plot - Periodic Triangular Modulation

clc;
close all;

figure('Name','Periodic Triangular Modulation');

%% 1. Message Signal

subplot(3,2,1);

plot(t, message_signal, 'b', 'LineWidth', 1.5);

grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Message Signal');


%% 2. Message Spectrum

subplot(3,2,2);

plot(F, abs(Xm), 'b', 'LineWidth', 1.2);

grid on;
xlabel('Frequency (Hz)');
ylabel('|Xm(f)|');
title('Message Spectrum');


%% 3. Carrier Signal

subplot(3,2,3);

plot(t, carrier_Signal, 'r', 'LineWidth', 1);

grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Carrier Signal');


%% 4. Carrier Spectrum

subplot(3,2,4);

plot(F, abs(Xc), 'r', 'LineWidth', 1.2);

grid on;
xlabel('Frequency (Hz)');
ylabel('|Xc(f)|');
title('Carrier Spectrum');


%% 5. Modulated Signal with Envelopes

subplot(3,2,5);

% Calculate upper and lower envelopes
Upper_Envelope = A * abs(message_signal);
Lower_Envelope = -A * abs(message_signal);

% Draw shaded envelope region
fill([t, fliplr(t)], ...
     [Upper_Envelope, fliplr(Lower_Envelope)], ...
     [0.8 0.9 1], ...
     'EdgeColor', 'none', ...
     'FaceAlpha', 0.45);

hold on;

% Modulated signal
plot(t, modulated_signal, 'k', 'LineWidth', 0.8);

% Upper envelope
plot(t, Upper_Envelope, 'r', 'LineWidth', 1.8);

% Lower envelope
plot(t, Lower_Envelope, 'b', 'LineWidth', 1.8);

grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Modulated Signal with Envelopes');

legend('Envelope Region', ...
       'Modulated Signal', ...
       'Upper Envelope', ...
       'Lower Envelope', ...
       'Location', 'best');

hold off;


%% 6. Modulated Spectrum

subplot(3,2,6);

plot(F, abs(FT_modulated), 'k', 'LineWidth', 1.2);

grid on;
xlabel('Frequency (Hz)');
ylabel('|Xs(f)|');
title('Modulated Spectrum');
