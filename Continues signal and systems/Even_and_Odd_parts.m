clc; clear all; close all;

% 1. تعريف محور الزمن (يحتوي على 11 عنصراً)
t = -5:0.01:5;

% 2. توليد الإشارة المربعة باستخدام الشروط المنطقية
% الشرط يعني: اجعل القيمة 1 عندما تكون t أكبر من أو تساوي -1 وأصغر من أو تساوي 1
rect = (t >= -1) & (t <= 2);

% 3. الرسم
subplot(3,2,1)
plot(t, rect, 'b', 'LineWidth', 2); % تم إضافة 'o-' لتوضيح النقاط المنفصلة
grid on;
ylim([-0.5 1.5]); % لضبط حدود المحور الصادي لرؤية الإشارة بوضوح
xlabel('Time (t)');
ylabel('X(t)');
title('Rectangular Pulse');

%time reversal 
reversal=(t>=-2) & (t<=1);
subplot(3,2,3);
plot(t,reversal,'r','LineWidth',2);
ylim([-0.5 1.5]);
grid on ;
xlabel('Time (t)');
ylabel('X(-t)');
title('reversal time for Rectangular Pulse');


%even parts 
%Xe(t)=x(t)+x(-t)/2
even_parts =((rect+reversal)/2);
subplot(3,2,2)
plot(t,even_parts,'g','LineWidth',2);
ylim([-0.5 1.5]);
grid on ;
xlabel('Time (t)');
ylabel('Xe(t)= X(t) + X(-t)');
title(' Even parts ');


%Odd parts 
%Xo(t)=x(t)-x(-t)

odd_parts=((rect-reversal)/2);
subplot (3,2,4)
plot(t,odd_parts,'m','LineWidth', 2);
ylim([-0.5 1.5]);
grid on ;
xlabel('Time (t)');
ylabel('Xe(t)= X(t) - X(-t)');
title(' odd parts ');

