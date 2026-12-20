
clc;
clear;

a = 0;
b = 1;
N = 1000;

S = leftRiemann(a,b,N);

fprintf('Numerical Result = %.6f\n',S);
fprintf('Exact Result     = %.6f\n',1/3);
fprintf('Absolute Error   = %.6f\n',abs(S-1/3));
