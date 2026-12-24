%% Modulation Experiment
% Main script for generating and analyzing signals.

clear;
clc;
close all;

%% 1. Time Parameters

Ts = 0.01;

[t, Fs, N] = signal_parameters(-10, 10, Ts);

%% 2. Frequency Parameters

fc = 2;
F = -50:0.1:50;

%% 3. Generate Carrier Signal

A = 2;
phi = 0;

carrier = Carrier(t,A,fc,phi);

%% 4. Generate Message Signal

T = 2;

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