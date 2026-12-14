clc;
clear;

%% =========================================================
%                     INPUTS
% ==========================================================

% عدد الأجهزة المطلوبة
number_device = input('ادخل عدد الاجهزة المطلوبة: ');

fprintf('\nادخل عنوان الـ IP:\n');

ip_decimal = zeros(1,4);

i = 1;

while i <= 4
    
    fprintf('ادخل القيمة رقم %d من 0 الى 255: ', i);
    val = input('');
    
    if isempty(val) || ~isnumeric(val) || val < 0 || val > 255
        fprintf('خطأ: القيمة يجب أن تكون بين 0 و 255\n');
    else
        ip_decimal(i) = val;
        i = i + 1;
    end
end

%% =========================================================
%                  PROCESSING
% ==========================================================

%% ---------------------------------------------------------
% حساب Host Bits
%% ---------------------------------------------------------

h = ceil(log2(number_device + 2));

fprintf('\nعدد Host Bits = %d\n', h);

%% ---------------------------------------------------------
% حساب Network Bits
%% ---------------------------------------------------------

network_bits = 32 - h;

fprintf('عدد Network Bits = %d\n', network_bits);

%% ---------------------------------------------------------
% بناء Subnet Mask (Binary)
%% ---------------------------------------------------------

mask = ones(1,32);

for i = network_bits+1 : 32
    mask(i) = 0;
end

%% ---------------------------------------------------------
% تحويل Mask إلى Decimal
%% ---------------------------------------------------------

mask_matrix = reshape(mask,8,4).';
mask_decimal = zeros(1,4);

for i = 1:4
    
    bin_str = num2str(mask_matrix(i,:));
    bin_str(bin_str==' ') = [];
    
    mask_decimal(i) = bin2dec(bin_str);
end

fprintf('\nSubnet Mask: %d.%d.%d.%d\n', mask_decimal);

%% ---------------------------------------------------------
% تحويل IP إلى Binary (بدون de2bi)
%% ---------------------------------------------------------

ip_binary_matrix = zeros(4,8);

for i = 1:4
    
    num = ip_decimal(i);
    
    for j = 8:-1:1
        ip_binary_matrix(i,j) = mod(num,2);
        num = floor(num/2);
    end
end

ip_binary = reshape(ip_binary_matrix.',1,[]);

fprintf('\nIP Binary:\n');
disp(ip_binary);

%% ---------------------------------------------------------
% Network Address
%% ---------------------------------------------------------

ip_binary = double(ip_binary);
mask = double(mask);

network_address_binary = and(ip_binary , mask);

network_matrix = reshape(network_address_binary,8,4).';
network_decimal = zeros(1,4);

for i = 1:4
    
    bin_str = num2str(network_matrix(i,:));
    bin_str(bin_str==' ') = [];
    
    network_decimal(i) = bin2dec(bin_str);
end

fprintf('\nNetwork Address: %d.%d.%d.%d\n', network_decimal);

%% ---------------------------------------------------------
% Broadcast Address
%% ---------------------------------------------------------

broadcast_binary = network_address_binary;

for i = network_bits+1 : 32
    broadcast_binary(i) = 1;
end

broadcast_matrix = reshape(broadcast_binary,8,4).';
broadcast_decimal = zeros(1,4);

for i = 1:4
    
    bin_str = num2str(broadcast_matrix(i,:));
    bin_str(bin_str==' ') = [];
    
    broadcast_decimal(i) = bin2dec(bin_str);
end

fprintf('\nBroadcast Address: %d.%d.%d.%d\n', broadcast_decimal);

%% ---------------------------------------------------------
% First & Last IP
%% ---------------------------------------------------------

first_ip = network_decimal;
first_ip(4) = first_ip(4) + 1;

last_ip = broadcast_decimal;
last_ip(4) = last_ip(4) - 1;

fprintf('\nFirst IP: %d.%d.%d.%d\n', first_ip);
fprintf('Last IP: %d.%d.%d.%d\n', last_ip);

%% ---------------------------------------------------------
% Total Hosts
%% ---------------------------------------------------------

total_hosts = (2^h) - 2;

fprintf('\nTotal Hosts = %d\n', total_hosts);

%% =========================================================
%                     OUTPUT SUMMARY
%% ==========================================================

fprintf('\n=====================================\n');

fprintf('Subnet Mask      : %d.%d.%d.%d\n', mask_decimal);
fprintf('CIDR             : /%d\n', network_bits);
fprintf('Network Address  : %d.%d.%d.%d\n', network_decimal);
fprintf('Broadcast Address: %d.%d.%d.%d\n', broadcast_decimal);
fprintf('First IP         : %d.%d.%d.%d\n', first_ip);
fprintf('Last IP          : %d.%d.%d.%d\n', last_ip);
fprintf('Total Hosts      : %d\n', total_hosts);

fprintf('=====================================\n');