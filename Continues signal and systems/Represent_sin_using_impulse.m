%% 1. تعريف الإعدادات الأساسية وزمن المحاكاة
clear; clc; close all;

Fs = 1000;                  % تردد أخذ العينات العالي جداً (لتمثيل الإشارة المستمرة)
t = 0 : 1/Fs : 4;           % إشارة مستمرة ممتدة من 0 إلى 4 ثوانٍ

%% 2. إنشاء الإشارة الأصلية x(t)
% سنختار إشارة الجيب (Sinusoidal Wave) كما اقترحت
f_signal = 0.5;             % تردد الموجة (نصف دورة في الثانية)
x = sin(2 * pi * f_signal * t);

%% 3. تطبيق الخوارزمية (إنشاء سلسلة الـ Impulses بعرض Delta)
delta = 0.2;                % عرض النبضة المستطيلة (جرب تصغيره وتكبيره لرؤية الفرق)

% لتوليد الإشارة التقريبية x_hat:
% نقوم بتقريب أزمنة t إلى أقرب مضاعف لـ delta لأسفل (Step-like behavior)
t_quantized = floor(t / delta) * delta;

% الآن، قيمة الإشارة x_hat عند أي لحظة t ستأخذ قيمة الإشارة الأصلية x عند الزمن المقرب
x_hat = sin(2 * pi * f_signal * t_quantized);

%% 4. الرسم البياني للمقارنة (Visualization)
figure('Color', 'w');

% رسم الإشارة الأصلية المستمرة
plot(t, x, 'b-', 'LineWidth', 2.5); 
hold on;

% رسم الإشارة التقريبية الناتجة عن المستطيلات (Shifted scaled impulses)
plot(t, x_hat, 'r--', 'LineWidth', 2);

% رسم خطوط عمودية لتوضيح حدود النبضات (مثل الرسمة في الصورة تماماً)
t_impulses = 0 : delta : 4;
x_impulses = sin(2 * pi * f_signal * t_impulses);
stem(t_impulses, x_impulses, 'k', 'LineWidth', 1.5, 'MarkerFaceColor', 'k');

%% 5. جماليات الرسم
grid on;
legend('الإشارة الأصلية x(t)', ['التقريب بالنبضات \hat{x}(t) (\Delta = ' num2str(delta) ')'], 'قيم الـ Impulses اللحظية');
title('تمثيل الإشارة المستمرة كنبضات مستطيلة مشفتة ومقاسة');
xlabel('الزمن (ثواني) t');
ylabel('السعة (Amplitude)');
axis([0 4 -1.2 1.2]);
