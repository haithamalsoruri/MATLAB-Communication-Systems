clc;
clear;
close all;

% Get project path
project_path = fileparts(mfilename('fullpath'));

% Add AM-LC Functions
addpath(fullfile(project_path,'Functions'));

% Add Main Project Functions
addpath(fullfile(project_path,'..','Functions'));

% Add Experiments folder
addpath(fullfile(project_path,'..','Experiments'));

%% Signal Parameters

first = input('Enter beginning of time interval: ');
last  = input('Enter end of time interval: ');
Ts    = input('Enter sampling time Ts: ');

[t,Fs,N] = signal_parameters(first,last,Ts);

%% Message and Carrier Parameters

Am = input('Enter Message Amplitude (Am): ');
Ac = input('Enter Carrier Amplitude (Ac): ');

Fm = input('Enter Message Frequency (Fm): ');
Fc = input('Enter Carrier Frequency (Fc): ');

phi_m = input('Enter Message Phase: ');
phi_c = input('Enter Carrier Phase: ');

%% Modulation Index

MU = Am/Ac;

fprintf('\n===== Modulation Index =====\n');
fprintf('Modulation Index = %.4f\n',MU);

if MU > 1
    warning('Overmodulation: MU is greater than 1');
elseif MU == 1
    disp('100%% Modulation');
else
    disp('Normal Modulation');
end

%% Generate Signals

message = Message_Signal(Am,Fm,t,phi_m);

carrier = Carrier_Signal(Ac,Fc,t,phi_c);

AM_LC = AM_LC_Signal(message,carrier,Ac);

%% Frequency Vector

F = -20:0.01:20;

%% Fourier Transform

FT_message = Fourier_Transform(message,t,F,Ts);

FT_carrier = Fourier_Transform(carrier,t,F,Ts);

FT_AM_LC = Fourier_Transform(AM_LC,t,F,Ts);

%% Plot Results

% سنضيف دالة الرسم في المرحلة التالية
Plot_AM_LC(t,message,carrier,AM_LC,...
           F,FT_message,FT_carrier,FT_AM_LC,Ac);


AM_LC_Analysis(Fm,Fc,Am,Ac);
R = 1;
[P_C,P_USB,P_LSB,P_Total] = AM_LC_Power(Am,Ac,R);
AM_LC_Efficiency(P_C,P_USB,P_LSB,P_Total);