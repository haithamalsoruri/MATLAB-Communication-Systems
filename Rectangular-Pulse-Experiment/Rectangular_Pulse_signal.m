clc;
clear;
close all;

%% 1. PROJECT CONFIGURATION

projectPath = fullfile(matlabdrive, ...
    'MATLAB-Communication-Systems');

experimentPath = fullfile(projectPath, ...
    'Rectangular-Pulse-Experiment');

functionsPath = fullfile(projectPath,'Functions');

addpath(functionsPath);
addpath(fullfile(projectPath,'Signal library'));


%% 2. RECTANGULAR PULSE GENERATION

t = -5:0.01:5;

T = 4;

x = rect(t,T);

Ts = 0.01;


%% 3. ORIGINAL SIGNAL PLOT

figure(1);

plot(t,x,'LineWidth',2);

grid on;

xlabel('Time (s)');
ylabel('Amplitude');

title('Rectangular Pulse Signal');


%% 4. FORWARD FOURIER TRANSFORM

f = -5:0.05:5;

df = 0.05;

X = my_fourier(x,t,f,Ts);


%% 5. MAGNITUDE SPECTRUM

figure(2);

plot(f,abs(X),'LineWidth',2);

grid on;

xlabel('Frequency (Hz)');
ylabel('|X(f)|');

title('Magnitude Spectrum of Rectangular Pulse');


%% 6. INVERSE FOURIER TRANSFORM

x_rec = my_inverse_fourier(X,f,t,df);


%% 7. SIGNAL RECONSTRUCTION

figure(3);

plot(t,x,'b','LineWidth',2);

hold on;

plot(t,real(x_rec),'r--','LineWidth',1.5);

grid on;

xlabel('Time (s)');
ylabel('Amplitude');

title('Original and Reconstructed Signals');

legend('Original Signal','Reconstructed Signal');


%% 8. ERROR MEASUREMENTS

Error = x - real(x_rec);

Max_Error = max(abs(Error));

RMSE = sqrt(mean(Error.^2));


%% 9. DISPLAY RESULTS

fprintf('\n===== RECTANGULAR PULSE RESULTS =====\n');

fprintf('Pulse Width = %.2f s\n',T);

fprintf('Sampling Interval = %.4f s\n',Ts);

fprintf('Frequency Resolution = %.4f Hz\n',df);

fprintf('Maximum Absolute Error = %.6f\n',Max_Error);

fprintf('RMSE = %.6f\n',RMSE);