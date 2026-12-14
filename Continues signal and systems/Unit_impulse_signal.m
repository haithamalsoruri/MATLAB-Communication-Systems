clc; clear all; close all;

dt = 0.001;
width = 0.5;
t = -1:dt:1;

%% الجزء الأول: النبضة التقريبية (المستطيل)
condition = (t >= 0) & (t <= width); 
unit_impulse = condition * (1 / width); 

subplot(1,2,1);
plot(t, unit_impulse, 'b', 'LineWidth', 2);
axis([-1.5, 1.5, -0.5, 2.5]); % تم تعديل أبعاد المحاور لتناسب العرض الجديد
xlabel('t');
ylabel('\delta_\Delta(t)');
title('Approximation Pulse (\Delta = 0.5)');
grid on;

%% الجزء الثاني: النبضة المثالية (السهم عند الصفر)
% الشرط المنطقي: عند الصفر تماماً
ideal_condition = (t == 0); 

% نحدد الارتفاع بـ 1 ليمثل المساحة (الوزن) في الرسم البياني
ideal_impulse = ideal_condition * 1; 

subplot(1,2,2);
% استخدام stem لرسم السهم بدلاً من plot
stem(0, 1, '^r', 'LineWidth', 2, 'MarkerFaceColor', 'r'); 

axis([-1.5, 1.5, -0.5, 2.5]);
xlabel('t');
ylabel('\delta(t)');
title('Ideal Unit Impulse \delta(t)');
grid on;
