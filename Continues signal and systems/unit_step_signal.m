clc ;clear all ; close all; clf

n=-10:10; % defined time axis 
u=[n>=0];
% condition for defined u(n) 
% if n>=0 then u(n)=1
%if n<=0  then u(n)=0 

% plotting using stem function for display  signal as discrete 
subplot(2,2,1);
stem(n,u,'LineWidth',5);
xlabel('n');
ylabel('u(n)');
title(' discrete unit step signal ');
grid on;

%continues unit step signal 
t=-10:0.001:10; %defined time axis 
U=[t>=0];
 
    %=2; %condition 
% condition for defined u(n) 
% if n>=0 then u(n)=1
%if n<=0  then u(n)=0 

%plotting using plot function  for display signal as continues 
subplot(2,2,2);
plot(t,U,'LineWidth',5);
xlabel('t');
ylabel('u(t)');
title(' continues unit step signal ');
grid on; 
