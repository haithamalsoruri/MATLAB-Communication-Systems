
clc
clear all ;
close all ;

t = -1:0.01:3;

x = zeros(size(t));

x(t>=0 & t<=1) = 1;
x(t>1 & t<=2) = 2 - t(t>1 & t<=2);

z = 5*x;
figure

subplot(3,1,1)
plot(t,x,'LineWidth',2)
grid on
title('x(t)')

subplot(3,1,3)
plot(t,z,'LineWidth',2)
grid on
title('z(t)=5*x(t)')