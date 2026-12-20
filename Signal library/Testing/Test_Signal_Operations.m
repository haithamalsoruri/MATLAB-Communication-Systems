
clc;
clear;
close all;

% إنشاء متجه الزمن.
t = 0:0.001:1;

% إنشاء الإشارة الأولى.
x1 = sin(2*pi*5*t);

% إنشاء الإشارة الثانية.
x2 = cos(2*pi*5*t);

% تغيير سعة الإشارة الأولى.
y_scale = amplitude_scale(x1,2);

% جمع الإشارتين.
y_add = signal_add(x1,x2);

% طرح الإشارتين.
y_subtract = signal_subtract(x1,x2);

% ضرب الإشارتين.
y_multiply = signal_multiply(x1,x2);

% رسم النتائج.
figure;

subplot(3,2,1);
plot(t,x1);
grid on;
title('Signal 1');

subplot(3,2,2);
plot(t,y_scale);
grid on;
title('Amplitude Scaling');

subplot(3,2,3);
plot(t,y_add);
grid on;
title('Signal Addition');

subplot(3,2,4);
plot(t,y_subtract);
grid on;
title('Signal Subtraction');

subplot(3,2,5);
plot(t,y_multiply);
grid on;
title('Signal Multiplication');
