
% AWGN_PROJECT
% مشروع تطبيقي لدراسة تضمين BPSK وقناة الضوضاء الغاوسية
%
% الوصف:
%   يجمع البرنامج بين محاكاة نظام إرسال ثنائي عبر قناة AWGN
%   وتحليل الخصائص الإحصائية للضوضاء ودراسة BER مقابل SNR.
%
% النموذج الرياضي للقناة:
%   y = x + z
%
% حيث:
%   x : الإشارة المرسلة.
%   z : الضوضاء الغاوسية.
%   y : الإشارة المستقبلة.
%
% تضمين BPSK:
%   0 -> -1
%   1 -> +1
%
% قاعدة الكشف:
%   y > 0  : البت المستقبَل هو 1.
%   y <= 0 : البت المستقبَل هو 0.
%
% ملاحظة:
%   يفترض حساب BER في الجزء الثاني أن طاقة البت Eb تساوي 1،
%   وأن SNR تمثل Eb/N0.
%
% انظر أيضاً:
%   randn, histogram, erfc, semilogy

clc;
clear;
close all;

%% الجزء الأول: محاكاة نظام BPSK عبر قناة AWGN

%% 1. إعدادات النظام

% تحديد عدد البتات المستخدمة في التجربة الأولى.
n = 1000;

% تحديد سعة الإشارة.
A = 1;

% تحديد الانحراف المعياري للضوضاء.
sigma = 1;

%% 2. توليد البيانات الثنائية

% إنشاء سلسلة عشوائية تحتوي على أصفار وآحاد.
data = randi([0 1],1,n);

%% 3. تحويل البتات إلى إشارات BPSK

% تحويل البتات إلى مستويين متعاكسين:
% الصفر يتحول إلى -A.
% الواحد يتحول إلى +A.
x = A*(2*data-1);

%% 4. توليد الضوضاء الغاوسية

% توليد عينات ضوضاء بمتوسط صفر وانحراف معياري sigma.
z = sigma*randn(1,n);

%% 5. تكوين الإشارة المستقبلة

% إضافة الضوضاء إلى الإشارة المرسلة.
y = x+z;

%% 6. اتخاذ قرار الاستقبال

% إذا كانت العينة المستقبلة أكبر من صفر نقرر أنها +A.
% وإلا نقرر أنها -A.
decision = y > 0;

%% 7. حساب معدل خطأ البتات

% مقارنة البتات المرسلة بالبتات المستقبلة.
errors = sum(decision ~= data);

% حساب معدل الخطأ بقسمة عدد الأخطاء على عدد البتات.
BER = errors/n;

% عرض نتائج التجربة الأولى.
fprintf('===== First Simulation =====\n');
fprintf('Number of bits = %d\n',n);
fprintf('Number of errors = %d\n',errors);
fprintf('BER = %.6f\n',BER);

%% 8. رسم الإشارة المرسلة

figure;

% عرض أول 30 رمزاً مرسلاً.
stem(1:30,x(1:30),'filled');

title('Transmitted BPSK Signal');
xlabel('Sample Index');
ylabel('Amplitude');
grid on;

%% 9. رسم الإشارة المستقبلة

figure;

% عرض أول 30 عينة بعد إضافة الضوضاء.
stem(1:30,y(1:30),'filled');

title('Received Signal over AWGN');
xlabel('Sample Index');
ylabel('Amplitude');
grid on;

%% الجزء الثاني: تحليل خصائص الضوضاء الغاوسية

%% 10. رسم عينات الضوضاء

figure;

% عرض أول 100 عينة من الضوضاء.
plot(1:100,z(1:100),'LineWidth',1.5);

title('Gaussian Noise Samples');
xlabel('Sample Index');
ylabel('Noise Amplitude');
grid on;

%% 11. رسم المدرج التكراري للضوضاء

figure;

% عرض التوزيع التجريبي للضوضاء.
% استخدام pdf لتطبيع المدرج إلى كثافة احتمالية.
histogram(z,50,'Normalization','pdf');

title('Gaussian Noise Histogram');
xlabel('Noise Amplitude');
ylabel('Probability Density');
grid on;

%% 12. مقارنة التوزيع التجريبي بالتوزيع النظري

figure;

% رسم المدرج التكراري للضوضاء.
histogram(z,50,'Normalization','pdf');

hold on;

% إنشاء محور مستقل لحساب الكثافة الاحتمالية النظرية.
gaussian_axis = linspace(-4*sigma,4*sigma,1000);

% حساب دالة الكثافة الاحتمالية للتوزيع الطبيعي.
gaussian_pdf = (1/(sigma*sqrt(2*pi))) .* ...
    exp(-(gaussian_axis.^2)/(2*sigma^2));

% رسم منحنى التوزيع النظري فوق المدرج التكراري.
plot(gaussian_axis,gaussian_pdf,'r','LineWidth',2);

title('Gaussian Noise: Experimental and Theoretical PDF');
xlabel('Noise Amplitude');
ylabel('Probability Density');
legend('Experimental Histogram','Theoretical Gaussian PDF');

grid on;
hold off;

%% الجزء الثالث: دراسة BER مقابل SNR

%% 13. إعدادات المحاكاة

% زيادة عدد البتات للحصول على تقدير إحصائي أفضل.
n = 1e5;

% تحديد سعة الإشارة.
A = 1;

% تحديد قيم SNR بالديسيبل.
snr_dB = 0:1:10;

% تهيئة متجه تخزين نتائج BER.
BER_values = zeros(size(snr_dB));

%% 14. تنفيذ المحاكاة عند قيم SNR المختلفة

for k = 1:numel(snr_dB)

    % تحويل SNR من الديسيبل إلى القيمة الخطية.
    snr_linear = 10^(snr_dB(k)/10);

    % حساب الانحراف المعياري للضوضاء.
    % نفترض أن Eb = A^2 = 1.
    noise_sigma = sqrt(A^2/(2*snr_linear));

    % توليد بتات عشوائية.
    data = randi([0 1],1,n);

    % تضمين البتات باستخدام BPSK.
    tx = A*(2*data-1);

    % توليد ضوضاء غاوسية.
    noise = noise_sigma*randn(1,n);

    % إضافة الضوضاء إلى الإشارة المرسلة.
    rx = tx+noise;

    % اتخاذ قرار الكشف عند العتبة صفر.
    decision = rx > 0;

    % حساب معدل خطأ البتات عند قيمة SNR الحالية.
    BER_values(k) = sum(decision ~= data)/n;

end

%% 15. رسم BER مقابل SNR

figure;

% رسم معدل الخطأ باستخدام محور رأسي لوغاريتمي.
semilogy(snr_dB,BER_values,'o-','LineWidth',2);

grid on;

xlabel('E_b/N_0 (dB)');
ylabel('Bit Error Rate (BER)');
title('BPSK Performance over AWGN Channel');
