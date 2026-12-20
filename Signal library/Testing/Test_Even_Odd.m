
clc;
clear;
close all;

% إنشاء مجال زمني متناظر حول الصفر.
t = -5:0.01:5;

%% اختبار الإشارة الزوجية

% إنشاء إشارة جيب التمام.
x_even = cos(t);

% استخراج المركبة الزوجية.
xe = even_part(x_even,t);

% استخراج المركبة الفردية.
xo = odd_part(x_even,t);

% اختبار الزوجية والفردية.
is_even = even_cheack(x_even,t);
is_odd = odd_cheack(x_even,t);

fprintf('===== Even Signal Test =====\n');
fprintf('Even test = %d\n',is_even);
fprintf('Odd test  = %d\n',is_odd);

%% اختبار الإشارة الفردية

% إنشاء إشارة الجيب.
x_odd = sin(t);

% اختبار الزوجية والفردية.
is_even_2 = even_cheack(x_odd,t);
is_odd_2 = odd_cheack(x_odd,t);

fprintf('\n===== Odd Signal Test =====\n');
fprintf('Even test = %d\n',is_even_2);
fprintf('Odd test  = %d\n',is_odd_2);

%% اختبار إعادة تركيب الإشارة

% إنشاء إشارة عامة ليست زوجية ولا فردية.
x = exp(t);

% استخراج المركبتين.
xe = even_part(x,t);
xo = odd_part(x,t);

% إعادة تركيب الإشارة.
x_reconstructed = xe+xo;

% حساب أكبر خطأ في إعادة التركيب.
reconstruction_error = max(abs(x-x_reconstructed));

fprintf('\n===== Reconstruction Test =====\n');
fprintf('Maximum Error = %.12f\n',reconstruction_error);

%% رسم الإشارة ومركباتها

figure;

subplot(3,1,1);
plot(t,x,'LineWidth',1.5);
title('Original Signal');
grid on;

subplot(3,1,2);
plot(t,xe,'LineWidth',1.5);
title('Even Component');
grid on;

subplot(3,1,3);
plot(t,xo,'LineWidth',1.5);
title('Odd Component');
grid on;
