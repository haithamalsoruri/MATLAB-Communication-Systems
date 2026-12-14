clc; clear all; close all; clf;

% 1. تعريف المتغيرات والزمن
t = -10:0.001:10;   % مصفوفة الزمن بدقة عالية
w = 2*pi;           % التردد الزاوي (w0 = 2*pi)

% 2. توليد الإشارة الأسية المركبة واستخراج مركباتها
x = exp(j*w*t);
x_real = real(x);   % تمثل الكوزاين
x_imag = imag(x);   % تمثل الساين

% --- اللوحة الأولى: المستوى المركب ---
subplot(3,3,1)
plot(x, 'r', 'LineWidth', 2);
axis equal;         
grid on;            
xlim([-1.5 1.5]);   
ylim([-1.5 1.5]);   
xlabel('Real Part (Re)');                 
ylabel('Imaginary Part (Im)');            
title('Complex Plane (The Circle)'); 

% --- اللوحة الثانية: الجزء الحقيقي عبر الزمن ---
subplot(3,3,2);
plot(t, x_real, 'b', 'LineWidth', 2);
grid on;
xlim([0 3]);        % رؤية أول 3 ثوانٍ فقط بوضوح (3 دورات)
ylim([-1.2 1.2]);   % ترك مساحة مريحة أعلى وأسفل الموجة
xlabel('Time (t)')
ylabel('Real Part: cos(\omega_0 t)');
title('Real Component');

% --- اللوحة الثالثة: الجزء التخيلي عبر الزمن ---
subplot(3,3,3);
plot(t, x_imag, 'g', 'LineWidth', 2); % تلوينها بالأخضر للتمييز
grid on;
xlim([0 3]);        % رؤية أول 3 ثوانٍ فقط بوضوح
ylim([-1.2 1.2]);   
xlabel('Time (t)')
ylabel('Imag Part: sin(\omega_0 t)');
title('Imaginary Component');
