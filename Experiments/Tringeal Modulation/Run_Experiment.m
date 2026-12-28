clc;
clear;
close all;

% Add Experiments folder to MATLAB Path
addpath('/MATLAB Drive/MATLAB-Communication-Systems/Experiments');

% Create signal parameters
first = input('ادخل بداية الفترة الزمنية: ');
last  = input('ادخل نهاية الفترة الزمنية: ');
dt    = input('ادخل معدل اخذ العينات: ');

% Calling signal parameters function
[t,Fs,N] = signal_parameters(first,last,dt);

 %Create Message signal
Width_tri = input('Enter triangular pulse half-width: ');
Period = input('Enter periodic signal period: ');
message_signal = periodic(@tri,t,Period,Width_tri);

  %create Carrier signal
  %% 2. Frequency Parameters

%fc =input('Enter the Carrier Frequency :');
F = -50:0.1:50;
  A=input('للاشارة الحامله Amplitude ادخل الـ');
fc=input('ادخل تردد الاشارة الحامله ');
phi=input('ادخل طور الاشارة الحامله ');
%استدعاء دالة توليد الاشارة الحامل
  carrier_Signal=Carrier(A,t,fc,phi);

  %create modulated signal
  modulated_signal=Modulated_Signal(message_signal,carrier_Signal);

  %%Calculated Frequency domain
  F = -50:0.1:50;
  Xm=FT_massage(message_signal,t,F,dt);
  Xc=FT_carrier(carrier_Signal,t,F,dt);
 FT_modulated = my_fourier(modulated_signal,t,F,dt);

%Plot Results

Periodic_Triangular_Modulation;