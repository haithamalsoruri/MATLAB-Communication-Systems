
clc;
clear;
close all;

% تحديد فترة أخذ العينات.
Ts = 0.001;

% إنشاء متجه الزمن.
t = 0:Ts:1;

% إنشاء إشارة جيبية بتردد 10 Hz.
x = sin(2*pi*10*t);

% تحديد مجال الترددات.
f = -50:0.1:50;

% حساب تحويل فورييه.
X = my_fourier(x,t,f,Ts);

% عرض مقدار الطيف.
spectrum(f,X);

% عرض بعض معلومات الناتج.
fprintf('Number of time samples = %d\n',numel(t));
fprintf('Number of frequencies  = %d\n',numel(f));
fprintf('Output size            = %d\n',numel(X));
