
clc;
clear;
close all;

% متجه الزمن.
t = -5:0.01:5;

% الفترة الزمنية للإشارة الدورية.
T = 2;

% عرض النبضة المستطيلة.
pulse_width = 0.5;

% إنشاء الإشارة المستطيلة الدورية.
y = periodic(@rect,t,T,pulse_width);

% رسم الإشارة.
plot(t,y,'LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Periodic Rectangular Signal');
