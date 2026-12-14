t = -5:0.001:5;

x = ustep(t);

xo = odd_part(x,t);

subplot(2,1,1)
plot(t,x)
grid on
title('Original')

subplot(2,1,2)
plot(t,xo)
grid on
title('Odd Part')