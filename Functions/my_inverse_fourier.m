%%function x_rec = my_inverse_fourier(X,f,t,df)
     %{



INPUT:
    X, f, t, df

FOR m = 1 TO length(t)

    Sum = 0

    FOR k = 1 TO length(f)

        theta = 2*pi*f(k)*t(m)

        W = cos(theta) + j*sin(theta)

        P = X(k)*W

        Sum = Sum + P

    END FOR

    x_rec(m) = Sum*df

END FOR

OUTPUT x_rec


    %}
 function x_rec = my_inverse_fourier(X,f,t,df)

    for m = 1:length(t)

        Sum = 0;

        for k = 1:length(f)

            theta = 2*pi*f(k)*t(m);

            W = cos(theta) + 1i*sin(theta);

            P = X(k)*W;

            Sum = Sum + P;

        end

        x_rec(m) = Sum*df;

    end

 end
