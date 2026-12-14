function y = integrateSignal(t,x)
%INTEGRATESIGNAL Cumulative integral

    y = cumtrapz(t,x);

end