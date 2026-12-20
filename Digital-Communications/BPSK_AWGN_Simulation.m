
% BPSK_AWGN_SIMULATION
% واجهة تشغيل محاكاة BPSK عبر قناة AWGN
%
% الوصف:
%   يستدعي هذا الملف البرنامج الأساسي AWGN_BPSK.m
%   لتنفيذ محاكاة نظام BPSK وحساب BER ورسم النتائج.
%
% ملاحظة:
%   تم فصل خوارزمية المحاكاة في ملف واحد لتجنب تكرار الكود.
%
% انظر أيضاً:
%   AWGN_BPSK

% تحديد مسار المجلد الذي يوجد فيه هذا الملف.
currentFolder = fileparts(mfilename('fullpath'));

% تحديد المسار الكامل للملف الأساسي.
mainFile = fullfile(currentFolder,'AWGN_BPSK.m');

% التأكد من وجود الملف الأساسي قبل تشغيله.
if ~isfile(mainFile)
    error('لم يتم العثور على الملف AWGN_BPSK.m في المجلد نفسه.');
end

% تشغيل المحاكاة الأساسية.
run(mainFile);
