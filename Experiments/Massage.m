
function massage = Massage(t,T)
% MASSAGE توليد إشارة المعلومات المستطيلة
%
% الوصف:
%   تولد نبضة مستطيلة باستخدام الدالة rect.
%
% العلاقة الرياضية:
%   massage(t) = 1  عندما abs(t)<=T/2
%   massage(t) = 0  خلاف ذلك
%
% المدخلات:
%   t : متجه الزمن.
%   T : عرض النبضة بالثواني.
%
% المخرجات:
%   massage : عينات إشارة المعلومات.
%
% مثال:
%   t = -10:0.01:10;
%   massage = Massage(t,2);
%   plot(t,massage);
%
% انظر أيضاً:
%   rect

    massage = rect(t,T);

end
