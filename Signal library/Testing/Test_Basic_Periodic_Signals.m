
clc;
clear;
close all;

t = -10:0.01:10;

% الإشارة المستطيلة.
x_rect = rect(t,2);

% الإشارة المثلثية.
x_tri = tri(t,2);

% الإشارة المستطيلة الدورية.
x_periodic = periodic(@rect,t,4,2);

% الإشارة المثلثية الدورية.
x_tri_periodic = periodic(@tri,t,4,2);

figure;

subplot(2,2,1);
plot(t,x_rect);
grid on;
title('Rectangular Signal');

subplot(2,2,2);
plot(t,x_tri);
grid on;
title('Triangular Signal');

subplot(2,2,3);
plot(t,x_periodic);
grid on;
title('Periodic Rectangular Signal');

subplot(2,2,4);
plot(t,x_tri_periodic);
grid on;
title('Periodic Triangular Signal');
