
%{
clc;clear all;close all ;clf

t=-10:0.001:10;
w=2*pi;
x=exp(j*w*t);

plot(t,x,'r','LineWidth ',2);
xlabel('t');
ylabel('x(t)');
title('complex exponential signal ');
grid on ;


% استخراج المحاور برمجياً
x_real = real(x); % هذا يمثل الكوزاين (المحور الأفقي)
x_imag = imag(x); % هذا يمثل الساين (المحور الرأسي)

% الرسم في المستوى المركب
plot(x_real, x_imag, 'r', 'LineWidth', 2);
xlabel('Real Part (Re)');     % تعديل المسميات لتطابق المفهوم
ylabel('Imaginary Part (Im)'); % تعديل المسميات لتطابق المفهوم
%}


clc; clear all; close all; clf;

% 1. تعريف المتغيرات والزمن
t = -10:0.001:10;   % مصفوفة الزمن بدقة عالية
w = 2*pi;           % التردد الزاوي (w0 = 2*pi)

% 2. توليد الإشارة الأسية المركبة
x = exp(j*w*t);

x_real = real(x); % هذا يمثل الكوزاين (المحور الأفقي)
x_imag = imag(x); % هذا يمثل الساين (المحور الرأسي)

% 3. الرسم في المستوى المركب (Complex Plane)
% نمرر الإشارة x مباشرة بدون t ليقوم الماتلاب تلقائياً بوضع Real في X و Imaginary في Y
subplot(1,3,1)
plot(x, 'r', 'LineWidth', 2);

% 4. تحسينات الرسم والهندسة
axis equal;         % أمر جوهري لجعل أبعاد المحاور متساوية لتظهر الدائرة بشكل دائري دقيق وليس بيضاوي
grid on;            % تشغيل الشبكة لتسهيل القراءة
xlim([-1.5 1.5]);   % تحديد حدود المحور الأفقي لرؤية الدائرة بوضوح
ylim([-1.5 1.5]);   % تحديد حدود المحور الرأسي لرؤية الدائرة بوضوح

% 5. تسمية المحاور والعنوان بناءً على المفهوم الجديد
xlabel('Real Part (Re)');                 % المحور الأفقي يمثل الجزء الحقيقي
ylabel('Imaginary Part (Im)');            % المحور الرأسي يمثل الجزء التخيلي
title('Complex Exponential Signal in Complex Plane'); 

subplot(1,3,2);
plot(t,x_real,'b','LineWidth ',2);
xlabel('t')
ylabel('real_part cos(t)');
title('real part cos (wt)');


subplot(1,3,3);
plot(t,x_imag,'b','LineWidth ',2);
xlabel('t')
ylabel('imag_part sin(t)');
title('imaginary part sin (wt)');





