
clc;
clear;
close all;

% إنشاء متجه الزمن.
t = -5:0.01:5;

% الإشارة الأصلية.
x = exp(-t.^2);

% التحويلات الزمنية.
x_reverse = exp(-(timeReverse(t)).^2);
x_shift = exp(-(timeshift(t,2)).^2);
x_scale = exp(-(timescale(t,2)).^2);
x_fold_shift = exp(-(time_fold_shift(t,2)).^2);

% رسم الإشارات للمقارنة.
figure;

subplot(3,2,1);
plot(t,x);
grid on;
title('Original Signal');

subplot(3,2,2);
plot(t,x_reverse);
grid on;
title('Time Reversal');

subplot(3,2,3);
plot(t,x_shift);
grid on;
title('Time Shift');

subplot(3,2,4);
plot(t,x_scale);
grid on;
title('Time Scaling');

subplot(3,2,5);
plot(t,x_fold_shift);
grid on;
title('Time Fold and Shift');
