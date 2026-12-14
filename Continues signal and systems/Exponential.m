% 1. تعريف النطاق الزمني (المحور السيني)
t = -3:0.01:3; 

% 2. تعريف الدوال الأسية
f_t = 2.^t;   
h_t = 2.^(-t); 

% 3. إنشاء الشكل وإعداد الرسم
figure;
hold on; 

% رسم الدوال بخط سميك يناسب التكبير الجديد (LineWidth = 3)
plot(t, h_t, 'Color', [0.9 0.4 0.1], 'LineWidth', 3); 
plot(t, f_t, 'Color', [0.0 0.2 0.4], 'LineWidth', 3); 

% رسم خط المحاذاة الأفقي (y = 0)
yline(0, '--', 'Color', [0.2 0.6 0.7], 'LineWidth', 2);

% 4. تنسيق المحاور وتكبير الخطوط بشكل ملحوظ
grid on;
ax = gca;
ax.XAxisLocation = 'origin'; 
ax.YAxisLocation = 'origin'; 

% 🌟 تكبير خط أرقام المحاور (Ticks) إلى حجم 16 وبخط عريض
ax.FontSize = 16; 
ax.FontWeight = 'bold';

% تحديد مدى المحاور لترك مساحة كافية للخط الكبير
axis([-3.5 3.5 -1.5 7.5]); 

% 🌟 إضافة المسميات النصية للدوال بحجم خط كبير (FontSize = 16)
text(1.2, 4.0, 'f(t) = 2^{t}', 'Color', [0.0 0.2 0.4], 'FontSize', 16, 'FontWeight', 'bold');
text(-3.0, 4.0, 'h(t) = 2^{-t}', 'Color', [0.9 0.4 0.1], 'FontSize', 16, 'FontWeight', 'bold');
text(1.8, 0.5, 'y = 0', 'Color', [0.2 0.6 0.7], 'FontSize', 16, 'FontWeight', 'bold');

% 🌟 تسمية المحاور الأساسية بحجم خط أكبر (FontSize = 18) لتتميز
xlabel('t', 'FontSize', 18, 'FontWeight', 'bold', 'HorizontalAlignment', 'right');
ylabel('y', 'FontSize', 18, 'FontWeight', 'bold', 'VerticalAlignment', 'top');

hold off;
