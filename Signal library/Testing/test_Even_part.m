t = -5:0.001:5;

x = ustep(t);

xe = even_part(x,t);

subplot(2,1,1)
plot(t,x)
grid on
title('Original')

subplot(2,1,2)
plot(t,xe)
grid on
title('Even Part')