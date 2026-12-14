x=[0:0.01:2*pi];
y=sin(x);
%رسم موجة sin
subplot(2,2,1);
plot(x,y);
title('sinwaveform');
xlabel('time');
ylabel('amplitud');
subplot(2,2,2);
%رسم موجةcos
z=cos(x);
plot(x,z);
title('cos waveform');
xlabel('time');
ylabel('amplitudes');
%رسم موجة tan
subplot(2,2,3);
m=tan(x);
plot(x,m);
title('tan waveform ');
xlabel('time');
ylabel('amplitude');
%رسم موجة exponential 
subplot(2,2,4);
e=exp(x);
plot(x,e);
title ('exponential waveform ');
xlabel('time');
ylabel('amplitude');

