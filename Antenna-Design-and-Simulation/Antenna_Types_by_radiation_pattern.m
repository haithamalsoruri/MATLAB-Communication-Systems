% MATLAB Script to Plot Antenna Radiation Patterns 
% Based on GSM Lecture: Isotropic, Omni-directional, and Directional

theta = linspace(0, 2*pi, 1000); % الزوايا من 0 إلى 360 درجة

% 1. Isotropic Pattern (نمط متماثل - كرة نظرية)
% الإشعاع متساوي في جميع الاتجاهات (قيمة ثابتة)
isotropic = ones(size(theta));

% 2. Omni-directional Pattern (نمط شامل - شكل الدونات في المسقط الأفقي)
% في المسقط الأفقي (Horizontal) يظهر كدائرة كاملة
omni_horizontal = ones(size(theta)); 
% ملاحظة: في المسقط الرأسي يظهر كشكل (8) أو دونات، سنرسم المسقط الأفقي الشائع
 
% 3. Directional Pattern (نمط موجه - يحتوي على Main, Side, and Back Lobs)
% تمثيل رياضي لنمط موجه بعرض حزمة 60 درجة تقريباً مع وجود فصوص ثانوية
directional = abs(cos(theta*1).^10) + 0.15*abs(sin(theta*3)) + 0.05;

% --- الرسم الجرافيكي ---
figure('Name', 'Antenna Radiation Patterns', 'Color', 'w');

% رسم النمط المتماثل (Isotropic)
subplot(1,3,1);
polarplot(theta, isotropic, 'LineWidth', 2, 'Color', 'r');
title('Isotropic (Theoretical)');
ax1 = gca; ax1.ThetaZeroLocation = 'top';

% رسم النمط الشامل (Omni-directional)
subplot(1,3,2);
polarplot(theta, omni_horizontal, 'LineWidth', 2, 'Color', 'b');
title('Omni-directional (Horizontal)');
ax2 = gca; ax2.ThetaZeroLocation = 'top';

% رسم النمط الموجه (Directional)
subplot(1,3,3);
polarplot(theta, directional, 'LineWidth', 2, 'Color', 'g');
title('Directional (Sector Antenna)');
ax3 = gca; ax3.ThetaZeroLocation = 'top';

% إضافة تنبيهات توضيحية
sgtitle('Antenna Radiation Patterns - المحاضرة التاسعة GSM');
