clc ; clear all; close all; clf

disp('enter firest number ');
x=input('');
disp('enter second number ');
y=input('');
if rem(x,2)==0;
    disp('firest number is even number  ');
else %rem(x,2)==1; 
    disp(' firest number is odd number');
end
if rem(y,2)==0;
    disp('second number is even number  ');
   
else %rem(y,2)==1;
     disp(' second number is odd number'); 
end