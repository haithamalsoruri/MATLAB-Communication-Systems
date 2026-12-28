function mu=Modulation_Index(Ka,Am,Ac)
    % inputs
   %Ka : معامل حساسية التظمين
    %Am : سعة اشارة المعلومات
    %Ac : سعة الموجة الحامله
    %calling
   % Modulation_Index(Ka,Am,AC);

    mu=(Ka*Am)/Ac;
end