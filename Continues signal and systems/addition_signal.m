clc;
clear;
close all;

t = -1:0.01:3;    % محور الزمن الموحد

% x(t)
x = zeros(size(t));

x(t>=0 & t<=1) = 1;
x(t>1 & t<=2) = 2 - t(t>1 & t<=2);

% y(t)
y = zeros(size(t));
y(t>=0 & t<=1) = 1;

% z(t)=x(t)+y(t)
z = x + y;

figure

subplot(3,1,1)
plot(t,x,'LineWidth',2)
grid on
title('x(t)')

subplot(3,1,2)
plot(t,y,'LineWidth',2)
grid on
title('y(t)')

subplot(3,1,3)
plot(t,z,'LineWidth',2)
grid on
title('z(t)=x(t)+y(t)')

