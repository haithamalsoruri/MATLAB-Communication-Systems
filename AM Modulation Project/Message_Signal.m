function m=Message_Signal(Am,Fm,t,phi)
    %inputs
    %Am : Amplitude of messages signal
    %AC: Frequency of Messages signal
    %t : Time Vector
    %phi : Phase of messages signal
    %calling
    %Messages_Signal(Am,Ac,t,phi);
    m =cos_signal(Am,Fm,t,phi);

end