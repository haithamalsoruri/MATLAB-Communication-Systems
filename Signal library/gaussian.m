function y = gaussian(A,sigma,t)
%GAUSSIAN Gaussian Signal

    y=A.*exp(-(t.^2)/(2*sigma^2));

end