clc;
clear;
close all;

% إنشاء الإشارة
Ts = 0.001;
t = 0:Ts:1;

x = sin(2*pi*10*t);

% تحديد الترددات
f = -50:0.1:50;

% استدعاء الدالة
X = my_fourier(x,t,f,Ts);
% رسم الطيف
spectrum(f,X);