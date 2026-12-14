%{

clc;clear all ;close all ;clf
t=-10::10;
step=[zeros(1:10) , ones(1,10)];
    plot(t,step);


clc; clear all; close all; clf

t = -10:0.001:10;
step = (t >= 0);
subplot(3,3,1)
plot(t, step,'b','LineWidth',2);
xlabel('t');
ylabel('u(t)'); 
title(' Step Signal');
axis([-11,11 , -1,2]);%ضبط المحاور 

axis([-15,15 ,-1.5,1.5]);
%time shift 

subplot(3,3,2)
plot(t-5,2*step,'r');
xlabel('t-5');
ylabel('u(t-5)'); 
title('time shift for step Signal');
axis([-11,11 , -1,2]);%ضبط المحاور my
subplot(3,3,3)
plot(-t,step,'g','LineWidth',2);
xlabel('t');
ylabel('u(-t)'); 
title('time reverse for step Signal');
axis([-11,11 , -1,2]);%
%}
clc; clear all; close all; clf

t = -10:0.001:10;

% الأصل
step = (t >= 0);
subplot(3,3,1)
plot(t, step,'b','LineWidth',2);
title('Step Signal');
axis([-11,11 , -1,2]);

% الإزاحة
step_shift = (t-5 >= 0);
subplot(3,3,2)
plot(t, 2*step_shift,'r','LineWidth',2);
title('u(t-5)');

% الانعكاس
step_reverse = (-t >= 0);
subplot(3,3,3)
plot(t, step_reverse,'g','LineWidth',2);
title('u(-t)');
axis([-11,11 , -1,2]);

pulse=step-step_reverse;
figure 
plot(t,pulse);
