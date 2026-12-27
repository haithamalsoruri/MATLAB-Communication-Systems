%% Modulation Experiment
% Main script for generating and analyzing signals.

clear;
clc;
close all;

%% 1. Time Parameters

%Ts = 0.01;
Ts=input('Enter Sampling Period :');
%{
first : بداية المجال الزمني
%   last  : نهاية المجال الزمني
%   dt    : الفترة الزمنية بين العينات
%}
first=input('Enter the start of the time range :');
last=input('Enter the End of the time range :');

[t, Fs, N] = signal_parameters(first, last, Ts);

%% 2. Frequency Parameters

fc =input('Enter the Carrier Frequency :');
F = -50:0.1:50;

%% 3. Generate Carrier Signal

A =input('Enter The Amplitude Value for carrier Signal :');
phi = input('Enter The phase Value for carrier Signal :');

carrier = Carrier(t,A,fc,phi);

%% 4. Generate Message Signal

T =input('Enter the pulse width:');

massage = Massage(t,T);

%% 5. Generate Modulated Signal

modulated = Modulated_Signal(massage,carrier);

%% 6. Fourier Transform

FT_carrier_result = FT_carrier(carrier,t,F,Ts);
FT_massage_result = FT_massage(massage,t,F,Ts);

FT_carrier = FT_carrier_result;
FT_massage = FT_massage_result;

FT_modulated = my_fourier(modulated,t,F,Ts);

%% 7. Plot Results

Test_plot;