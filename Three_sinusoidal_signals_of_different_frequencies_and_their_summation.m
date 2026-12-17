
% Signal parameters
A = 1;

f1 = 5;
f2 = 10;
f3 = 20;

% Time vector
Fs = 1000;
t = 0:1/Fs:1;

% Generate signals
x1 = A*sin(2*pi*f1*t);
x2 = A*sin(2*pi*f2*t);
x3 = A*sin(2*pi*f3*t);

% Combined signal
x = x1 + x2 + x3;

% Plot signals
figure;

subplot(4,1,1);
plot(t,x1);
title('Signal 1: 5 Hz');
grid on;

subplot(4,1,2);
plot(t,x2);
title('Signal 2: 10 Hz');
grid on;

subplot(4,1,3);
plot(t,x3);
title('Signal 3: 20 Hz');
grid on;

subplot(4,1,4);
plot(t,x);
title('Combined Signal');
xlabel('Time (s)');
grid on;
