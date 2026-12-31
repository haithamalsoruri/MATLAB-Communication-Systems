clc;clear all ,close all
%signal parameters
first =input('ادخل بداية الفترة الزمنيه');
last=input('ادخل نهاية الفترة الزمنية');
Ts=input('ادخل فاصل اخذ العينات بالثواني');
% استدعاء دالة تجهيز المحور الزمني

% Get project path
project_path = fileparts(mfilename('fullpath'));

% Add AM-SC Functions
addpath(fullfile(project_path,'Functions'));

% Add Main Project Functions
addpath(fullfile(project_path,'..','Functions'));
% Add Experiments folder
addpath('/MATLAB Drive/MATLAB-Communication-Systems/Experiments');

[t,Fs,N]=signal_parameters(first ,last,Ts);

    Am=input('Enter  Amplitude of Messages Signal (Am)');
    Ac=input( 'Enter  Amplitude of Carrier Signal (Ac)') ;
Fm=input('Enter Frequency of Messages signal (Fm)');
Fc=input('Enter Frequency of Carrier signal (Fc)');
phi_m=input('Enter phase of messages signal ');
phi_c=input('Enter phase of carrier signal ');


message = Message_Signal(Am,Fm,t,phi_m);

carrier = Carrier_Signal(Ac,Fc,t,phi_c);

AM_SC = AM_SC_Signal(message,carrier);

% Frequency Vector

F = -20:0.01:20;

% Fourier Transform

FT_message = Fourier_Transform(message,t,F,Ts);

FT_carrier = Fourier_Transform(carrier,t,F,Ts);

FT_AM_SC = Fourier_Transform(AM_SC,t,F,Ts);

% Plot Results

Plot_AM_SC(t,message,carrier,AM_SC,...
           F,FT_message,FT_carrier,FT_AM_SC);
       
           
       fprintf('Ac before Analysis = %.2f\n',Ac);

disp('Analysis Function:');
which AM_SC_Analysis
       
           % AM-SC Analysis
       

AM_SC_Analysis(Fm,Fc,Am,Ac);


R = 1;

[P_USB,P_LSB,P_Total] = AM_SC_Power(Am,Ac,R);

AM_SC_Efficiency(P_USB,P_LSB,P_Total);