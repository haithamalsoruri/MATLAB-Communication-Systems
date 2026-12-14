clc;clear all ;close all
t=-5:0.01:5;
x=uimpulse(t);
plot(t,x,'b','LineWidth',2);
%stem(t,x,'b','LineWidth',2);
axis([-5,5,-2,2]);