%% Fourier Transform and Inverse Fourier Transform Experiment
% Generate three sinusoidal signals, combine them,
% apply Fourier Transform and reconstruct the original signal.

clc;
clear;
close all;

%% 1. Project Paths

projectPath = fullfile(matlabdrive,'MATLAB-Communication-Systems');
addpath(fullfile(projectPath,'Functions'));

%% 2. Signal Parameters

A = 1;

f1 = 5;
f2 = 10;
f3 = 20;

%% 3. Time Vector

Fs = 1000;
Ts = 1/Fs;

t = 0:Ts:1;

%% 4. Generate Sinusoidal Signals
x1 = A*sin(2*pi*f1*t);
x2 = A*sin(2*pi*f2*t);
x3 = A*sin(2*pi*f3*t);
%% 5. Combined Signal

x = x1 + x2 + x3;

%% 6. Plot Original Signals

figure;

subplot(4,1,1);
plot(t,x1);
title('Signal 1: 5 Hz');
ylabel('Amplitude');
grid on;

subplot(4,1,2);
plot(t,x2);
title('Signal 2: 10 Hz');
ylabel('Amplitude');
grid on;

subplot(4,1,3);
plot(t,x3);
title('Signal 3: 20 Hz');
ylabel('Amplitude');
grid on;

subplot(4,1,4);
plot(t,x);
title('Combined Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

%% 7. Forward Fourier Transform

f = -50:0.05:50;
df = 0.05;

X = my_fourier(x,t,f,Ts);

%% 8. Plot Magnitude Spectrum

figure;

plot(f,abs(X),'LineWidth',1.5);
title('Magnitude Spectrum');
xlabel('Frequency (Hz)');
ylabel('|X(f)|');
grid on;

%% 9. Inverse Fourier Transform

x_rec = my_inverse_fourier(X,f,t,df);

%% 10. Compare Original and Reconstructed Signals

figure;

plot(t,x,'b','LineWidth',1.5);
hold on;

plot(t,real(x_rec),'r--','LineWidth',1.5);

title('Original vs Reconstructed Signal');
xlabel('Time (s)');
ylabel('Amplitude');

legend('Original Signal','Reconstructed Signal');
grid on;
hold off;

%% 11. Reconstruction Error

Error = x - real(x_rec);

Max_Error = max(abs(Error));
RMSE = sqrt(mean(Error.^2));

fprintf('Maximum Absolute Error = %.6f\n',Max_Error);
fprintf('RMSE = %.6f\n',RMSE);