clc;
clear;
close all;

%% الإشارة الأصلية
t = 0:0.01:10;
x = sin(t);

%% قيمة دلتا (عرض كل نبضة)
Delta = 0.5;

%% أماكن العينات
tk = 0:Delta:10;

%% قيم الإشارة عند العينات
xk = sin(tk);

%% الإشارة المقربة
x_hat = zeros(size(t));

%% بناء النبضات
for k = 1:length(tk)

    % إنشاء نبضة مستطيلة بعرض Delta
    pulse = (t >= tk(k)) & (t < tk(k)+Delta);

    % جعل ارتفاعها يساوي قيمة الإشارة
    pulse = xk(k) * pulse;

    % جمع النبضة مع الإشارة المقربة
    x_hat = x_hat + pulse;

end

%% الرسم
figure

plot(t,x,'b','LineWidth',2)
hold on

plot(t,x_hat,'r','LineWidth',2)

stem(tk,xk,'k','filled')

legend('Original Signal','Approximation','Samples')

xlabel('Time')
ylabel('Amplitude')

grid on