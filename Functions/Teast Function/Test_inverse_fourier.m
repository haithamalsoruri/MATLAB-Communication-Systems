
clc;
clear;
close all;

% تحديد فترة أخذ عينات الزمن.
Ts = 0.001;

% إنشاء متجه الزمن.
t = 0:Ts:1;

% إنشاء الإشارة الأصلية.
x = sin(2*pi*10*t);

% تحديد متجه الترددات.
df = 0.1;
f = -50:df:50;

% حساب تحويل فورييه الأمامي.
X = my_fourier(x,t,f,Ts);

% حساب تحويل فورييه العكسي.
x_rec = my_inverse_fourier(X,f,t,df);

% حساب متوسط الخطأ التربيعي.
MSE = mean(abs(x-x_rec).^2);

% عرض النتائج.
fprintf('Original Signal Size = %d\n',numel(x));
fprintf('Reconstructed Size   = %d\n',numel(x_rec));
fprintf('Mean Square Error    = %.8f\n',MSE);

% مقارنة الإشارة الأصلية بالإشارة المعاد بناؤها.
plot(t,x,'b','LineWidth',1.5);
hold on;
plot(t,real(x_rec),'r--','LineWidth',1.5);

xlabel('Time (s)');
ylabel('Amplitude');
title('Fourier Transform and Inverse Reconstruction');
legend('Original Signal','Reconstructed Signal');
grid on;
hold off;