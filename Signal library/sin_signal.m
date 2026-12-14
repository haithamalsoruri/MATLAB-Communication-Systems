function y = sin_signal(A,f,phi,t)
%SINSIGNAL Continuous-Time Sinusoidal Signal
%
% x(t)=A*sin(2*pi*f*t+phi)

    y = A.*sin(2*pi*f.*t + phi);

end