subplot (2,2,1)
spectrum(F,FT_carrier);

    grid on;
    xlabel('Frequency (Hz)');
    ylabel('|Carrier(f)|');
    title('Carrier Spectrum');
subplot(2,2,2)
spectrum(F,FT_massage);

    grid on;
    xlabel('Frequency (Hz)');
    ylabel('|Massage(f)|');
    title('Massage Spectrum');




subplot(2,2,3)
plot(t,carrier);

    grid on;
    xlabel('Carrier (t)');
    ylabel('|Carrier(Hz)|');
    title('Carrier Signal ');

subplot(2,2,4)
plot(t,massage);

    grid on;
    xlabel('Massage(t) ');
    ylabel('|massage |');
    title('Massage Signal ');
    % Plot the modulated signal and its spectrum
figure;

% Time Domain
subplot(2,1,1);
plot(t, modulated);
grid on;
xlabel('Time (s)');
ylabel('Amplitude');
title('Modulated Signal');


subplot(2,1,2);
spectrum(F, FT_modulated);
title('Modulated Signal Spectrum');
