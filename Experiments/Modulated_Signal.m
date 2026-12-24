
function modulated = Modulated_Signal(massage,carrier)
% MODULATED_SIGNAL إنشاء الإشارة المعدّلة
%
% الوصف:
%   تنشئ الإشارة المعدّلة بضرب إشارة المعلومات
%   في إشارة الحامل عينة بعينة.
%
% العلاقة الرياضية:
%   s(t) = m(t) * c(t)
%
% المدخلات:
%   massage : إشارة المعلومات.
%   carrier : إشارة الحامل.
%
% المخرجات:
%   modulated : الإشارة المعدّلة.
%
% مثال:
%   modulated = Modulated_Signal(massage,carrier);
%
% ملاحظة:
%   يجب أن يتساوى عدد عينات الإشارتين.
%
% انظر أيضاً:
%   Carrier, Massage

    if ~isnumeric(massage) || ~isvector(massage) || isempty(massage)
        error('يجب أن تكون massage متجهاً رقمياً صالحاً.');
    end

    if ~isnumeric(carrier) || ~isvector(carrier) || isempty(carrier)
        error('يجب أن تكون carrier متجهاً رقمياً صالحاً.');
    end

    if numel(massage) ~= numel(carrier)
        error('يجب أن يتساوى عدد عينات إشارة المعلومات والحامل.');
    end

    modulated = massage .* carrier;

end
