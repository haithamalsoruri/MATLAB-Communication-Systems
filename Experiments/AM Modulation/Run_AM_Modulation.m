clear all;
close all ;
clc;
%تجهيز المحور الزمني
first =input('ادخل بداية الفترة الزمنيه');
last=input('ادخل نهاية الفترة الزمنية');
Ts=input('ادخل فاصل اخذ العينات بالثواني');
% استدعاء دالة تجهيز المحور الزمني
[t,Fs,N]=signal_parameters(first ,last,Ts);

%Create Massage Signal
Am=input('ادخل سعة اشارة المعلومات');
Fm=input('ادخل تردد اشارة المعلومات ');
phi=input('ادخل طور اشارة المعلومات ');
message_signal=sin_signal(Am,Fm,phi,t) ;


%Create Carrier Signal
Ac=input( 'ادخل سعة التردد الحامل') ;
Fc=input( 'ادخل تردد الموجه الحامله ') ;
phase =input ( 'ادخل طور الموجه الحامله') ;
carrier_signal =Carrier(Ac,t,Fc,phase);

%Create modulated signal
AM_signal=Modulated_Signal(message_signal,carrier_signal);

%%%Calculated Frequency domain
  F = -50:0.1:50;

Xm = FT_massage(message_signal,t,F,Ts);
Xc = FT_carrier(carrier_signal,t,F,Ts);

FT_modulated = my_fourier(AM_signal,t,F,Ts);

%plot
mu = 0.5;
Plot_AM_Modulation;