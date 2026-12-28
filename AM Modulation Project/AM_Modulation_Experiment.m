clc;clear all ,close all
%signal parameters
first =input('ادخل بداية الفترة الزمنيه');
last=input('ادخل نهاية الفترة الزمنية');
Ts=input('ادخل فاصل اخذ العينات بالثواني');
% استدعاء دالة تجهيز المحور الزمني
addpath('/MATLAB Drive/MATLAB-Communication-Systems/Experiments');
[t,Fs,N]=signal_parameters(first ,last,Ts);

    Ka = input('Enter Amplitude Sensitivity (Ka): ');
    Am=input('Enter  Amplitude of Messages Signal (Am)');
    Ac=input( 'Enter  Amplitude of Carrier Signal (Ac)') ;
Fm=input('Enter Frequency of Messages signal (Fm)');
Fc=input('Enter Frequency of Carrier signal (Fc)');
phi_m=input('Enter phase of messages signal ');
phi_c=input('Enter phase of carrier signal ');


%Calling Modulation index Function
mu=Modulation_Index(Ka,Am,Ac);


%Calling Messages signal
message=Message_Signal(Am,Fm,t,phi_m);

%Calling carrier signal
carrier =Carrier_Signal(Ac,Fc,t,phi_c);

%Calling Am Modulation signal
Modulated=AM_Modulation_Signal(message ,carrier ,mu,Am);

%calculate Upper and lower envelopes
 Upper_Envlop =Ac.*(1+mu.*message/Am);
 lower_Envlop =-Ac.*(1+mu.*message/Am);

%%%%%%%%%%Frequency Domain %%%%%%%%%%
F=-50:0.1:50;

Xm=my_fourier(message,t,F,Ts);
Xc=my_fourier(carrier,t,F,Ts);
XAm=my_fourier(Modulated,t,F,Ts);





% Display signal information
disp('Modulation Index:');
disp(mu);

disp('Message Signal:');
disp(message(1:10));

disp('Carrier Signal:');
disp(carrier(1:10));

disp('AM Signal:');
disp(Modulated(1:10));
