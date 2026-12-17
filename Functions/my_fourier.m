function X=my_fourier(x,t,f,Ts)
 %{


INPUT:
    x       // عينات الإشارة
    t       // الأزمنة المقابلة للعينات
    f       // الترددات المطلوب تحليلها
    Ts      // الفترة الزمنية بين العينات

FOR k = 1 TO length(f)

    sum = 0

    FOR n = 1 TO length(x)

        theta = 2*pi*f(k)*t(n)

        W = cos(theta) - j*sin(theta)

        P = x(n)*W

        sum = sum + P

    END FOR

    X(k) = sum*Ts

END FOR

OUTPUT X


    %}


for k = 1:length(f)
    Sum = 0;

    for n = 1:length(x)

        theta = 2*pi*f(k)*t(n);

        W = cos(theta) - 1i*sin(theta);

        P = x(n)*W;

        Sum = Sum + P;

    end

    X(k) = Sum*Ts;

end
plot(f,abs(X))
grid on
xlabel('Frequency (Hz)')
ylabel('|X(f)|')
end