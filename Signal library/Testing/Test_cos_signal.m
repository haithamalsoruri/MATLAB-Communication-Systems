clc;
clear;
close all;

A = 2;
f = 10;
phi = 0;
t = 0:0.001:1;

y = cos_signal(A,f,phi,t);

plot(t,y,'LineWidth',2);
xlabel('Time (s)');
ylabel('Amplitude');
title('Cosine Signal');
grid on;

help cos_signal