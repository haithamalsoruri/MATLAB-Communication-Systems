function y = exp_signal(A,a,t)
%EXPSIGNAL Continuous-Time Exponential Signal
%
% x(t) = A*exp(a*t)

    y = A .* exp(a.*t);

end