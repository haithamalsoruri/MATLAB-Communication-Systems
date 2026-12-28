figure
subplot(3,2,1);
%Massage signal in time domain
plot(t,message,'LineWidth',2);
title('Messages signal in time domain ');
xlabel('time t');
ylabel( 'Amplitude m( t) ') ;
grid on

subplot(3,2,2);
spectrum(F,Xm);
title('Massage signal in Frequency spectrum Xm(f)');
xlabel('Frequency (Hz)');
ylabel('|Xm(f)|');
subplot(3,2,3);
%Carrier  signal in time domain
plot(t,carrier ,'r','LineWidth',2);
title('Carrier  signal in time domain ');
xlabel('time t');
ylabel( 'Amplitude c( t) ') ;
grid on

subplot(3,2,4);
spectrum(F,Xc);
title('Carrier signal in frequency domain Xc(f)');
xlabel('Frequency (Hz)');
ylabel('|Xc(f)|');


% AM signal in time domain
subplot(3,2,5);
plot(t,Modulated,'b','LineWidth',1.2);
hold on;
plot(t,Upper_Envlop,'r','LineWidth',2);
hold on;
plot(t,lower_Envlop,'g','LineWidth',2);
title('AM Signal in Time Domain');
xlabel('Time (s)');
ylabel('Amplitude');
legend('AM Signal','Upper Envelope','Lower Envelope');
grid on;

subplot(3,2,6);

spectrum(F,XAm);

title('AM Signal in Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('|XAM(f)|');
grid on;

figure
% AM signal in time domain
subplot(2,1,1);
plot(t,Modulated,'b','LineWidth',1.2);
hold on;
plot(t,Upper_Envlop,'r','LineWidth',2);
hold on;
plot(t,lower_Envlop,'g','LineWidth',2);
title('AM Signal in Time Domain');
xlabel('Time (s)');
ylabel('Amplitude');
legend('AM Signal','Upper Envelope','Lower Envelope');
grid on;
xlim([-10 10]);

subplot(2,1,2);

spectrum(F,XAm);

title('AM Signal in Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('|XAM(f)|');
grid on;
