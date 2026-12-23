clc;
clear;
close all;

[t, Fs, N] = signal_parameters(-1, 1, 0.001);
A = 2;
f = 5;
phase = 0;
x = sin_signal(A, f, 0, t);
figure;

plot(t, x, 'LineWidth', 1.5);

grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Sine Signal');
