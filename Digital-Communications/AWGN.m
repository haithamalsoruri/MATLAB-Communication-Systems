
% AWGN
% محاكاة نظام الإشارات الثنائية المتعاكسة عبر قناة AWGN
%
% الوصف:
%   يحاكي البرنامج إرسال إشارتين ثنائيتين متعاكستين،
%   وإضافة ضوضاء غاوسية بيضاء إلى الإشارة،
%   ثم حساب معدل خطأ البتات عملياً ونظرياً.
%
% مستويات الإرسال:
%   البت 0 : -2
%   البت 1 : +2
%
% نموذج القناة:
%   r = s + n
%
% حيث:
%   s     : الإشارة المرسلة.
%   n     : ضوضاء غاوسية بمتوسط صفر وانحراف معياري sigma.
%   r     : الإشارة المستقبلة.
%
% احتمال الخطأ النظري:
%   BER = 0.5*erfc(2/(sigma*sqrt(2)))
%
% ملاحظة:
%   المحور الأفقي يمثل الانحراف المعياري للضوضاء
%   وليس نسبة الإشارة إلى الضوضاء بالديسيبل.
%
% انظر أيضاً:
%   randn, erfc, semilogy

clc;
clear;
close all;

%% 1. إعدادات المحاكاة

% تحديد عدد البتات المرسلة في كل تجربة.
N = 1e6;

% تحديد قيم الانحراف المعياري للضوضاء.
sigma_vec = 0.1:0.2:3;

% تهيئة متجهات تخزين نتائج BER.
ber_simulated = zeros(size(sigma_vec));
ber_theoretical = zeros(size(sigma_vec));

%% 2. محاكاة نظام الإرسال والاستقبال

for i = 1:numel(sigma_vec)

    % اختيار الانحراف المعياري الحالي للضوضاء.
    sigma = sigma_vec(i);

    % توليد بتات عشوائية.
    bits = randi([0,1],1,N);

    % تحويل البتات إلى مستويات الإرسال الثنائية المتعاكسة.
    % البت 0 يتحول إلى -2 والبت 1 يتحول إلى +2.
    tx = 4*bits - 2;

    % توليد ضوضاء غاوسية بمتوسط صفر وانحراف معياري sigma.
    noise = sigma*randn(1,N);

    % تكوين الإشارة المستقبلة بإضافة الضوضاء.
    rx = tx + noise;

    % اتخاذ قرار الكشف باستخدام العتبة صفر.
    bits_hat = rx >= 0;

    % حساب عدد أخطاء الاستقبال.
    errors = sum(bits ~= bits_hat);

    % حساب BER الناتج عن المحاكاة.
    ber_simulated(i) = errors/N;

    % حساب BER النظري باستخدام دالة erfc.
    ber_theoretical(i) = 0.5*erfc(2/(sigma*sqrt(2)));

end

%% 3. رسم النتائج

figure('Color','w');

% رسم BER الناتج عن المحاكاة.
semilogy(sigma_vec,ber_simulated,'bo','LineWidth',1.5);

hold on;

% رسم BER النظري.
semilogy(sigma_vec,ber_theoretical,'r-','LineWidth',2);

% إضافة شبكة الرسم.
grid on;

% تسمية المحاور.
xlabel('Noise Standard Deviation (\sigma)');
ylabel('Bit Error Rate (BER)');

% إضافة عنوان الرسم.
title('Binary Antipodal Signaling over AWGN');

% إضافة مفتاح المنحنيات.
legend('Simulated BER','Theoretical BER','Location','best');

hold off;

%% 4. عرض النتائج

% عرض قيم الانحراف المعياري ومعدلات الخطأ للمقارنة.
disp('Sigma       Simulated BER       Theoretical BER');
disp([sigma_vec(:),ber_simulated(:),ber_theoretical(:)]);
