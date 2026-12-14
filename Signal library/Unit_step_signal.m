clc;clear all ;close all

t = -5:0.01:5;

x = ustep(t);

plot(t,x)
axis([-5,5,-1,1.5]);
grid on