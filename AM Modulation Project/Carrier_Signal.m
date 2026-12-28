function c=Carrier_Signal(Ac,Fc,t,phi)
    %inputs
    %Ac : Amplitude of Carrier signal
    % Fc : Frequency of Carrier signal
    % t Time Vector
    % phi : Phase of Carrier signal
    %calling
    % Carrier_Signal(Ac,Fc,t,phi)
    c=cos_signal(Ac,Fc,t,phi);


end