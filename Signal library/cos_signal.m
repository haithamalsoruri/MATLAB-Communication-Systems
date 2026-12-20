function y = cos_signal(A,f,phi,t)
%COSSIGNAL Continuous-Time Cosine Signal
% Inputs
%A :amplitude
%f :Frequency
%phi: phase
%t : time of single
%How to using
          %cos_signal(A,f,phi,t)
    y = A.*cos(2*pi*f.*t + phi);
plot(t,y,'LineWidth',2)
xlabel('Time (s)');
ylabel('Amplitude');

title('Cos Signal');
grid on
end