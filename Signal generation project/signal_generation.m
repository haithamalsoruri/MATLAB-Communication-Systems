clc; clear; close all;

signal_list = ["sin","cos","square","sawtooth","exponential","ramp","step"];
disp("Available signals:");
disp(signal_list);

user_input = string(input('Enter signal name: ','s'));

t = -10:0.01:10;   % time vector
n=-10:10;
switch user_input
    case "sin"
        y = sin(t);
        Y=sin(n);
    case "cos"
        y = cos(t);
        Y=cos(n);
    case "square "
        
    case "sawtooth"
    case "exponential"
        y = exp(t);
        Y=exp(n);
   
   case "ramp"
       
   case "step"
        y=[t>=0];
        Y=[n>=0];
        
        
    
    otherwise
        disp('Signal not found');
        return;
end
subplot(2,1,1)
plot(t, y);
title("Generated Signal: " + user_input);
xlabel("Time");
ylabel("Amplitude");
grid on;

subplot(2,1,2);
stem(n,Y,'b', 'LineWidth',2);
title("Generated Signal: " + user_input);
xlabel("Time");
ylabel("Amplitude");
grid on;