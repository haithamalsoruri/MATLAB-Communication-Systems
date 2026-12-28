%% Parameters
Am = 1;
fm = 5;

Ac = 4;
fc = 50;

Fs = 5000;
Ts = 1/Fs;

t = 0:Ts:0.6;

%% Message Signal
message = Am*cos(2*pi*fm*t);

%% Carrier Signal
carrier = Ac*cos(2*pi*fc*t);

%% Plot
figure;

subplot(2,1,1);
plot(t,message);
grid on;
title('Message Signal');
xlabel('Time (s)');
ylabel('Amplitude');

subplot(2,1,2);
plot(t,carrier);
grid on;
title('Carrier Signal');
xlabel('Time (s)');
ylabel('Amplitude');