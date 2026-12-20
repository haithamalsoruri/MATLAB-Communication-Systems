
clc;
clear;
close all;

% إنشاء متجه الزمن.
t = -5:0.001:5;

% توليد إشارة أسية متناقصة.
x_exp = exp_signal(1,-0.5,t);

% توليد إشارة أسية مركبة.
x_complex = complex_exp(1,-0.2,2*pi*2,t);

% توليد إشارة غاوسية.
x_gaussian = gaussian(1,1,t);

% حساب طاقة الإشارة الغاوسية.
E = signal_energy(t,x_gaussian);

% عرض قيمة الطاقة.
fprintf('Gaussian Signal Energy = %.6f\n',E);

% رسم النتائج.
figure;

subplot(2,2,1);
plot(t,x_exp);
grid on;
title('Exponential Signal');

subplot(2,2,2);
plot(t,real(x_complex));
grid on;
title('Real Part of Complex Exponential');

subplot(2,2,3);
plot(t,imag(x_complex));
grid on;
title('Imaginary Part of Complex Exponential');

subplot(2,2,4);
plot(t,x_gaussian);
grid on;
title('Gaussian Signal');
