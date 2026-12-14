function y = complex_exp(A,a,w,t)
%COMPLEXEXP Complex Exponential Signal

    y = A.*exp((a+1j*w).*t);

end