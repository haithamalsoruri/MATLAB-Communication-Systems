function y = sinc_signal(t)
%SINCSIGNAL Normalized Sinc

    y = ones(size(t));

    idx = (t~=0);

    y(idx)=sin(pi*t(idx))./(pi*t(idx));

end