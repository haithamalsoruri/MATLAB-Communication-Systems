%impulse signal 
clc;clear all ;close all ;

n = -10:1:10; % تحديد نطاق الزمن من -10 إلى 10
imp = [zeros(1,10), 1, zeros(1,10)]; % توليد الأصفار والنبضة
%{
تعتمد الفكرة على بناء مصفوفة تحتوي على أصفار، ثم وضع القيمة 1 في المنتصف (عند الصفر المحدد)
%}
plot(n, imp,'r','LineWidth',2);
xlabel('Time');
ylabel('Amplitude'); 
title('Impulse Signal');
axis([-15,15 , -1,2]);%ضبط المحاور 

%step signal;
%{
لتوليد الإشارة القياسية u(t) يتم دمج مصفوفة أصفار للقيم السالبة ومصفوفة آحاد للقيم الموجبة
%}
step=[zeros(1,10),ones(1,11)];
figure 
plot(n,step,'b','LineWidth',2);
axis([-15,15 , -1,2]);%ضبط المحاور 