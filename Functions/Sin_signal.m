function y=Sin_signal (A,F,t,phase)
    Omega =2*pi*F;
    y=A*sin (Omega *t +phase )
end