function S=leftRiemann(a,b,N)

    dt=(b-a)/N;
    S=0;

    for n=1:N-1
        t=a+n*dt;
        S=S+t^2 * dt;
    end

end

%{

INPUT a, b, N

dt = (b-a)/N

S = 0

FOR n = 0 TO N-1

    t = a + n*dt

    S = S + f(t)*dt

END FOR

OUTPUT S



 dt=(b-a)/N;
 S=0;
 for n=0:N-1
     t=a+n*dt;
     S=S+t^2 * dt;
 end
    end

    %}