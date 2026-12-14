function y = cos_signal(A,f,phi,t)
%COSSIGNAL Continuous-Time Cosine Signal

    y = A.*cos(2*pi*f.*t + phi);

end