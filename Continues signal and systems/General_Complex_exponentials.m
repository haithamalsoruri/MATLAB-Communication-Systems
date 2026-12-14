clc; clear all; close all;

% تضييق مدى الزمن لتجنب الأرقام الفلكية الناتجة عن الأسس
t = -3:0.005:3; 
w = 2 * pi * 1.5; % تردد الموجة الجيبية (1.5 هرتز)

%% 1. عندما تكون r > 0 (Growing Sinusoidal)
r1 = 1; 
x1 = exp((r1 + 1i*w) * t);

real_part1 = real(x1);
imag_part1 = imag(x1);

figure('Name', 'Growing Sinusoidal (r > 0)');

% الجزء الحقيقي
subplot(1,2,1);
plot(t, real_part1, 'g', 'LineWidth', 2); hold on;
plot(t, exp(r1*t), '--k', t, -exp(r1*t), '--k'); 
xlabel('t'); ylabel('x(t)');
title('Real Part (r > 0)');
grid on;
% ضبط المحاور: التركيز على منطقة التغير ووضع حدود رؤية مناسبة
xlim([-3, 3]);
ylim([-25, 25]); 

% الجزء التخيلي
subplot(1,2,2);
plot(t, imag_part1, 'r', 'LineWidth', 2); hold on;
plot(t, exp(r1*t), '--k', t, -exp(r1*t), '--k');
xlabel('t'); ylabel('x(t)');
title('Imaginary Part (r > 0)');
grid on;
xlim([-3, 3]);
ylim([-25, 25]);

%% 2. عندما تكون r < 0 (Decaying Sinusoidal)
r2 = -1; 
x2 = exp((r2 + 1i*w) * t);

real_part2 = real(x2);
imag_part2 = imag(x2);

figure('Name', 'Decaying Sinusoidal (r < 0)');

% الجزء الحقيقي
subplot(1,2,1);
plot(t, real_part2, 'g', 'LineWidth', 2); hold on;
plot(t, exp(r2*t), '--k', t, -exp(r2*t), '--k'); 
xlabel('t'); ylabel('x(t)');
title('Real Part (r < 0)');
grid on;
xlim([-3, 3]);
ylim([-25, 25]);

% الجزء التخيلي
subplot(1,2,2);
plot(t, imag_part2, 'r', 'LineWidth', 2); hold on;
plot(t, exp(r2*t), '--k', t, -exp(r2*t), '--k');
xlabel('t'); ylabel('x(t)');
title('Imaginary Part (r < 0)');
grid on;
xlim([-3, 3]);
ylim([-25, 25]);
