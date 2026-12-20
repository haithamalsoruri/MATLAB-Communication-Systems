clc;
clear;

t = 0:0.001:1;

x = 2*cos(2*pi*10*t);

P = signal_power(x,t);

fprintf('Calculated Power = %.6f\n',P);
fprintf('Theoretical Power = %.6f\n',2);