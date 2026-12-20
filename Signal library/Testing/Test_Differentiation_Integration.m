
clc;
clear;
close all;

% إنشاء متجه الزمن.
t = 0:0.001:2*pi;

% توليد إشارة جيبية.
x = sin(t);

% حساب المشتقة.
dx = differentiate(t,x);

% حساب التكامل التراكمي.
ix = integrate_signal(t,x);

% حساب متوسط القدرة.
P = signal_power(x,t);

% توليد إشارة جيب التمام.
xc = cos_signal(1,1,0,t);

% عرض النتائج.
fprintf('Average Power = %.6f\n',P);

% رسم النتائج.
figure;

subplot(2,2,1);
plot(t,x);
grid on;
title('Original Signal');

subplot(2,2,2);
plot(t,dx);
grid on;
title('Numerical Derivative');

subplot(2,2,3);
plot(t,ix);
grid on;
title('Cumulative Integral');

subplot(2,2,4);
plot(t,xc);
grid on;
title('Cosine Signal');
